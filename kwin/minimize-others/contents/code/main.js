let focusMode = false;
let minimizedByUs = [];
let borderHiddenOn = null;
let borderMargins = null;

function hideBorder(w) {
    const frame = w.frameGeometry;
    const client = w.clientGeometry;
    const { x, y, width, height } = client;
    borderMargins = w.fullScreen || w.maximizeMode ? null : {
        left: x - frame.x,
        top: y - frame.y,
        width: frame.width - width,
        height: frame.height - height,
    };
    w.noBorder = true;
    if (borderMargins) w.frameGeometry = { x, y, width, height };
    borderHiddenOn = w;
}

function restoreBorder() {
    const w = borderHiddenOn;
    const { x, y, width, height } = w.frameGeometry;
    w.noBorder = false;
    if (borderMargins && !w.fullScreen && !w.maximizeMode) {
        w.frameGeometry = {
            x: x - borderMargins.left,
            y: y - borderMargins.top,
            width: width + borderMargins.width,
            height: height + borderMargins.height,
        };
    }
    borderHiddenOn = null;
}

function setShellOpacity(opacity) {
    for (const w of workspace.windowList()) {
        if (w.desktopWindow || w.dock) w.opacity = opacity;
    }
}

function enterFocusMode(active) {
    minimizedByUs = workspace.windowList().filter(w =>
        w !== active && w.normalWindow && w.minimizable && !w.minimized);
    for (const w of minimizedByUs) w.minimized = true;
    setShellOpacity(0);
    if (!active.noBorder) hideBorder(active);
    focusMode = true;
}

function leaveFocusMode(active) {
    for (const w of minimizedByUs) w.minimized = false;
    minimizedByUs = [];
    setShellOpacity(1);
    if (borderHiddenOn) restoreBorder();
    if (active) workspace.activeWindow = active;
    focusMode = false;
}

workspace.windowRemoved.connect(removed => {
    minimizedByUs = minimizedByUs.filter(w => w !== removed);
    if (borderHiddenOn === removed) borderHiddenOn = null;
});

registerShortcut("MinimizeOthers", "Minimize all windows except active", "Meta+X", () => {
    const active = workspace.activeWindow;
    if (focusMode) leaveFocusMode(active);
    else if (active && active.normalWindow) enterFocusMode(active);
});
