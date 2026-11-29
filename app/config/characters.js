// Named characters use illustrated portraits; ordinary units use rendered type icons.
.pragma library
var characters = {
    "speaker.matriarch": { portrait: "assets/runtime/portraits/matriarch-v1.jpg" },
    "speaker.bloodmaw": { portrait: "assets/runtime/portraits/varkul-v1.jpg" },
    "speaker.rukhar": { portrait: "assets/runtime/portraits/rukhar-v1.jpg" },
    "speaker.foreman": { portrait: "assets/runtime/portraits/grizzle-v1.jpg" }
}
function portrait(speaker) { return characters[speaker] ? characters[speaker].portrait : "" }
