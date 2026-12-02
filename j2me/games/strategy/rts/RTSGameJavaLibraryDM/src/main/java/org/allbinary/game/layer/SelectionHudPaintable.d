/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_SelectionHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_input_motion_button_TouchButtonLocationHelper;
static import org_allbinary_logic_math_PrimitiveLongUtil;

class SelectionHudPaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias TouchButtonLocationHelper = org_allbinary_input_motion_button_TouchButtonLocationHelper.TouchButtonLocationHelper;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    int y;
    private PrimitiveLongUtil primitiveLongUtil;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    private int x;
    int textX;
    int imageX;
    private BasicColor basicColor;
    private int color;
    private int width;
    private int height;
    private string name;
    private Animation animationInterface;
    private int backgroundColor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SelectionHudPaintable()
{
    this.y = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17;
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.basicColor = BasicColorFactory.getInstance().BLACK;
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
    this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    

    this()
    {
        this.jfields_SelectionHudPaintable();
        this.update();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        CommonButtons commonButtons = CommonButtons.getInstance();
        Font font = graphics.getFont();
        this.setHeight(commonButtons.STANDARD_BUTTON_SIZE + font.getHeight());
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void update()
    {
        CommonButtons commonButtons = CommonButtons.getInstance();
        TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        this.x = commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        this.textX = this.getX() + 4;
        this.width = displayInfoSingleton.getLastWidth() - this.getX() * 2;
        this.imageX = this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf() - 10;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void updateSelectionInfo()
    {
    }
    

    void updateInfo()
    {
    }
    

    PrimitiveLongUtil getPrimitiveLongUtil()
    {
        return this.primitiveLongUtil;
    }
    

    void setAnimationInterface(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    void setName(string name)
    {
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
        this.setColor(basicColor.intValue());
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    void setColor(int color)
    {
        this.color = color;
    }
    

    int getColor()
    {
        return this.color;
    }
    

    int getWidth()
    {
        return this.width;
    }
    

    void setHeight(int height)
    {
        this.height = height;
    }
    

    int getHeight()
    {
        return this.height;
    }
    

    int getX()
    {
        return this.x;
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundColor);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.getName(), this.textX, this.y, 0);
    }
}

