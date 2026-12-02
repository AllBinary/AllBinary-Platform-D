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
module org_allbinary_game_layer_unit_CollidableUnitBehavior;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_layer_SteeringVisitor;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_CollidableRTSBehavior;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_TiledLayerUtil;
static import org_allbinary_game_layer_geographic_map_LayerPartialCellPositionsUtil;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_unit_UnitLayer;

class CollidableUnitBehavior : org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias SteeringVisitor = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableRTSBehavior = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias TiledLayerUtil = org_allbinary_game_layer_TiledLayerUtil.TiledLayerUtil;
    alias LayerPartialCellPositionsUtil = org_allbinary_game_layer_geographic_map_LayerPartialCellPositionsUtil.LayerPartialCellPositionsUtil;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    private LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
    private CollidableUnitBehavior.SimpleSteeringVisitor simpleSteeringVisitor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableUnitBehavior()
{
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
    this.simpleSteeringVisitor = new CollidableUnitBehavior.SimpleSteeringVisitor();
}
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collideNone") && __traits(getOverloads, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collideNone").length > 0) alias collideNone = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior.collideNone;
    

    this(bool collidable)
    {
        super(collidable);
        this.jfields_CollidableUnitBehavior();
    }
    

    override void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        this.chase(ownerLayer, collidableInterfaceCompositeInterface);
        AdvancedRTSGameLayer rtsLayer = jcast!(AdvancedRTSGameLayer)(collidableInterfaceCompositeInterface);
        if (rtsLayer.getType() == UnitLayer.getStaticType()) {
            this.collideUnit(ownerLayer, jcast!(UnitLayer)(rtsLayer));
        }
    }
    

    private bool steer(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        UnitLayer ownerUnitLayer = jcast!(UnitLayer)(ownerLayer);
        UnitLayer unitLayer = jcast!(UnitLayer)(collidableInterfaceCompositeInterface);
        AngleInfo angleInfo2 = unitLayer.getRotationAnimationInterface().getAngleInfoP();
        AngleInfo angleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP();
        int angle = angleInfo.getAngle() - angleInfo2.getAngle();
        if (angle < 90 || angle > 270) {
            return true;
        } else if (angle >= 90 || angle <= 270) {
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory.getInstance().getInstanceForKey(ownerUnitLayer, Canvas.RIGHT));
            return false;
        }
        throw jthrowable(new JException("Error"));
    }
    

    private void chase(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        AdvancedRTSGameLayer rtsLayer = jcast!(AdvancedRTSGameLayer)(collidableInterfaceCompositeInterface);
        if (rtsLayer.getType() == UnitLayer.getStaticType()) {
            if (!this.simpleSteeringVisitor.getList().contains(collidableInterfaceCompositeInterface)) {
                this.simpleSteeringVisitor.getList().add(collidableInterfaceCompositeInterface);
            }
            UnitLayer ownerUnitLayer = jcast!(UnitLayer)(ownerLayer);
            BasicArrayList list = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList();
            if (!list.contains(this.simpleSteeringVisitor)) {
                list.add(this.simpleSteeringVisitor);
            }
        }
    }
    

    void collideUnit(CollidableCompositeLayer ownerLayer, UnitLayer unitLayer)
    {
        UnitLayer ownerUnitLayer = jcast!(UnitLayer)(ownerLayer);
        BasicArrayList partialPositionList = UnitLayer.getPartialpositionlist();
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(ownerUnitLayer.allBinaryGameLayerManagerP);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        BasicGeographicMap basicGeographicMap = geographicMapInterface;
        DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
        AllBinaryTiledLayer tiledLayer = basicGeographicMap.getAllBinaryTiledLayer();
        if (ownerLayer.getXP() < unitLayer.getXP() && ownerLayer.getX2() > unitLayer.getXP()) {
            int diff = ownerLayer.getWidth() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP() - diff;
                int y = ownerLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP() + diff;
                int y = unitLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        if (ownerLayer.getYP() < unitLayer.getYP() && ownerLayer.getY2() > unitLayer.getYP()) {
            int diff = ownerLayer.getHeight() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = ownerLayer.getXP();
                int y = unitLayer.getYP() - diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP();
                int y = unitLayer.getYP() + diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
    }

    class SimpleSteeringVisitor : org_allbinary_game_layer_SteeringVisitor.SteeringVisitor
    {
        static if (__traits(hasMember, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit") && __traits(getOverloads, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit").length > 0) alias visit = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor.visit;
        

        override JObject visit(JObject anyType)
        {
            LogUtil logUtil = LogUtil.getInstance();
            try {
                CollidableCompositeLayer ownerLayer = jcast!(CollidableCompositeLayer)(anyType);
                if (this.getList().size() > 0) {
                    CollidableCompositeLayer allbinaryLayer = jcast!(CollidableCompositeLayer)(this.getList().get(0));
                    bool clear = this.outer.steer(ownerLayer, allbinaryLayer);
                    if (clear) {
                        this.getList().clear();
                        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
                    }
                    return jboxAny(BooleanFactory.getInstance().TRUE);
                }
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            }
            return null;
        }
    }
}

