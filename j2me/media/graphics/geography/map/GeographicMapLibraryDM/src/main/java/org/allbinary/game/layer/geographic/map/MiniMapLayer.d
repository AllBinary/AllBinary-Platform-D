/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_layer_geographic_map_MiniMapLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_animation_vector_CircleFilledAnimation;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventHandler;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventListenerInterface;
static import org_allbinary_view_ViewPositionBase;

class MiniMapLayer : org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventListenerInterface.GeographicMapCellPositionEventListenerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias CircleFilledAnimation = org_allbinary_animation_vector_CircleFilledAnimation.CircleFilledAnimation;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionEvent = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent.GeographicMapCellPositionEvent;
    alias GeographicMapCellPositionEventHandler = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventHandler.GeographicMapCellPositionEventHandler;
    alias GeographicMapCellPositionEventListenerInterface = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventListenerInterface.GeographicMapCellPositionEventListenerInterface;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    AllBinaryTiledLayer allBinaryTiledLayer;
    private BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
    private BasicArrayList list;
    private BasicArrayList basicColorList;
    private BasicArrayList positionList;
    private CircleFilledAnimation animationInterface;
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint").length > 0) alias paint = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.paint;
    

    this(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition)
    {
        super(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition);
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        this.animationInterface = new CircleFilledAnimation(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), BasicColorFactory.getInstance().WHITE);
        this.list = new BasicArrayListD();
        this.basicColorList = new BasicArrayListD();
        this.positionList = new BasicArrayListD();
        GeographicMapCellPositionEventHandler.getInstance().addListener(this);
        this.init_();
    }
    

    void init_()
    {
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
    {
        ColorCompositeInterface colorCompositeInterface = jcast!(ColorCompositeInterface)(geographicMapCellPositionEvent.getSource());
        int index = this.list.indexOf(colorCompositeInterface);
        if (index >= 0) {
            this.list.removeAt(index);
            this.basicColorList.removeAt(index);
            this.positionList.removeAt(index);
        }
    }
    

    void onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
    {
        ColorCompositeInterface colorCompositeInterface = jcast!(ColorCompositeInterface)(geographicMapCellPositionEvent.getSource());
        int layerIndex = -1;
        int size = this.list.size();
        ColorCompositeInterface nextColorCompositeInterface;
        for (int index = 0; index < size; index++) {
            nextColorCompositeInterface = jcast!(ColorCompositeInterface)(this.list.get(index));
            if (nextColorCompositeInterface is colorCompositeInterface) {
                layerIndex = index;
                break;
            }
        }
        GeographicMapCellPosition geographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance(geographicMapCellPositionEvent.getGeographicMapCellPosition());
        GPoint point = geographicMapCellPosition.getPoint();
        if (layerIndex == -1) {
            this.list.add(colorCompositeInterface);
            BasicColor basicColor = colorCompositeInterface.getBasicColorP();
            this.basicColorList.add(basicColor);
            this.positionList.add(point);
            layerIndex = this.basicColorList.size() - 1;
        } else {
            this.positionList.set(layerIndex, point);
        }
    }
    

    void paintDots(Graphics graphics)
    {
        BasicArrayList localPositionList = this.positionList;
        BasicArrayList localBasicColorList = this.basicColorList;
        int length = localPositionList.size();
        GPoint point;
        BasicColor basicColor;
        for (int index = length; --index >= 0; ) {
            point = jcast!(GPoint)(localPositionList.get(index));
            basicColor = jcast!(BasicColor)(localBasicColorList.get(index));
            graphics.setColor(basicColor.intValue());
            this.animationInterface.setBasicColorP(basicColor);
            this.animationInterface.paintXY(graphics, point.getX() + this.x, point.getY() + this.y);
        }
    }
    

    override void paint(Graphics graphics)
    {
        this.allBinaryTiledLayer.paint(graphics);
        this.paintDots(graphics);
    }
}

