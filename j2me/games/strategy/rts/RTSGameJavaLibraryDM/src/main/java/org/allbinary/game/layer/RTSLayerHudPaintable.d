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
module org_allbinary_game_layer_RTSLayerHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_AndroidUtil;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_part_weapon_BasicWeaponPart;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_RTSLayer;

class RTSLayerHudPaintable : org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    private string[] weaponProperties;
    private CollidableDestroyableDamageableLayer rtsLayer;
    int costY;
    int costY1;
    private int fontHeight;
    private static __gshared RTSLayerHudPaintable jcell_instance;
    private static ref RTSLayerHudPaintable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RTSLayerHudPaintable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerHudPaintable()
{
    this.weaponProperties = StringUtil.getInstance().getArrayInstance();
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo").length > 0) alias updateSelectionInfo = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateSelectionInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.paint;
    

    static RTSLayerHudPaintable getInstance()
    {
        return RTSLayerHudPaintable.instance;
    }
    

    this()
    {
        this.jfields_RTSLayerHudPaintable();
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.costY1 = (this.y + ((cast(int) this.weaponProperties.length + 1) * this.fontHeight));
        if (!AndroidUtil.isAndroid()) {
            this.costY = this.costY1;
        } else {
            this.costY = (this.y + ((cast(int) this.weaponProperties.length + 2) * this.fontHeight));
        }
    }
    

    override void updateSelectionInfo()
    {
        this.setName(this.getRtsLayer().getName());
        BasicWeaponPart partInterface = jcast!(BasicWeaponPart)(this.getRtsLayer().getPartInterfaceArray()[0]);
        this.weaponProperties = partInterface.getWeaponProperties().toStringArray();
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        int size = cast(int) this.weaponProperties.length;
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.weaponProperties[index], this.textX, this.y + ((index + 1) * this.fontHeight), 0);
        }
    }
    

    void setRtsLayer(RTSLayer rtsLayer)
    {
        this.rtsLayer = rtsLayer;
    }
    

    private CollidableDestroyableDamageableLayer getRtsLayer()
    {
        return this.rtsLayer;
    }
}

