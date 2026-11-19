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
module org_allbinary_game_layer_weapon_WeaponLayerCircularPool;

import jall;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerCircularPool;
static import org_allbinary_game_layer_weapon_WeaponLayer;

class WeaponLayerCircularPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    

    this()
    {
    }
    

    WeaponLayer getInstanceWeaponLayer(AllBinaryLayer sourceLayerInterface, int x, int y, int z, int angle, int otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreable)
    {
        WeaponLayer weaponLayer = jcast!(WeaponLayer)(super.getNextInstance());
        weaponLayer.initXYZ(x, y, z);
        weaponLayer.init_(sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable);
        return weaponLayer;
    }
}

