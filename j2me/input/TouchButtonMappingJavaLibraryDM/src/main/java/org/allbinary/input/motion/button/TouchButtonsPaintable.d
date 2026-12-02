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
module org_allbinary_input_motion_button_TouchButtonsPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_input_motion_button_TouchButtonFactory;
static import org_allbinary_input_motion_button_TouchButton;

class TouchButtonsPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias TouchButtonFactory = org_allbinary_input_motion_button_TouchButtonFactory.TouchButtonFactory;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    BasicColor foregroundBasicColor;
    int foregroundColor;
    BasicColorSetUtil basicSetColorUtil;
    private TouchButtonFactory touchButtonFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonsPaintable()
{
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.touchButtonFactory = TouchButtonFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(BasicColor basicColor)
    {
        this.jfields_TouchButtonsPaintable();
        this.foregroundBasicColor = basicColor;
        this.foregroundColor = basicColor.intValue();
    }
    

    override void paint(Graphics graphics)
    {
        BasicArrayList list = this.touchButtonFactory.getList();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.foregroundBasicColor, this.foregroundColor);
        TouchButton touchButton;
        for (int index = list.size(); --index >= 0; ) {
            touchButton = jcast!(TouchButton)(list.objectArray[index]);
            touchButton.paint(graphics);
        }
        for (int index = list.size(); --index >= 0; ) {
            touchButton = jcast!(TouchButton)(list.objectArray[index]);
            touchButton.paintHint(graphics);
        }
    }
}

