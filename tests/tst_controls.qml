import QtQuick
import QtTest
import "../app/scripts/Controls.js" as Controls
TestCase {
    name: "Controls"
    function test_conflicting_binding_swaps_instead_of_losing_an_action() {
        const original = Controls.defaultBindings()
        const changed = Controls.assign(original, "pause", original.up)
        compare(changed.pause, original.up)
        compare(changed.up, original.pause)
        compare(original.pause, 80)
        compare(Controls.actionFor(87, changed), "pause")
    }
    function test_corrupt_or_partial_bindings_still_have_unique_keys() {
        const normalized = Controls.normalize({up: 83, down: 83, pause: -3})
        const keys = Controls.actions.map(action => normalized[action])
        for (let i = 0; i < keys.length; ++i) {
            verify(Controls.keyLabel(keys[i]) !== "")
            compare(keys.indexOf(keys[i]), i)
        }
        compare(Controls.keyLabel(16777216), "", "Escape remains reserved to cancel")
        compare(Controls.keyLabel(16777264), "F1")
    }
}
