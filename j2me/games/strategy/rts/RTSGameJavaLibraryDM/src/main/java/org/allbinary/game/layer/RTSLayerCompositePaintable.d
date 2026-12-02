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
module org_allbinary_game_layer_RTSLayerCompositePaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layer_UpgradableRTSLayerHudPaintable;
static import org_allbinary_game_layer_RTSLayer;

class RTSLayerCompositePaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias UpgradableRTSLayerHudPaintable = org_allbinary_game_layer_UpgradableRTSLayerHudPaintable.UpgradableRTSLayerHudPaintable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    private string upgradeCost;
    private string downGradeCost;
    private string UPGRADE = "Up: $";
    private string DOWNGRADE = "Down: $-";
    UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerCompositePaintable()
{
    this.upgradeCost = StringUtil.getInstance().EMPTY_STRING;
    this.downGradeCost = StringUtil.getInstance().EMPTY_STRING;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
    {
        this.jfields_RTSLayerCompositePaintable();
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
    }
    

    void update(RTSLayer rtsLayer)
    {
        if (rtsLayer.isUpgradeable()) {
            this.setUpgradeCost(jstr(new StringMaker().append(this.UPGRADE).appendint(cast(int) (rtsLayer.getUpgradeCost()))));
        } else {
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable()) {
            this.setDownGradeCost(jstr(new StringMaker().append(this.DOWNGRADE).appendint(rtsLayer.getDowngradeCost())));
        } else {
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
    }
    

    override void paint(Graphics graphics)
    {
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setUpgradeCost(string upgradeCost)
    {
        this.upgradeCost = upgradeCost;
    }
    

    string getUpgradeCost()
    {
        return this.upgradeCost;
    }
    

    void setDownGradeCost(string downGradeCost)
    {
        this.downGradeCost = downGradeCost;
    }
    

    string getDownGradeCost()
    {
        return this.downGradeCost;
    }
}

