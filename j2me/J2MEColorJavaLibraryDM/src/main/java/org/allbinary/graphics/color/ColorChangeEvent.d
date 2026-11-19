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
module org_allbinary_graphics_color_ColorChangeEvent;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColor;

class ColorChangeEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private BasicColor basicColor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorChangeEvent()
{
    this.basicColor = BasicColorFactory.getInstance().WHITE;
}
    

    this(JObject anyType)
    {
        super(anyType);
        this.jfields_ColorChangeEvent();
    }
    

    void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
}

