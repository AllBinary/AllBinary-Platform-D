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
module org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_graphics_draw_KeyValueDrawCharArray;
static import org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition;

class GeologicalResourceInfoHudPaintable : org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias WaypointInfoHudPaintable = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias KeyValueDrawCharArray = org_allbinary_graphics_draw_KeyValueDrawCharArray.KeyValueDrawCharArray;
    alias GeologicalGeographicMapCellPosition = org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition.GeologicalGeographicMapCellPosition;
    private KeyValueDrawCharArray keyvalueDrawString;
    private int fontHeight = 0;
    enum string RESOURCES = "Resources: ";
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "updateSelectionInfo") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "updateSelectionInfo").length > 0) alias updateSelectionInfo = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable.updateSelectionInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable.paint;
    

    this()
    {
        this.keyvalueDrawString = new KeyValueDrawCharArray(GeologicalResourceInfoHudPaintable.RESOURCES, this.textX);
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.fontHeight = (2 * font.getHeight());
    }
    

    override void updateSelectionInfo()
    {
        super.updateSelectionInfo();
        RTSLayer rtsLayer = jcast!(RTSLayer)(this.rtsLayerP);
        BasicArrayList list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        int total = 0;
        for (int index = list.size(); --index >= 0; ) {
            GeologicalGeographicMapCellPosition geographicMapCellPosition = jcast!(GeologicalGeographicMapCellPosition)(list.get(index));
            total += geographicMapCellPosition.getGeologicalResource().getTotal();
        }
        this.keyvalueDrawString.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits());
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        this.keyvalueDrawString.paint(graphics, (this.y + this.fontHeight));
    }
}

