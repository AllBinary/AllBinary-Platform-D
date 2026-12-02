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
static import org_allbinary_animation_AnimationInterface;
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

class TouchButton : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterface = org_allbinary_animation_AnimationInterface.AnimationInterface;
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
    LogUtil logUtil;
    CommonStrings commonStrings;
    private TouchButtonInput touchButtonInput;
    private Animation animationInterface;
    Rectangle rawRectangle;
    int xBorder;
    int yBorder;
    Rectangle rectangle;
    CellPosition cellPosition;
    int animationX;
    int animationY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButton()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.rectangle = RectangleFactory.SINGLETON;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(TouchButtonInput touchButtonInput, AnimationInterface animationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
    {
        this.jfields_TouchButton();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = jcast!(Animation)(animationInterface);
        this.rawRectangle = rawRectangle;
        this.cellPosition = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        this.logUtil.putF(jstr(new StringMaker().append("Created: ").append(this.toString())), this, this.commonStrings.CONSTRUCTOR);
    }
    

    override void paint(Graphics graphics)
    {
        this.animationInterface.paintXY(graphics, animationX, this.animationY);
    }
    

    void updateRectangle()
    {
        try {
            int x = this.rawRectangle.getWidth() * this.cellPosition.getColumn();
            int y = this.rawRectangle.getHeight() * this.cellPosition.getRow();
            PointFactory pointFactory = PointFactory.getInstance();
            this.rectangle = new Rectangle(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            GPoint point = this.rectangle.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
    }
    

    CellPosition getCellPositionP()
    {
        return this.cellPosition;
    }
    

    Rectangle getRectangleP()
    {
        return this.rectangle;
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
        stringBuffer.append(stringUtil.toString(this.rectangle));
        stringBuffer.append(" CellPosition: ");
        stringBuffer.append(stringUtil.toString(this.cellPosition));
        stringBuffer.append(" xBorder: ");
        stringBuffer.appendint(this.xBorder);
        stringBuffer.append(" yBorder: ");
        stringBuffer.appendint(this.yBorder);
        return jstr(stringBuffer);
    }
}

