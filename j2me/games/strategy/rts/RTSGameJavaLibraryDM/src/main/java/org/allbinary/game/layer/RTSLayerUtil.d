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
module org_allbinary_game_layer_RTSLayerUtil;

import jall;
static import org_allbinary_game_identification_GroupCommonFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_part_PartInterface;
static import org_allbinary_game_part_weapon_BasicWeaponPart;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_FakeLayerManager;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;

class RTSLayerUtil : JObjectBase
{
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BaseRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias FakeLayerManager = org_allbinary_game_layer_FakeLayerManager.FakeLayerManager;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    LogUtil logUtil;
    private GroupCommonFactory groupCommonFactory;
    private long MAX_RELOAD_TIME;
    private static __gshared RTSLayerUtil jcell_instance;
    private static ref RTSLayerUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RTSLayerUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.MAX_RELOAD_TIME = cast(long) (Integer.MAX_VALUE) / 100000L;
}

this()
{
    this.jfields_RTSLayerUtil();
}
    

    static RTSLayerUtil getInstance()
    {
        return RTSLayerUtil.instance;
    }
    

    private WeaponProperties createWeaponProperties(WeaponProperties weaponProperties, int currentLevel, int lastLevel)
    {
        long reloadTime = weaponProperties.getReloadTime();
        if (lastLevel > currentLevel) {
            reloadTime = reloadTime + 50L;
        } else if (lastLevel < currentLevel) {
            reloadTime = reloadTime - 50L;
        }
        WeaponProperties newWeaponProperties = new WeaponProperties(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), weaponProperties.getDamage() / lastLevel * currentLevel, weaponProperties.getDissipation());
        return newWeaponProperties;
    }
    

    void downgrade(RTSLayer rtsLayer)
    {
        rtsLayer.setLevel(rtsLayer.getLevel() - 1);
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        BasicWeaponPart partInterface;
        for (int index = size; --index >= 0; ) {
            partInterface = jcast!(BasicWeaponPart)(partInterfaceArray[index]);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() + 1));
        }
        rtsLayer.select();
    }
    

    void upgrade(RTSLayer rtsLayer)
    {
        rtsLayer.setLevel(rtsLayer.getLevel() + 1);
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        BasicWeaponPart partInterface;
        for (int index = size; --index >= 0; ) {
            partInterface = jcast!(BasicWeaponPart)(partInterfaceArray[index]);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() - 1));
        }
        rtsLayer.select();
    }
    

    long getCostExponential(long cost)
    {
        return ((cost * cost * cost) / (cost * 1000L));
    }
    

    private int getWeaponPropertiesCost(WeaponProperties weaponProperties)
    {
        long cost = (cast(long) (weaponProperties.getDamage() + weaponProperties.getRange()) + ((this.MAX_RELOAD_TIME / weaponProperties.getReloadTime()) >> 1));
        cost = this.getCostExponential(cost);
        return cast(int) (cost);
    }
    

    int getCost(RTSLayer rtsLayer)
    {
        int total = 0;
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = jcast!(BasicWeaponPart)(partInterfaceArray[index]);
            weaponProperties = partInterface.getWeaponProperties();
            total += this.getWeaponPropertiesCost(weaponProperties);
        }
        return total;
    }
    

    int getDowngradeCost(RTSLayer rtsLayer)
    {
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        int downgradeCost = 0;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        int downgradeWeaponCost;
        int currentWeaponCost;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = jcast!(BasicWeaponPart)(partInterfaceArray[index]);
            weaponProperties = partInterface.getWeaponProperties();
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() - 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            downgradeCost += (currentWeaponCost - downgradeWeaponCost);
        }
        downgradeCost = downgradeCost * 9 / 10;
        this.logUtil.putF(jstr(new StringMaker().append("Total Cost: ").appendint(downgradeCost)), this, "getDowngradeCost");
        return downgradeCost;
    }
    

    int getUpgradeCost(RTSLayer rtsLayer)
    {
        int upgradeCost = 0;
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        int upgradedWeaponCost;
        int currentWeaponCost;
        for (int index = size - 1; index >= 0; index--) {
            partInterface = jcast!(BasicWeaponPart)(partInterfaceArray[index]);
            weaponProperties = partInterface.getWeaponProperties();
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() + 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            upgradeCost += (upgradedWeaponCost - currentWeaponCost);
        }
        this.logUtil.putF(jstr(new StringMaker().append("Total Cost: ").appendint(upgradeCost)), this, "getUpgradeCost");
        return upgradeCost;
    }
    

    final void destroyAndClear(BasicArrayList list)
    {
        RTSLayer rtsLayer;
        for (int index = list.size() - 1; index >= 0; index--) {
            rtsLayer = jcast!(RTSLayer)(list.get(index));
            rtsLayer.setDestroyed(true);
        }
        list.clear();
    }
    

    final ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
    {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        FakeLayerManager layerManager = new FakeLayerManager(GameInfo.NONE);
        layerManager.setGeographicMapInterface(jtyped(cast(BasicGeographicMap[])[baseRaceTrackGeographicMap]));
        hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
        hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT);
        hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
        return hashtable;
    }
}

