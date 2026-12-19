// Desktop's global three-finger swipe sends Command (55) + W (13).
// Use BetterTouchTool's scripting API to leave other preset entries intact.
function run(argv) {
    const btt = Application("BetterTouchTool")
    const uuid = "F64D1194-41A3-4D79-B753-5EAD8B543870"
    const scope = {
        trigger_id: 103,
        trigger_type: "BTTTriggerTypeTouchpadAll",
        trigger_app_bundle_identifier: "BT.G",
    }
    const read = () => JSON.parse(btt.get_triggers(scope))
    const matches = t => t.BTTEnabled === 1 && t.BTTShortcutToSend === "55,13" &&
        !t.BTTAdditionalActions?.length

    let triggers = read()
    if (argv[0] === "remove") {
        const owned = triggers.find(t => t.BTTUUID === uuid)
        if (owned && matches(owned)) btt.delete_trigger(uuid)
        return
    }
    if (argv[0] === "install" && triggers.length === 0) {
        btt.add_new_trigger(JSON.stringify({
            BTTUUID: uuid,
            BTTTriggerType: scope.trigger_id,
            BTTTriggerClass: scope.trigger_type,
            BTTAppBundleIdentifier: scope.trigger_app_bundle_identifier,
            BTTEnabled: 1,
            BTTEnabled2: 1,
            BTTLayoutIndependentActionChar: "w",
            BTTShortcutToSend: "55,13",
        }))
        triggers = read()
    }
    if (triggers.length !== 1 || !matches(triggers[0])) {
        throw Error("Expected one global 3 Finger Swipe Down → ⌘W. Check BetterTouchTool for conflicts.")
    }
    return "3 Finger Swipe Down → ⌘W"
}
