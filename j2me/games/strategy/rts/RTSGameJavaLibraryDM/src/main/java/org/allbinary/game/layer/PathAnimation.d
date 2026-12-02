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
module org_allbinary_game_layer_PathAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_LinePathAnimation;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_AllBinaryTiledLayer;

class PathAnimation : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias LinePathAnimation = org_allbinary_game_layer_LinePathAnimation.LinePathAnimation;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    LogUtil logUtil;
    private LinePathAnimation linePathAnimation;
    private PathFindingLayerInterface pathFindingLayer;
    AllBinaryGameLayerManager allBinaryGameLayerManagerP;
    private BasicColor startColor;
    private BasicColor middleColor;
    private BasicColor endColor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathAnimation()
{
    this.logUtil = LogUtil.getInstance();
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
    this.startColor = BasicColorFactory.getInstance().RED;
    this.middleColor = BasicColorFactory.getInstance().BLUE;
    this.endColor = BasicColorFactory.getInstance().GREEN;
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    

    this(PathFindingLayerInterface pathFindingLayer, LinePathAnimation linePathAnimation)
    {
        this.jfields_PathAnimation();
        this.pathFindingLayer = pathFindingLayer;
        this.linePathAnimation = linePathAnimation;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        try {
            WaypointBehaviorBase waypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior();
            if (waypointBehaviorBase !is null) {
                GeographicMapCellHistory geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
                BasicArrayList list = geographicMapCellHistory.getTracked();
                int size = list.size();
                if (size > 0) {
                    GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
                    BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                    AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    GeographicMapCellPosition geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    GPoint nextPoint;
                    GPoint point;
                    int start = size - 2;
                    for (int index = 0; index < size - 1; index++) {
                        if (index == start) {
                            this.setBasicColorP(this.startColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else if (geographicMapCellHistory.isVisited(geographicMapCellPosition)) {
                            this.setBasicColorP(this.endColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else {
                            this.setBasicColorP(this.middleColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        geographicMapCellPosition = jcast!(GeographicMapCellPosition)(list.get(index));
                        point = geographicMapCellPosition.getMidPoint();
                        geographicMapCellPosition = jcast!(GeographicMapCellPosition)(list.get(index + 1));
                        nextPoint = geographicMapCellPosition.getMidPoint();
                        this.linePathAnimation.paint(graphics, point, nextPoint, tiledLayer);
                    }
                }
            }
        } catch (JException e) {
            this.logUtil.putF("Cleared Target", this, CanvasStrings.getInstance().PAINT);
        }
    }
}

