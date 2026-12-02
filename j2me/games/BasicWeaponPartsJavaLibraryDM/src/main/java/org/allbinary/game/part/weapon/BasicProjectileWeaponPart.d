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
module org_allbinary_game_part_weapon_BasicProjectileWeaponPart;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_layer_weapon_WeaponLayer;
static import org_allbinary_game_layer_weapon_WeaponLayerCircularPool;
static import org_allbinary_game_score_NoScoreable;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_part_weapon_BasicWeaponPart;

class BasicProjectileWeaponPart : org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    alias WeaponLayerCircularPool = org_allbinary_game_layer_weapon_WeaponLayerCircularPool.WeaponLayerCircularPool;
    alias NoScoreable = org_allbinary_game_score_NoScoreable.NoScoreable;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    private WeaponLayerCircularPool weaponLayerCircularStaticPool;
    static if (__traits(hasMember, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore") && __traits(getOverloads, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore").length > 0) alias processScore = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart.processScore;
    

    static BasicProjectileWeaponPart createBasicProjectileWeaponPart(Animation animationInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool)
    {
        return new BasicProjectileWeaponPart(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, weaponLayerCircularStaticPool, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP);
    }
    

    this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        super(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
    }
    

    override void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
    {
        WeaponLayer weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(this.getOwnerLayerInterface(), this.relativeRelationship.getX(), this.relativeRelationship.getY(), this.relativeRelationship.getZ(), cast(int) (angle), cast(int) (otherAngle), weaponProperties, scoreableInterface);
        allbinaryLayerManager.append(weaponLayer);
    }
}

