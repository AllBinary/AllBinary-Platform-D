/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_TechnologyRTSInterfaceImageItem;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_form_item_ABCustomImageItem;
static import org_allbinary_logic_java_character_CharArrayFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_logic_math_PrimitiveLongUtil;
static import org_allbinary_game_layer_RTSInterface;

class TechnologyRTSInterfaceImageItem : org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias ABCustomImageItem = org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem;
    alias CharArrayFactory = org_allbinary_logic_java_character_CharArrayFactory.CharArrayFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    alias RTSInterface = org_allbinary_game_layer_RTSInterface.RTSInterface;
    private RTSInterface rtsInterface;
    private PrimitiveLongUtil primitiveLongUtil;
    private string LEVEL = "Level";
    private string COST = "Cost";
    private string DOLLAR = "$";
    private MyFontProcessor myFontProcessor;
    private wchar[] costString;
    private int costLength;
    private wchar[] levelString;
    private int levelLength;
    private int adjustedCostLabelY;
    private int adjustedCostX;
    private int adjustedCostY;
    private int adjustedLevelX;
    private int adjustedLevelY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TechnologyRTSInterfaceImageItem()
{
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.costString = CharArrayFactory.getInstance().getZeroCharArray();
    this.levelString = CharArrayFactory.getInstance().getZeroCharArray();
}
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "updateMeasurement") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "paintXY") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem.paintXY;
    

    this(string label, Image img, int layout, string altText, BasicColor basicColor, RTSInterface rtsInterface)
    {
        super(label, img, layout, altText, basicColor, 0);
        this.jfields_TechnologyRTSInterfaceImageItem();
        this.rtsInterface = rtsInterface;
        this.update();
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        int fontHeight = font.getHeight();
        int imageHeight = 0;
        Image image = this.getImage();
        if (image !is NullImage.NULL_IMAGE) {
            imageHeight = image.getHeight();
        }
        this.adjustedCostLabelY = -this.yOffset + imageHeight - (3 * fontHeight);
        this.adjustedCostY = -this.yOffset + imageHeight - (2 * fontHeight);
        this.adjustedCostX = 2 + (jlength(this.DOLLAR) * (fontHeight - 1));
        this.adjustedLevelY = -this.yOffset + imageHeight - fontHeight;
        this.adjustedLevelX = 2 + (jlength(this.LEVEL) * (fontHeight - 1));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    RTSInterface getRtsInterface()
    {
        return this.rtsInterface;
    }
    

    void update()
    {
        this.costString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getUpgradeCost());
        this.levelString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getLevel());
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        super.paintXY(graphics, x, y);
        int xa = x + 2;
        graphics.drawString(this.COST, xa, y + this.adjustedCostLabelY, 0);
        graphics.drawString(this.DOLLAR, xa, y + this.adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.costLength, x + this.adjustedCostX, y + this.adjustedCostY, 0);
        graphics.drawString(this.LEVEL, xa, y + this.adjustedLevelY, 0);
        graphics.drawChars(this.levelString, 0, this.levelLength, x + this.adjustedLevelX, y + this.adjustedLevelY, 0);
    }
}

