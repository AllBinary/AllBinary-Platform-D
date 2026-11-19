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
module org_allbinary_game_part_weapon_BasicWeaponPart;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_part_PartInterface;
static import org_allbinary_game_score_NoScoreable;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_part_weapon_SalvoInterface;

class BasicWeaponPart : JObjectBase, org_allbinary_game_part_PartInterface.PartInterface, org_allbinary_game_part_weapon_SalvoInterface.SalvoInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    alias NoScoreable = org_allbinary_game_score_NoScoreable.NoScoreable;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias SalvoInterface = org_allbinary_game_part_weapon_SalvoInterface.SalvoInterface;
    private Animation animationInterface;
    private AllBinaryLayer ownerLayerInterface;
    private WeaponProperties weaponProperties;
    private ScoreableInterface scoreableInterface;
    RelativeRelationship relativeRelationship;
    private static __gshared BasicWeaponPart jcell_NULL_BASIC_WEAPON_PART;
    static ref BasicWeaponPart NULL_BASIC_WEAPON_PART() { jclinit(); return jcell_NULL_BASIC_WEAPON_PART; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASIC_WEAPON_PART = BasicWeaponPart.createBasicWeaponPart(NullAnimationFactory.getFactoryInstance().getInstance(0));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicWeaponPart()
{
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
    this.ownerLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES;
    this.scoreableInterface = NoScoreable.getInstance();
    this.relativeRelationship = RelativeRelationship.NULL_RELATIVE_RELATIONSHIP;
}
    

    static BasicWeaponPart createBasicWeaponPart(Animation animationInterface)
    {
        return new BasicWeaponPart(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP);
    }
    

    this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        this.jfields_BasicWeaponPart();
        this.init_(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.setAnimationInterface(animationInterface);
    }
    

    void init_(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
    {
        this.setOwnerLayerInterface(sourceLayerInterface);
        this.setWeaponProperties(weaponProperties);
        this.scoreableInterface = scoreableInterface;
        this.relativeRelationship = relativeRelationship;
    }
    

    void process(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle)
    {
        this.processScore(allbinaryLayerManager, angle, otherAngle, this.getWeaponProperties(), this.scoreableInterface);
    }
    

    void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
    {
        throw jthrowable(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED));
    }
    

    AllBinaryLayer getOwnerLayerInterface()
    {
        return this.ownerLayerInterface;
    }
    

    void setOwnerLayerInterface(AllBinaryLayer ownerLayerInterface)
    {
        this.ownerLayerInterface = ownerLayerInterface;
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    void setAnimationInterface(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    void paint(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getOwnerLayerInterface().getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.animationInterface.paintXY(graphics, viewX, viewY);
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    WeaponProperties getWeaponProperties()
    {
        return this.weaponProperties;
    }
    

    void setWeaponProperties(WeaponProperties weaponProperties)
    {
        this.weaponProperties = weaponProperties;
    }
}

