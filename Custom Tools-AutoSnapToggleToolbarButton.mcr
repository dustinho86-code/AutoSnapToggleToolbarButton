macroScript AutoSnapToggleToolbarButton
category:"Custom Tools"
tooltip:"Toggle Auto Snaps by Viewport Type\nPerspective/Camera -> 3D Snap\nOrthographic views -> 2.5D Snap\n(Event-driven - no CPU polling)"
buttonText:"Auto Snaps"
icon:#("AutoSnapToggle", 1)
(
    -- -------------------------------------------------------
    -- Declare globals to avoid local scope shadowing
    -- -------------------------------------------------------
    global autoSnapToggleEnabled
    global startAutoSnapCallback
    global stopAutoSnapCallback

    -- -------------------------------------------------------
    -- isChecked: Button shows as "pressed" while callback is active
    -- -------------------------------------------------------
    on isChecked return (autoSnapToggleEnabled == true)

    -- -------------------------------------------------------
    -- execute: Toggle the viewport callback on/off
    -- -------------------------------------------------------
    on execute do (
        -- Safety fallback: if startup script wasn't loaded yet,
        -- try to load it now before calling any functions.
        if startAutoSnapCallback == undefined do (
            local startupScript = (getDir #userStartupScripts) + "\\AutoSnapToggle_Startup.ms"
            if doesFileExist startupScript then (
                fileIn startupScript
            ) else (
                local msg = "AutoSnapToggle startup script not found!\n\nExpected at:\n" + startupScript + "\n\nPlease re-install the AutoSnapToggle package."
                messageBox msg title:"AutoSnapToggle - Error"
                return undefined
            )
        )

        if autoSnapToggleEnabled == false or autoSnapToggleEnabled == undefined then (
            -- ACTIVATE: register the viewport callback
            startAutoSnapCallback()
        ) else (
            -- DEACTIVATE: remove the viewport callback
            stopAutoSnapCallback()
        )
    )
)
