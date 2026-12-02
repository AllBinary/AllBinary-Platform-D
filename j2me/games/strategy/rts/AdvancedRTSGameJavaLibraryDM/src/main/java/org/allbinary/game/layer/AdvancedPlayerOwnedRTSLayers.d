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
module org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_PlayerOwnedRTSLayers;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_AllBinaryGameLayer;

class AdvancedPlayerOwnedRTSLayers : org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PlayerOwnedRTSLayers = org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    private BasicArrayList unitsList;
    private BasicArrayList waypointsList;
    private BasicArrayList buildingList;
    private BasicArrayList baseList;
    private BasicArrayList garrisonList;
    private BasicArrayList houseList;
    private BasicArrayList labList;
    private BasicArrayList factoryList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AdvancedPlayerOwnedRTSLayers()
{
    this.unitsList = new BasicArrayListD();
    this.waypointsList = new BasicArrayListD();
    this.buildingList = new BasicArrayListD();
    this.baseList = new BasicArrayListD();
    this.garrisonList = new BasicArrayListD();
    this.houseList = new BasicArrayListD();
    this.labList = new BasicArrayListD();
    this.factoryList = new BasicArrayListD();
}

this()
{
    this.jfields_AdvancedPlayerOwnedRTSLayers();
}
    static if (__traits(hasMember, org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers, "toString") && __traits(getOverloads, org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers, "toString").length > 0) alias toString = org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers.toString;
    

    void addUnit(RTSLayer rtsLayer)
    {
        this.unitsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addWaypoint(RTSLayer rtsLayer)
    {
        this.waypointsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addBase(RTSLayer rtsLayer)
    {
        this.baseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addGarrison(RTSLayer rtsLayer)
    {
        this.garrisonList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addHouse(RTSLayer rtsLayer)
    {
        this.houseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addLab(RTSLayer rtsLayer)
    {
        this.labList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addFactory(RTSLayer rtsLayer)
    {
        this.factoryList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void removeUnit(AllBinaryGameLayer gameLayer)
    {
        this.unitsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    void removeWaypoint(AllBinaryGameLayer gameLayer)
    {
        this.waypointsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    BasicArrayList getUnitsList()
    {
        return this.unitsList;
    }
    

    BasicArrayList getWaypointsList()
    {
        return this.waypointsList;
    }
    

    BasicArrayList getBaseList()
    {
        return this.baseList;
    }
    

    BasicArrayList getGarrisonList()
    {
        return this.garrisonList;
    }
    

    BasicArrayList getHouseList()
    {
        return this.houseList;
    }
    

    BasicArrayList getLabList()
    {
        return this.labList;
    }
    

    BasicArrayList getFactoryList()
    {
        return this.factoryList;
    }
    

    int getTotalBuildings()
    {
        return this.baseList.size() + this.garrisonList.size() + this.houseList.size() + this.labList.size() + this.factoryList.size();
    }
    

    void removeBuilding(AllBinaryGameLayer layerInterface)
    {
        this.buildingList.add(layerInterface);
        if (this.getBaseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getFactoryList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getGarrisonList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getLabList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getHouseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        }
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(" Bases: ");
        stringBuffer.appendint(this.getBaseList().size());
        stringBuffer.append(" Factory: ");
        stringBuffer.appendint(this.getFactoryList().size());
        stringBuffer.append(" Garrison: ");
        stringBuffer.appendint(this.getGarrisonList().size());
        stringBuffer.append(" Labs: ");
        stringBuffer.appendint(this.getLabList().size());
        stringBuffer.append(" Houses: ");
        stringBuffer.appendint(this.getHouseList().size());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.appendint(this.getWaypointsList().size());
        stringBuffer.append(" Units: ");
        stringBuffer.appendint(this.getUnitsList().size());
        return jstr(stringBuffer);
    }
    

    BasicArrayList getBuildingList()
    {
        return this.buildingList;
    }
}

