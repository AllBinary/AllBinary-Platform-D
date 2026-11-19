/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_input_motion_button_TouchButtonsPaintableCompositeFactory;

import jall;
static import org_allbinary_game_input_mapping_InputMappingInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_paint_ProcessPaintable;
static import org_allbinary_input_motion_button_TouchButtonsPaintableComposite;

class TouchButtonsPaintableCompositeFactory : JObjectBase
{
    alias InputMappingInterface = org_allbinary_game_input_mapping_InputMappingInterface.InputMappingInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ProcessPaintable = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable;
    alias TouchButtonsPaintableComposite = org_allbinary_input_motion_button_TouchButtonsPaintableComposite.TouchButtonsPaintableComposite;
    

    static ProcessPaintable getInstance(InputMappingInterface inputMappingInterface, BasicColor basicColor)
    {
        return new TouchButtonsPaintableComposite(inputMappingInterface, basicColor);
    }
}

