/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_behavior_topview_GeographicMapTopViewGameLayerBehavior2;

import jall;
static import org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_physics_acceleration_GravityUtil;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior;
static import org_allbinary_game_behavior_topview_TopViewCharacterInterface;

class GeographicMapTopViewGameLayerBehavior2 : org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior
{
    alias MultiGeographicMapBehavior = org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior.MultiGeographicMapBehavior;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GravityUtil = org_allbinary_game_physics_acceleration_GravityUtil.GravityUtil;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias GeographicMapTopViewLayerBehavior = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior;
    alias TopViewCharacterInterface = org_allbinary_game_behavior_topview_TopViewCharacterInterface.TopViewCharacterInterface;
    private GravityUtil gravityUtil;
    private MultiGeographicMapBehavior geographicMapBehavior;
    private bool autoStepBlocks;
    private int offsetY;
    private GeographicMapCellPosition previousGeographicMapCellPosition;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapTopViewGameLayerBehavior2()
{
    this.gravityUtil = GravityUtil.getInstance();
    this.geographicMapBehavior = new MultiGeographicMapBehavior();
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
}
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "gravity") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "gravity").length > 0) alias gravity = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.gravity;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation").length > 0) alias getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap").length > 0) alias getGeographicMapCellPositionIfNotSolidBlockOrOffMap = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMap;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "moveAndLand") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "moveAndLand").length > 0) alias moveAndLand = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.moveAndLand;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "move") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "move").length > 0) alias move = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.move;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "left") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "left").length > 0) alias left = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.left;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "right") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "right").length > 0) alias right = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.right;
    

    this(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
    {
        super(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewGameLayerBehavior2();
        this.autoStepBlocks = autoStepBlocks;
        this.offsetY = offsetY;
    }
    

    override void gravity(VelocityProperties velocityProperties, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    private GeographicMapCellPosition getPositionTopLeft(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x;
        int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    private GeographicMapCellPosition getPositionTopRight(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x + layer.getWidth();
        int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    private GeographicMapCellPosition getPositionBottomLeft(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x;
        int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    private GeographicMapCellPosition getPositionBottomRight(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x + layer.getWidth();
        int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    private GeographicMapCellPosition getLeftPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        int xCellPosition = layer.getXP();
        int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    private GeographicMapCellPosition getRightPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        int xCellPosition = layer.getXP() + layer.getWidth();
        int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    override GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        GeographicMapCellPosition geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        GeographicMapCellPosition topLeftGeographicMapCellPosition = this.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition topRightGeographicMapCellPosition = this.getPositionTopRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition bottomRightGeographicMapCellPosition = this.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
        } else {
        }
        return geographicMapCellPosition;
    }
    

    override GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            AllBinaryTiledLayer tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                if (hasSolidBlock || hasOffMap) {
                    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    override void moveAndLand(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    override bool move(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    override void left(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    override void right(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
                topViewCharacterInterface.rightp();
            }
        }
    }
}

