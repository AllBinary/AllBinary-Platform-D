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
module org_allbinary_input_motion_button_TouchButtonsPaintableFactory;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_input_motion_button_TouchButtonsPaintable;

class TouchButtonsPaintableFactory : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias TouchButtonsPaintable = org_allbinary_input_motion_button_TouchButtonsPaintable.TouchButtonsPaintable;
    

    static Paintable getInstance(BasicColor basicColor)
    {
        return new TouchButtonsPaintable(basicColor);
    }
}

