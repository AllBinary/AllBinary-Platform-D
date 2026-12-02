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
module org_allbinary_game_layer_building_BuildingPropertiesFactory;

import jall;
static import org_allbinary_game_combat_damage_DamageFloaters;
static import org_allbinary_game_combat_damage_PtsDamageFloaters;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_game_health_HealthBar;
static import org_allbinary_game_health_HealthBarTwodAnimation;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_layer_building_BuildingLayer;

class BuildingPropertiesFactory : JObjectBase
{
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    alias PtsDamageFloaters = org_allbinary_game_combat_damage_PtsDamageFloaters.PtsDamageFloaters;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias HealthBar = org_allbinary_game_health_HealthBar.HealthBar;
    alias HealthBarTwodAnimation = org_allbinary_game_health_HealthBarTwodAnimation.HealthBarTwodAnimation;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    Paintable damageFloatersPaintableInterface;
    private static __gshared BuildingPropertiesFactory jcell_instance;
    private static ref BuildingPropertiesFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BuildingPropertiesFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BuildingPropertiesFactory()
{
    this.damageFloatersPaintableInterface = NullPaintable.getInstance();
}

this()
{
    this.jfields_BuildingPropertiesFactory();
}
    

    static BuildingPropertiesFactory getInstance()
    {
        return BuildingPropertiesFactory.instance;
    }
    

    int getEfficiencyPerLevel(BuildingLayer buildingLayer)
    {
        return 10000 / buildingLayer.getMaxLevel() + 10000 % buildingLayer.getMaxLevel();
    }
    

    DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
    {
        DamageFloaters damageFloaters = DamageFloaters.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            damageFloaters = new PtsDamageFloaters(buildingLayer);
            this.damageFloatersPaintableInterface = damageFloaters;
        } else {
            damageFloaters = new DamageFloaters();
        }
        return damageFloaters;
    }
    

    Paintable getHealthBar(BuildingLayer buildingLayer)
    {
        Paintable healthBar = NullPaintable.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            healthBar = new HealthBar(buildingLayer, buildingLayer.getHealthInterface(), new HealthBarTwodAnimation(jcast!(AllBinaryLayer)(buildingLayer), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        }
        return healthBar;
    }
    

    ABHashtable getHashtable()
    {
        return StdUtil.getInstance().createHashtable();
    }
    

    TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
    {
        return new TrackingEvent(buildingLayer);
    }
}

