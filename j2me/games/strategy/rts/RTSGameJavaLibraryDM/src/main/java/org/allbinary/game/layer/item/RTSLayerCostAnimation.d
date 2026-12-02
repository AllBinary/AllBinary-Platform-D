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
module org_allbinary_game_layer_item_RTSLayerCostAnimation;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_CostLayerInterfaceFactoryInterface;
static import org_allbinary_game_rts_technology_event_TechEventListenerInterface;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_math_PrimitiveLongUtil;
static import org_allbinary_logic_util_event_EventStrings;

class RTSLayerCostAnimation : org_allbinary_animation_Animation.Animation, org_allbinary_game_rts_technology_event_TechEventListenerInterface.TechEventListenerInterface, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias CostLayerInterfaceFactoryInterface = org_allbinary_game_layer_CostLayerInterfaceFactoryInterface.CostLayerInterfaceFactoryInterface;
    alias TechEventListenerInterface = org_allbinary_game_rts_technology_event_TechEventListenerInterface.TechEventListenerInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    LogUtil logUtil;
    private PrimitiveLongUtil primitiveLongUtil;
    private string DOLLAR = "$";
    private Image image;
    private CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface;
    private MyFontProcessor myFontProcessor;
    private wchar[] costString;
    private int len;
    private int adjustedCostX;
    private int fontHeight = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerCostAnimation()
{
    this.logUtil = LogUtil.getInstance();
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.costString = NullUtil.getInstance().NULL_CHAR_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    

    this(Image image, CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        this.jfields_RTSLayerCostAnimation();
        this.image = image;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        this.update();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.adjustedCostX = font.stringWidth(this.DOLLAR);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void onEvent(AllBinaryEventObject event)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onTechEvent(AllBinaryEventObject event)
    {
        try {
            this.update();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e);
        }
    }
    

    void update()
    {
        this.len = 0;
        this.costString = this.primitiveLongUtil.getCharArray(this.layerInterfaceFactoryInterface.getCost());
        this.len = this.primitiveLongUtil.getCurrentTotalDigits();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        super.paintXY(graphics, x, y);
        int adjustedCostY = this.image.getHeight() - this.fontHeight;
        int xa = x + 2;
        graphics.drawString(this.DOLLAR, xa, y + adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.len, x + this.adjustedCostX, y + adjustedCostY, 0);
    }
}

