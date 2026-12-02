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
module org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_graphics_draw_KeyValueDrawString;

class WaypointInfoHudPaintable : org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias KeyValueDrawString = org_allbinary_graphics_draw_KeyValueDrawString.KeyValueDrawString;
    private KeyValueDrawString keyvalueDrawString;
    PathFindingLayerInterface rtsLayerP;
    private int textLine2Y;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointInfoHudPaintable()
{
    this.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
}
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateSelectionInfo").length > 0) alias updateSelectionInfo = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateSelectionInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.paint;
    

    this()
    {
        this.jfields_WaypointInfoHudPaintable();
        this.keyvalueDrawString = new KeyValueDrawString("Owner: ", this.textX);
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.textLine2Y = (this.y + font.getHeight());
    }
    

    override void updateSelectionInfo()
    {
        RTSLayer rtsLayer = jcast!(RTSLayer)(this.rtsLayerP);
        this.setName(rtsLayer.getName());
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.keyvalueDrawString.update(rtsLayer.getParentLayer().getName());
    }
    

    void setRtsLayer(RTSLayer rtsLayer)
    {
        this.rtsLayerP = rtsLayer;
    }
    

    PathFindingLayerInterface getRtsLayer()
    {
        return this.rtsLayerP;
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        this.keyvalueDrawString.paint(graphics, this.textLine2Y);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
}

