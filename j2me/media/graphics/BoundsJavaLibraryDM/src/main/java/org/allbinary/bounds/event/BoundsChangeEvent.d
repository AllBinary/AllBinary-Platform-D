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
module org_allbinary_bounds_event_BoundsChangeEvent;

import jall;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class BoundsChangeEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    

    this(Rectangle rectangle)
    {
        super(rectangle);
    }
    

    Rectangle getRectangle()
    {
        return jcast!(Rectangle)(this.getSource());
    }
}

