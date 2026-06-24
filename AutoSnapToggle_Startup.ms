-- ============================================================
-- AutoSnapToggle - Startup / Utility Script (Event-Driven)
-- File: AutoSnapToggle_Startup.ms
--
-- Uses 3ds Max's built-in callbacks system to listen for
-- viewport activation events. No timer or polling required.
--
-- Snap logic:
--   Perspective / Camera  ->  3D Snap   (#snap3D)
--   Orthographic views    ->  2.5D Snap (#snap25D)
--
-- Installed to: [maxroot]\scripts\Startup\
-- ============================================================

-- Global state: true = auto-snap is active
global autoSnapToggleEnabled = false
global autoSnapLastViewportIdx = undefined
global autoSnapLastViewportType = undefined

-- Global function references
global startAutoSnapCallback
global stopAutoSnapCallback
global setSnapsBasedOnViewportType

-- -------------------------------------------------------
-- setSnapsBasedOnViewportType
-- Reads the active viewport type and sets the correct snap mode:
--   Perspective / Camera / Isometric  ->  3D Snap
--   Orthographic (Top/Front/Left/etc) ->  2.5D Snap
-- -------------------------------------------------------
fn setSnapsBasedOnViewportType = (
    local currentVpIdx = viewport.activeViewport
    local vpType = viewport.getType()

    -- Only proceed if the user switched to a different viewport,
    -- or changed the type of the current viewport (e.g. from Persp to Top)
    if currentVpIdx == autoSnapLastViewportIdx and vpType == autoSnapLastViewportType do return false
    
    autoSnapLastViewportIdx = currentVpIdx
    autoSnapLastViewportType = vpType

    -- Perspective/Camera/Isometric views use 3D snap
    local is3DView = (vpType == #view_persp_user or
                      vpType == #view_camera     or
                      vpType == #view_iso_user)

    if is3DView then (
        -- Full 3D snap for perspective/camera views
        if snapMode.type != #3D do snapMode.type = #3D
    ) else (
        -- 2.5D snap for orthographic views (Top/Front/Left/etc.)
        if snapMode.type != #2_5D do snapMode.type = #2_5D
    )
    
    -- Ensure the snap toggle is actually turned ON
    if not snapMode.active do snapMode.active = true
    
    return true
)

-- -------------------------------------------------------
-- startAutoSnapCallback
-- Registers a viewport-activate callback.
-- Fires immediately to sync the current viewport's snap mode.
-- -------------------------------------------------------
fn startAutoSnapCallback = (
    if autoSnapToggleEnabled do return true  -- Already active

    -- Register callback: #viewportChange fires when viewports redraw or change.
    -- We use our caching logic inside the function to ignore pan/zoom events.
    callbacks.addScript #viewportChange \
        "setSnapsBasedOnViewportType()" \
        id:#AutoSnapToggle \
        persistent:false

    autoSnapToggleEnabled = true

    -- Sync snap mode for the currently active viewport right now
    setSnapsBasedOnViewportType()

    format "AutoSnapToggle: Callback registered (event-driven).\n"
    return true
)

-- -------------------------------------------------------
-- stopAutoSnapCallback
-- Removes the viewport callback and resets state.
-- -------------------------------------------------------
fn stopAutoSnapCallback = (
    callbacks.removeScripts id:#AutoSnapToggle
    autoSnapToggleEnabled = false
    autoSnapLastViewportIdx = undefined
    autoSnapLastViewportType = undefined
    format "AutoSnapToggle: Callback removed.\n"
)

-- -------------------------------------------------------
-- On reload: remove any stale callbacks from a previous
-- session or script re-evaluation, then reset state.
-- -------------------------------------------------------
callbacks.removeScripts id:#AutoSnapToggle
autoSnapToggleEnabled = false

format "AutoSnapToggle: Utility functions loaded (event-driven, no timer).\n"
