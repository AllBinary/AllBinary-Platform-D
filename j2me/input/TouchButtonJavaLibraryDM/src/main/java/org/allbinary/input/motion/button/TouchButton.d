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
module org_allbinary_input_motion_button_TouchButton;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_input_motion_button_TouchButtonInput;
static import org_allbinary_input_motion_button_TouchButtonResource;

class TouchButton : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    alias TouchButtonResource = org_allbinary_input_motion_button_TouchButtonResource.TouchButtonResource;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private TouchButtonInput touchButtonInput;
    private Animation animationInterface;
    private Animation hintAnimationInterface;
    Rectangle rawRectangle;
    int xBorder;
    int yBorder;
    Rectangle rectangleP;
    CellPosition cellPositionP;
    int animationX;
    int animationY;
    int hintAnimationY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButton()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.rectangleP = RectangleFactory.SINGLETON;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    static TouchButton createButton(TouchButtonInput touchButtonInput, TouchButtonResource touchButtonResource, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
    {
        return new TouchButton(touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.RESOURCE).getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.HINT).getInstance(0), rawRectangle, cellPosition, xBorder, yBorder);
    }
    

    this(TouchButtonInput touchButtonInput, Animation animationInterface, Animation hintAnimationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
    {
        this.jfields_TouchButton();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = animationInterface;
        this.hintAnimationInterface = hintAnimationInterface;
        this.rawRectangle = rawRectangle;
        this.cellPositionP = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        this.logUtil.putF(jstr(new StringMaker().append("Created: ").append(this.toString())), this, this.commonStrings.CONSTRUCTOR);
    }
    

    void paintHint(Graphics graphics)
    {
        this.hintAnimationInterface.paintXY(graphics, this.animationX, this.hintAnimationY);
    }
    

    override void paint(Graphics graphics)
    {
        this.animationInterface.paintXY(graphics, this.animationX, this.animationY);
    }
    

    void updateRectangle()
    {
        try {
            PointFactory pointFactory = PointFactory.getInstance();
            int x = this.rawRectangle.getWidth() * this.cellPositionP.getColumn();
            int y = this.rawRectangle.getHeight() * this.cellPositionP.getRow();
            this.rectangleP = new Rectangle(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            GPoint point = this.rectangleP.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
            this.hintAnimationY = this.animationY - 32;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
    }
    

    CellPosition getCellPosition()
    {
        return this.cellPositionP;
    }
    

    Rectangle getRectangle()
    {
        return this.rectangleP;
    }
    

    TouchButtonInput getTouchButtonInput()
    {
        return this.touchButtonInput;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append("TouchButton: ");
        stringBuffer.append(stringUtil.toString(this.getRectangle()));
        stringBuffer.append(" CellPosition: ");
        stringBuffer.append(stringUtil.toString(this.cellPositionP));
        stringBuffer.append(" xBorder: ");
        stringBuffer.appendint(this.xBorder);
        stringBuffer.append(" yBorder: ");
        stringBuffer.appendint(this.yBorder);
        return jstr(stringBuffer);
    }
}

