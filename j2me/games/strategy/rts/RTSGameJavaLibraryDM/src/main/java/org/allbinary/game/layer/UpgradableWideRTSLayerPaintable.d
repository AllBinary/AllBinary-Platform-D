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
module org_allbinary_game_layer_UpgradableWideRTSLayerPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_layer_RTSLayerCompositePaintable;
static import org_allbinary_game_layer_UpgradableRTSLayerHudPaintable;
static import org_allbinary_game_layer_RTSLayer;

class UpgradableWideRTSLayerPaintable : org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias RTSLayerCompositePaintable = org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable;
    alias UpgradableRTSLayerHudPaintable = org_allbinary_game_layer_UpgradableRTSLayerHudPaintable.UpgradableRTSLayerHudPaintable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    private string cost;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpgradableWideRTSLayerPaintable()
{
    this.cost = StringUtil.getInstance().EMPTY_STRING;
}
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable, "update") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable, "update").length > 0) alias update = org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable.update;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_RTSLayerCompositePaintable.RTSLayerCompositePaintable.paint;
    

    this(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
    {
        super(upgradableRTSLayerHudPaintable);
        this.jfields_UpgradableWideRTSLayerPaintable();
    }
    

    override void update(RTSLayer rtsLayer)
    {
        super.update(rtsLayer);
        this.setCost(jstr(new StringMaker().append(this.getUpgradeCost()).append(CommonSeps.getInstance().SPACE).append(this.getDownGradeCost())));
    }
    

    override void paint(Graphics graphics)
    {
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setCost(string cost)
    {
        this.cost = cost;
    }
    

    string getCost()
    {
        return this.cost;
    }
}

