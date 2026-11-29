import test from 'node:test';
import assert from 'node:assert/strict';
import { fetchAssets, installAssets } from '../web/asset-preloader.mjs';

test('bounds concurrent downloads and preserves destination/data pairing', async () => {
  const manifest = Array.from({length: 25}, (_, i) => ({ source: `asset-${i}`, destination: `/game/assets/${i}` }));
  let active = 0, peak = 0;
  const progress = [];
  const files = await fetchAssets('manifest', { concurrency: 3, onProgress: n => progress.push(n), fetcher: async url => {
    if (url === 'manifest') return {ok: true, json: async () => manifest};
    active++; peak = Math.max(peak, active);
    await new Promise(resolve => setTimeout(resolve, 2));
    active--;
    return {ok: true, arrayBuffer: async () => new Uint8Array([Number(url.split('-')[1])]).buffer};
  }});
  assert.equal(peak, 3);
  assert.equal(progress.at(-1), 25);
  const written = [];
  installAssets({ mkdirTree: path => assert.equal(path, '/game/assets'), writeFile: (path, data) => written.push([path, data[0]]) }, files);
  assert.deepEqual(written, manifest.map((entry, i) => [entry.destination, i]));
  assert.ok(files.every(file => file.data === null));
});

test('reports the failed asset instead of starting with an incomplete filesystem', async () => {
  await assert.rejects(fetchAssets('manifest', {fetcher: async url => url === 'manifest'
    ? {ok: true, json: async () => [{source: 'missing.mesh', destination: '/game/missing.mesh'}]}
    : {ok: false, status: 404}}), /missing.mesh: HTTP 404/);
});
