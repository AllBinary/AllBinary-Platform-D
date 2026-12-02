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
module org_allbinary_game_layer_building_SimulatedBuildingPropertiesFactory;

import jall;
static import org_allbinary_game_combat_damage_DamageFloaters;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_layer_building_BuildingPropertiesFactory;
static import org_allbinary_game_layer_building_BuildingLayer;

class SimulatedBuildingPropertiesFactory : org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory
{
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BuildingPropertiesFactory = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    private static __gshared SimulatedBuildingPropertiesFactory jcell_instanceC;
    private static ref SimulatedBuildingPropertiesFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new SimulatedBuildingPropertiesFactory();
}
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getEfficiencyPerLevel") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getEfficiencyPerLevel").length > 0) alias getEfficiencyPerLevel = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getEfficiencyPerLevel;
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getDamageFloaters") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getDamageFloaters").length > 0) alias getDamageFloaters = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getDamageFloaters;
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getHealthBar") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getHealthBar").length > 0) alias getHealthBar = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getHealthBar;
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getHashtable") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getHashtable").length > 0) alias getHashtable = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getHashtable;
    static if (__traits(hasMember, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getTrackingEvent") && __traits(getOverloads, org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory, "getTrackingEvent").length > 0) alias getTrackingEvent = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory.getTrackingEvent;
    

    static SimulatedBuildingPropertiesFactory getInstance()
    {
        return SimulatedBuildingPropertiesFactory.instanceC;
    }
    

    override int getEfficiencyPerLevel(BuildingLayer buildingLayer)
    {
        return 0;
    }
    

    override DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
    {
        DamageFloaters damageFloaters = DamageFloaters.getInstance();
        this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
    }
    

    override Paintable getHealthBar(BuildingLayer buildingLayer)
    {
        return NullPaintable.getInstance();
    }
    

    override ABHashtable getHashtable()
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    override TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
    {
        return new TrackingEvent(TrackingEventHandler.getInstance());
    }
}

