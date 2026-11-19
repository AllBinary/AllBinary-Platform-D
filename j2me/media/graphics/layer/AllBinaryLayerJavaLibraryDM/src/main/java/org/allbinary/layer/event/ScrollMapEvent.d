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
module org_allbinary_layer_event_ScrollMapEvent;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class ScrollMapEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private int dx;
    private int dy;
    

    this(JObject anyType)
    {
        super(anyType);
    }
    

    void setDx(int dx)
    {
        this.dx = dx;
    }
    

    int getDx()
    {
        return this.dx;
    }
    

    void setDy(int dy)
    {
        this.dy = dy;
    }
    

    int getDy()
    {
        return this.dy;
    }
    

    void setDxDy(int dx, int dy)
    {
        this.dx = dx;
        this.dy = dy;
    }
}

