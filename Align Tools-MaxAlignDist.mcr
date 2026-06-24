macroScript MaxAlignDist
category:"Align Tools"
tooltip:"Align & Distribute"
buttonText:"Align Tools"
(
    global AlignTools -- Ensure the variable is accessible to the macro
	local iconPath = (getDir #maxroot + "Icons\\Align Icons\\")
    
    try(destroyDialog AlignTools)catch()

    rollout AlignTools "Align & Distribute" width:300 height:170
    (
        -- UI Elements: Alignment
        group "Align" (
            button btn_left width:32 height:32 pos:[15,25] images:#(iconPath + "LA.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Left"
            button btn_h_center width:32 height:32 pos:[50,25] images:#(iconPath + "HC.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Horizontal Centers"
            button btn_right width:32 height:32 pos:[85,25] images:#(iconPath + "RA.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Right"
            
            button btn_top width:32 height:32 pos:[130,25] images:#(iconPath + "TA.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Top"
            button btn_v_center width:32 height:32 pos:[165,25] images:#(iconPath + "VC.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Vertical Centers"
            button btn_bottom width:32 height:32 pos:[200,25] images:#(iconPath + "BA.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Bottom"
            
            button btn_full_center width:32 height:32 pos:[245,25] images:#(iconPath + "CA.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Align Centers"
        )
        
        -- UI Elements: Distribution
        group "Distribute" (
            spinner spn_dist "Distance: " range:[-10000,10000,10.0] type:#worldunits scale:1.0 width:100 align:#left offset:[0,5]
            button btn_dist_h width:32 height:32 pos:[15,115] images:#(iconPath + "DE.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Distribute Horizontal (X)"
            button btn_dist_v width:32 height:32 pos:[50,115] images:#(iconPath + "DV.bmp", undefined, 1, 1, 1, 1, 1) tooltip:"Distribute Vertical (Y)"
        )

        -- Logic: Bounding Box Helper
        fn getSelectionBounds sel = (
            local bMin = [1e9, 1e9, 1e9], bMax = [-1e9, -1e9, -1e9]
            for obj in sel do (
                if obj.min.x < bMin.x then bMin.x = obj.min.x
                if obj.min.y < bMin.y then bMin.y = obj.min.y
                if obj.max.x > bMax.x then bMax.x = obj.max.x
                if obj.max.y > bMax.y then bMax.y = obj.max.y
            )
            #(bMin, bMax, (bMin + bMax)/2.0)
        )

        -- Logic: Align Function
        fn alignSelection axis type = (
            local sel = selection as array
            if sel.count < 2 then return messageBox "Select 2 or more objects."
            local bounds = getSelectionBounds sel
            undo "Align" on (
                for obj in sel do (
                    case of (
                        (axis == #x and type == #min): obj.pos.x += (bounds[1].x - obj.min.x)
                        (axis == #x and type == #center): obj.pos.x += (bounds[3].x - obj.center.x)
                        (axis == #x and type == #max): obj.pos.x += (bounds[2].x - obj.max.x)
                        (axis == #y and type == #min): obj.pos.y += (bounds[1].y - obj.min.y)
                        (axis == #y and type == #center): obj.pos.y += (bounds[3].y - obj.center.y)
                        (axis == #y and type == #max): obj.pos.y += (bounds[2].y - obj.max.y)
                    )
                )
            )
        )

        -- Logic: Distribute with User Distance
        fn distributeWithSpacing axis spacing = (
            local sel = selection as array
            if sel.count < 2 then return messageBox "Select 2 or more objects."
            
            undo "Distribute" on (
                if axis == #x then (
                    fn sortByX o1 o2 = (if o1.min.x < o2.min.x then -1 else 1)
                    qsort sel sortByX
                    for i = 2 to sel.count do (
                        local prevMax = sel[i-1].max.x
                        local objOffset = (prevMax + spacing) - sel[i].min.x
                        move sel[i] [objOffset, 0, 0]
                    )
                ) else (
                    fn sortByY o1 o2 = (if o1.min.y < o2.min.y then -1 else 1)
                    qsort sel sortByY
                    for i = 2 to sel.count do (
                        local prevMax = sel[i-1].max.y
                        local objOffset = (prevMax + spacing) - sel[i].min.y
                        move sel[i] [0, objOffset, 0]
                    )
                )
            )
        )

        -- Event Handlers
        on btn_left pressed do alignSelection #x #min
        on btn_h_center pressed do alignSelection #x #center
        on btn_right pressed do alignSelection #x #max
        on btn_top pressed do alignSelection #y #max
        on btn_v_center pressed do alignSelection #y #center
        on btn_bottom pressed do alignSelection #y #min
        on btn_full_center pressed do (alignSelection #x #center; alignSelection #y #center)
        on btn_dist_h pressed do distributeWithSpacing #x spn_dist.value
        on btn_dist_v pressed do distributeWithSpacing #y spn_dist.value
    )

    on execute do createDialog AlignTools
)