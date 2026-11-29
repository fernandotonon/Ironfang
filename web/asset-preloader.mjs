// Keep asset loading below browser/server connection limits. Qt's default preload
// launches every file at once, which can fail with a large regenerated rig set.
export async function fetchAssets(manifestUrl, { concurrency = 6, onProgress = () => {}, fetcher = fetch } = {}) {
  const manifestResponse = await fetcher(manifestUrl);
  if (!manifestResponse.ok) throw new Error(`${manifestUrl}: HTTP ${manifestResponse.status}`);
  const manifest = await manifestResponse.json();
  const files = new Array(manifest.length);
  let next = 0, completed = 0;
  onProgress(0, manifest.length);
  async function worker() {
    while (next < manifest.length) {
      const index = next++;
      const entry = manifest[index];
      const response = await fetcher(entry.source);
      if (!response.ok) throw new Error(`${entry.source}: HTTP ${response.status}`);
      files[index] = { destination: entry.destination, data: new Uint8Array(await response.arrayBuffer()) };
      onProgress(++completed, manifest.length);
    }
  }
  await Promise.all(Array.from({ length: Math.min(Math.max(1, concurrency), manifest.length) }, worker));
  return files;
}

export function installAssets(FS, files) {
  for (const file of files) {
    const parent = file.destination.substring(0, file.destination.lastIndexOf('/'));
    FS.mkdirTree(parent);
    FS.writeFile(file.destination, file.data, { canOwn: true });
    file.data = null; // The filesystem owns the buffer now; release the staging reference.
  }
}
