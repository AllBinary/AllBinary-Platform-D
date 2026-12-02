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
module org_allbinary_game_part_weapon_ArcedMultiBeamWeaponPart;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_layer_weapon_WeaponLayer;
static import org_allbinary_game_layer_weapon_WeaponLayerCircularPool;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_game_part_weapon_BasicWeaponPart;

class ArcedMultiBeamWeaponPart : org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    alias WeaponLayerCircularPool = org_allbinary_game_layer_weapon_WeaponLayerCircularPool.WeaponLayerCircularPool;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    private WeaponLayerCircularPool weaponLayerCircularStaticPool;
    private int total;
    private int TOTAL_ANGLE;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ArcedMultiBeamWeaponPart()
{
    this.TOTAL_ANGLE = cast(int) (AngleFactory.getInstance().TOTAL_ANGLE);
}
    static if (__traits(hasMember, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore") && __traits(getOverloads, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore").length > 0) alias processScore = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart.processScore;
    

    this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, int total, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        super(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.jfields_ArcedMultiBeamWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
    }
    

    override void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
    {
        short increment = cast(short) (((this.total - 1) / this.TOTAL_ANGLE));
        short minAngle = cast(short) ((cast(int) (angle) - ((cast(int) (increment) * this.total) >> 1)));
        int next = 0;
        WeaponLayer weaponLayer;
        for (int index = 0; index < this.total; index++) {
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(this.getOwnerLayerInterface(), this.relativeRelationship.getX(), this.relativeRelationship.getY(), 0, (minAngle + increment), cast(int) (otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append(weaponLayer);
            next += cast(int) (increment);
        }
    }
}

