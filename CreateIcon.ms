-- ============================================================
-- AutoSnapToggle - Icon Generator
-- File: CreateIcon.ms
-- Run this once to generate the BMP icon files.
-- Icons are created in: [maxroot]\UI_ln\Icons\AutoSnapToggle\
-- ============================================================

fn createAutoSnapIcon = (
    local iconDir = (getDir #maxroot) + "UI_ln\\Icons\\AutoSnapToggle\\"
    
    -- Create directory if it doesn't exist
    if not (doesFileExist iconDir) do (
        makeDir iconDir
    )
    
    -- We create two bitmaps: 16x16 and 24x24
    -- 3ds Max icon files: <name>_16i.bmp  (16x16 icons strip)
    --                     <name>_24i.bmp  (24x24 icons strip)
    -- Each file is a horizontal strip where each frame is W pixels wide.
    -- For a single icon we just need one frame.
    
    -- ---- 16x16 icon ----
    local bmp16 = bitmap 16 16 color:(color 40 40 40)
    
    -- Draw a simple magnet/snap icon in cyan on dark background
    -- Background fill (dark gray)
    for x = 0 to 15 do
        for y = 0 to 15 do
            setPixels bmp16 [x,y] #((color 38 38 45))
    
    -- Draw magnet U-shape outline in cyan
    local cyan = color 0 212 255
    local orange = color 255 140 0
    local white = color 220 220 220
    
    -- U-shape left arm (rows 2-9, col 2-4)
    for y = 2 to 9 do (
        setPixels bmp16 [2,y] #(cyan)
        setPixels bmp16 [3,y] #(cyan)
        setPixels bmp16 [4,y] #(cyan)
    )
    -- U-shape right arm (rows 2-9, col 11-13)
    for y = 2 to 9 do (
        setPixels bmp16 [11,y] #(cyan)
        setPixels bmp16 [12,y] #(cyan)
        setPixels bmp16 [13,y] #(cyan)
    )
    -- U-shape bottom bar (cols 2-13, rows 10-11)
    for x = 2 to 13 do (
        setPixels bmp16 [x,10] #(cyan)
        setPixels bmp16 [x,11] #(cyan)
    )
    -- Magnet poles (orange tips at top)
    for x = 2 to 4 do (
        setPixels bmp16 [x,1] #(orange)
        setPixels bmp16 [x,0] #(orange)
    )
    for x = 11 to 13 do (
        setPixels bmp16 [x,1] #(orange)
        setPixels bmp16 [x,0] #(orange)
    )
    -- Lightning bolt in center (snap indicator)
    setPixels bmp16 [7,4] #(white)
    setPixels bmp16 [8,4] #(white)
    setPixels bmp16 [6,5] #(white)
    setPixels bmp16 [7,5] #(white)
    setPixels bmp16 [8,6] #(white)
    setPixels bmp16 [9,6] #(white)
    setPixels bmp16 [7,6] #(white)
    setPixels bmp16 [8,7] #(white)
    setPixels bmp16 [6,8] #(white)
    setPixels bmp16 [7,8] #(white)
    
    save bmp16 (iconDir + "AutoSnapToggle_16i.bmp")
    close bmp16
    
    -- ---- 24x24 icon ----
    local bmp24 = bitmap 24 24 color:(color 40 40 40)
    
    for x = 0 to 23 do
        for y = 0 to 23 do
            setPixels bmp24 [x,y] #((color 38 38 45))
    
    -- U-shape left arm
    for y = 3 to 14 do (
        for x = 3 to 6 do setPixels bmp24 [x,y] #(cyan)
    )
    -- U-shape right arm
    for y = 3 to 14 do (
        for x = 17 to 20 do setPixels bmp24 [x,y] #(cyan)
    )
    -- U-shape bottom bar
    for x = 3 to 20 do (
        setPixels bmp24 [x,15] #(cyan)
        setPixels bmp24 [x,16] #(cyan)
        setPixels bmp24 [x,17] #(cyan)
    )
    -- Poles
    for x = 3 to 6 do (
        setPixels bmp24 [x,1] #(orange)
        setPixels bmp24 [x,2] #(orange)
    )
    for x = 17 to 20 do (
        setPixels bmp24 [x,1] #(orange)
        setPixels bmp24 [x,2] #(orange)
    )
    -- Lightning bolt
    for row in #(#(11,5), #(10,6),(#(11,6)), #(12,7),(#(11,7)), #(13,8),(#(12,8)), #(11,9),(#(10,9)), #(11,10)) do (
        -- simplified: draw diagonal
    )
    -- Draw lightning bolt manually
    setPixels bmp24 [11,4] #(white); setPixels bmp24 [12,4] #(white)
    setPixels bmp24 [10,5] #(white); setPixels bmp24 [11,5] #(white); setPixels bmp24 [12,5] #(white)
    setPixels bmp24 [10,6] #(white); setPixels bmp24 [11,6] #(white); setPixels bmp24 [12,7] #(white)
    setPixels bmp24 [11,7] #(white); setPixels bmp24 [12,8] #(white); setPixels bmp24 [13,8] #(white)
    setPixels bmp24 [11,9] #(white); setPixels bmp24 [12,9] #(white)
    setPixels bmp24 [10,10] #(white); setPixels bmp24 [11,10] #(white)
    
    save bmp24 (iconDir + "AutoSnapToggle_24i.bmp")
    close bmp24
    
    format "AutoSnapToggle: Icons created at %\n" iconDir
    return iconDir
)

createAutoSnapIcon()
