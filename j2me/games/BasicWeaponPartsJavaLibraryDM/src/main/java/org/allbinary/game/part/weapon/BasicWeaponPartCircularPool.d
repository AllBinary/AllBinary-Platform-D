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
module org_allbinary_game_part_weapon_BasicWeaponPartCircularPool;

import jall;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_part_weapon_BasicWeaponPart;
static import org_allbinary_game_part_weapon_BasicWeaponPartFactoryInterface;

class BasicWeaponPartCircularPool : JObjectBase
{
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    alias BasicWeaponPartFactoryInterface = org_allbinary_game_part_weapon_BasicWeaponPartFactoryInterface.BasicWeaponPartFactoryInterface;
    private BasicWeaponPart basicWeaponPart;
    private static __gshared BasicWeaponPartCircularPool jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL;
    static ref BasicWeaponPartCircularPool NULL_BASIC_WEAPON_PART_CIRCULAR_POOL() { jclinit(); return jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = new BasicWeaponPartCircularPool();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicWeaponPartCircularPool()
{
    this.basicWeaponPart = BasicWeaponPart.NULL_BASIC_WEAPON_PART;
}

this()
{
    this.jfields_BasicWeaponPartCircularPool();
}
    

    void init_(BasicWeaponPartFactoryInterface basicWeaponPartFactoryInterface)
    {
        this.basicWeaponPart = basicWeaponPartFactoryInterface.getInstance();
    }
    

    BasicWeaponPart getInstance(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        this.basicWeaponPart.init_(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        return this.basicWeaponPart;
    }
}

