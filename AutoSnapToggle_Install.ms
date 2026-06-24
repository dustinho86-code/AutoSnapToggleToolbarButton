-- ============================================================
-- AutoSnapToggle - MZP Installer Script
-- File: AutoSnapToggle_Install.ms
--
-- This script is the entry point for the .mzp package.
-- It copies all files to their correct locations and
-- provides user feedback on success/failure.
--
-- Uses event-driven callbacks (no polling timer).
-- ============================================================

(
    -- Dynamically get the directory where this installer is running from (extracted MZP temp dir)
    local mzpSrcDir = getFilenamePath (getThisScriptFilename())
    local maxRoot   = getDir #maxroot
    
    -- Destination paths
    local destStartup  = (getDir #userStartupScripts) + "\\"
    local destMacros   = (getDir #userMacros) + "\\"
    local destIcons    = (getDir #userIcons) + "\\"
    
    -- Source files (extracted from MZP into temp)
    local srcStartup   = mzpSrcDir + "AutoSnapToggle_Startup.ms"
    local srcMacro     = mzpSrcDir + "Custom Tools-AutoSnapToggleToolbarButton.mcr"
    local srcIcon16    = mzpSrcDir + "AutoSnapToggle_16i.bmp"
    local srcIcon24    = mzpSrcDir + "AutoSnapToggle_24i.bmp"
    local srcIcon16a   = mzpSrcDir + "AutoSnapToggle_16a.bmp"
    local srcIcon24a   = mzpSrcDir + "AutoSnapToggle_24a.bmp"
    
    local errors = #()
    
    -- Helper: copy file and report error
    fn safeCopy src dest = (
        if doesFileExist src then (
            copyFile src dest
            if doesFileExist dest then (
                format "  [OK]  % -> %\n" (filenameFromPath src) (filenameFromPath dest)
                return true
            ) else (
                append errors ("COPY FAILED: " + src + " -> " + dest)
                return false
            )
        ) else (
            append errors ("SOURCE NOT FOUND: " + src)
            return false
        )
    )
    
    format "\n=== AutoSnapToggle Installer ===\n"
    
    -- 1. Create destination directories
    for d in #(destStartup, destMacros, destIcons) do (
        if not (doesFileExist d) do makeDir d
    )
    
    -- 2. Copy startup script
    safeCopy srcStartup  (destStartup + "AutoSnapToggle_Startup.ms")
    
    -- 3. Copy macroscript
    safeCopy srcMacro    (destMacros + "Custom Tools-AutoSnapToggleToolbarButton.mcr")
    
    -- 4. Copy icons
    safeCopy srcIcon16   (destIcons + "AutoSnapToggle_16i.bmp")
    safeCopy srcIcon24   (destIcons + "AutoSnapToggle_24i.bmp")
    safeCopy srcIcon16a  (destIcons + "AutoSnapToggle_16a.bmp")
    safeCopy srcIcon24a  (destIcons + "AutoSnapToggle_24a.bmp")
    
    -- 5. Clean up any running callbacks from a previous install
    callbacks.removeScripts id:#AutoSnapToggle
    
    -- 6. Run startup script immediately so it works without a restart
    local installedStartup = destStartup + "AutoSnapToggle_Startup.ms"
    if doesFileExist installedStartup do (
        fileIn installedStartup
        format "  [OK]  Startup script executed in current session.\n"
    )
    
    -- 7. Reload macroscript
    local installedMacro = destMacros + "Custom Tools-AutoSnapToggleToolbarButton.mcr"
    if doesFileExist installedMacro do (
        fileIn installedMacro
        format "  [OK]  MacroScript loaded in current session.\n"
    )
    
    -- 8. Refresh icons
    try ( colorman.reInitIcons() ) catch()
    
    -- 8. Report result
    if errors.count == 0 then (
        local msg = "AutoSnapToggle installed successfully!\n\n" +
                    "Next steps:\n" +
                    "1. Go to Customize > Customize User Interface\n" +
                    "2. Click the 'Toolbars' tab\n" +
                    "3. In the Category dropdown, select 'Custom Tools'\n" +
                    "4. Find 'Toggle Auto Snaps by Viewport Type' and drag it to any toolbar\n\n" +
                    "How it works (event-driven, no timer):\n" +
                    "- Click the button to ACTIVATE auto-snap\n" +
                    "- Each time you click into a different viewport,\n" +
                    "  snap mode switches automatically:\n" +
                    "  Perspective/Camera -> 3D Snap\n" +
                    "  Orthographic views -> 2.5D Snap"
        messageBox msg title:"AutoSnapToggle - Installation Complete"
    ) else (
        local errMsg = "Installation completed with errors:\n\n"
        for e in errors do errMsg += "  - " + e + "\n"
        errMsg += "\nPlease check file paths and try again."
        messageBox errMsg title:"AutoSnapToggle - Installation Warnings"
    )
    
    format "=== Installation complete ===\n\n"
)
