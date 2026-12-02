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
module org_allbinary_game_layer_UpgradableRTSLayerHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_logic_java_character_CharArrayFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_RTSLayerCompositePaintable;
static import org_allbinary_game_layer_UpgradableWideRTSLayerPaintable;
static import org_allbinary_game_layer_RTSLayer;

class UpgradableRTSLayerHudPaintable : org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias CharArrayFactory = org_allbinary_logic_java_character_CharArrayFactory.CharArrayFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias RTSLayerCompositePaintable = org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable;
    alias UpgradableWideRTSLayerPaintable = org_allbinary_game_layer_UpgradableWideRTSLayerPaintable.UpgradableWideRTSLayerPaintable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    private string PERCENT = "%";
    private CollidableDestroyableDamageableLayer rtsLayer;
    int costY;
    int costY1;
    private int percentCompleteX2;
    private RTSLayerCompositePaintable rtsLayerCompositePaintableLateInit;
    private int charHeight;
    private int charWidth;
    private int percentComplete;
    private int percentCompleteX;
    private wchar[] percentCompleteArray;
    private int currentTotalDigits;
    private static __gshared UpgradableRTSLayerHudPaintable jcell_instance;
    private static ref UpgradableRTSLayerHudPaintable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new UpgradableRTSLayerHudPaintable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpgradableRTSLayerHudPaintable()
{
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
    this.percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray();
}
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "update") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "update").length > 0) alias update = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.update;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo").length > 0) alias updateSelectionInfo = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateSelectionInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateInfo") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateInfo").length > 0) alias updateInfo = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.paint;
    

    static UpgradableRTSLayerHudPaintable getInstance()
    {
        return UpgradableRTSLayerHudPaintable.instance;
    }
    

    this()
    {
        this.jfields_UpgradableRTSLayerHudPaintable();
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.charWidth = MyFontProcessor.defaultCharWidth(font);
    }
    

    override void update()
    {
        super.update();
        CommonButtons commonButtons = CommonButtons.getInstance();
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE);
        this.costY1 = (this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight);
        this.percentCompleteX2 = this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth;
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        if (displayInfoSingleton.getLastWidth() > 320) {
            this.rtsLayerCompositePaintableLateInit = new UpgradableWideRTSLayerPaintable(this);
        } else {
            this.rtsLayerCompositePaintableLateInit = new RTSLayerCompositePaintable(this);
        }
    }
    

    override void updateSelectionInfo()
    {
        RTSLayer rtsLayer = jcast!(RTSLayer)(this.getRtsLayer());
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
    }
    

    override void updateInfo()
    {
        RTSLayer rtsLayer = jcast!(RTSLayer)(this.getRtsLayer());
        this.percentComplete = rtsLayer.getPercentComplete();
        if (this.percentComplete < 10) {
            this.percentCompleteX = 32;
        } else if (this.percentComplete < 100) {
            this.percentCompleteX = 24;
        } else {
            this.percentCompleteX = 16;
        }
        this.percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(this.percentComplete);
        this.currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits();
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        this.rtsLayerCompositePaintableLateInit.paint(graphics);
        graphics.drawChars(this.percentCompleteArray, 0, this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, 0);
        graphics.drawString(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    void setRtsLayer(RTSLayer rtsLayer)
    {
        this.rtsLayer = rtsLayer;
    }
    

    CollidableDestroyableDamageableLayer getRtsLayer()
    {
        return this.rtsLayer;
    }
}

