// Narrative has its own queue; advancing it never executes or skips gameplay actions.
.pragma library
function create() { return { pending: [], history: [], index: -1, revision: 0 } }
function enqueue(state, line) {
    if (!line || !line.text) return
    const entry = { speaker: line.speaker || "speaker.rukhar", text: line.text }
    state.pending.push(entry)
    state.revision++
}
function current(state) {
    return state.index >= 0 ? (state.history[state.index] || null) : (state.pending[0] || null)
}
function canGoBack(state) {
    if (!current(state)) return false
    return state.index >= 0 ? state.index > 0 : state.history.length > 0
}
function openHistory(state) {
    if (state.history.length) state.index = state.history.length - 1
    else state.index = -1
    state.revision++
}
function advance(state) {
    if (state.index >= 0) {
        state.index++
        if (state.index >= state.history.length) state.index = -1
    } else if (state.pending.length) {
        state.history.push(state.pending.shift())
    }
    state.revision++
}
function previous(state) {
    if (!state.history.length) return
    state.index = state.index < 0 ? state.history.length - 1 : Math.max(0, state.index - 1)
    state.revision++
}
function dismiss(state) {
    while (state.pending.length) state.history.push(state.pending.shift())
    state.index = -1
    state.revision++
}
