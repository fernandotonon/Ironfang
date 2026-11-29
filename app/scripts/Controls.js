// Single-key bindings with conflict swapping. Arrow keys remain camera alternatives.
.pragma library
var actions = ["up", "down", "left", "right", "pause", "home", "ability", "stop", "attackMove"]
var defaults = {up: 87, down: 83, left: 65, right: 68, pause: 80, home: 32, ability: 81, stop: 88, attackMove: 82}
function defaultBindings() { return Object.assign({}, defaults) }
function keyLabel(key) {
    if (key >= 33 && key <= 126) return String.fromCharCode(key).toUpperCase()
    if (key === 32) return "␣"
    const special = {16777217: "⇥", 16777219: "⌫", 16777220: "↵", 16777221: "↵", 16777223: "⌦", 16777232: "↖", 16777233: "↘", 16777234: "←", 16777235: "↑", 16777236: "→", 16777237: "↓", 16777238: "⇞", 16777239: "⇟"}
    if (special[key]) return special[key]
    if (key >= 16777264 && key <= 16777275) return "F" + (key - 16777263)
    return ""
}
function normalize(saved) {
    const out = defaultBindings(), used = {}, accepted = {}
    // User bindings first, then fill omitted/invalid actions with free defaults.
    for (const action of actions) if (saved && keyLabel(saved[action]) && !used[saved[action]]) { out[action] = saved[action]; used[saved[action]] = true; accepted[action] = true }
    for (const action of actions) {
        if (accepted[action]) continue
        if (!used[defaults[action]]) { out[action] = defaults[action]; used[out[action]] = true }
        else {
            const free = actions.map(a => defaults[a]).find(key => !used[key])
            out[action] = free; used[free] = true
        }
    }
    return out
}
function actionFor(key, bindings) {
    const map = bindings || defaults
    for (const action of actions) if (map[action] === key) return action
    return ""
}
function assign(bindings, action, key) {
    const out = normalize(bindings)
    if (actions.indexOf(action) < 0 || !keyLabel(key)) return out
    const previous = out[action], other = actionFor(key, out)
    if (other && other !== action) out[other] = previous
    out[action] = key
    return out
}
