/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_NullVehicleLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_game_identification_Group;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_VehicleLayerInterface;
static import org_allbinary_game_layer_VehicleProperties;

class NullVehicleLayer : JObjectBase, org_allbinary_game_layer_VehicleLayerInterface.VehicleLayerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPositionTracking = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking.GeographicMapCellPositionTracking;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias VehicleLayerInterface = org_allbinary_game_layer_VehicleLayerInterface.VehicleLayerInterface;
    alias VehicleProperties = org_allbinary_game_layer_VehicleProperties.VehicleProperties;
    private static __gshared NullVehicleLayer jcell_NULL_VEHICLE_LAYER;
    static ref NullVehicleLayer NULL_VEHICLE_LAYER() { jclinit(); return jcell_NULL_VEHICLE_LAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_VEHICLE_LAYER = new NullVehicleLayer();
}
    

    string getName()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Group[] getGroupInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setPosition(int x, int y, int z)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getHeight()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getWidth()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getHalfHeight()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getHalfWidth()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getXP()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getYP()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getZP()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getX2()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getY2()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getZ2()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isVisible()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void moveDXYZ(int dx, int dy, int dz)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setVisible(bool visible)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool implmentsTickableInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool implmentsCollidableInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool implmentsGameInputInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool implmentsArtificialIntelligenceCompositeInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getType()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    VehicleProperties getVehicleProperties()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getGameKeyEventList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicDecimal getSpeedBasicDecimal()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isReadyForExplosion()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RotationAnimation getRotationAnimationInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setRotationAnimationInterface(RotationAnimation animationInterface)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isDestroyed()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isFinish()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getFinalPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void handleFinish()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPositionTracking getGeographicMapCellPositionTracking()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellHistory[] getGeographicMapCellHistoryArray()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setGeographicMapCellHistoryArray(GeographicMapCellHistory[] geographicMapCellHistory)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void paint(Graphics graphics)
    {
    }
    

    void paintThreed(Graphics graphics)
    {
    }
}

