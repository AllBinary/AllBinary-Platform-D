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
module org_allbinary_game_part_weapon_StraightMultiProjectileWeaponPart;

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
static import org_allbinary_math_NoDecimalTrigTable;
static import org_allbinary_game_part_weapon_BasicWeaponPart;

class StraightMultiProjectileWeaponPart : org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart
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
    alias NoDecimalTrigTable = org_allbinary_math_NoDecimalTrigTable.NoDecimalTrigTable;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    private WeaponLayerCircularPool weaponLayerCircularStaticPool;
    private int total;
    private NoDecimalTrigTable noDecimalTrigTable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StraightMultiProjectileWeaponPart()
{
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore") && __traits(getOverloads, org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart, "processScore").length > 0) alias processScore = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart.processScore;
    

    static StraightMultiProjectileWeaponPart createStraightMultiProjectileWeaponPart(Animation animationInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool)
    {
        return new StraightMultiProjectileWeaponPart(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, weaponLayerCircularStaticPool, 2, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP);
    }
    

    this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, int total, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        super(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.jfields_StraightMultiProjectileWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
    }
    

    override void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
    {
        AllBinaryLayer sourceLayerInterface = this.getOwnerLayerInterface();
        int reducedWidth = (sourceLayerInterface.getWidth() * 8 / 10);
        int halfWidth = (reducedWidth >> 1);
        int x = this.relativeRelationship.getX();
        int y = this.relativeRelationship.getY();
        long sine;
        int beamX;
        long cosine;
        int beamY;
        WeaponLayer weaponLayer;
        int increment = reducedWidth / (this.total - 1);
        int next = -halfWidth;
        for (int index = 0; index < this.total; index++) {
            sine = (cast(long) (next) * this.noDecimalTrigTable.sin(cast(int) (angle)));
            beamX = cast(int) ((sine / cast(long) (this.noDecimalTrigTable.SCALE)));
            cosine = (cast(long) (next) * this.noDecimalTrigTable.cos(cast(int) (angle)));
            beamY = -cast(int) ((cosine / cast(long) (this.noDecimalTrigTable.SCALE)));
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(sourceLayerInterface, x + beamX, y + beamY, 0, cast(int) (angle), cast(int) (otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append(weaponLayer);
            next += increment;
        }
    }
}

