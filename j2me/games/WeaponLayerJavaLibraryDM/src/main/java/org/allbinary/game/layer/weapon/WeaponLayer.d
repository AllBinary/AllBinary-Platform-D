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
module org_allbinary_game_layer_weapon_WeaponLayer;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_combat_destroy_DestroyedLayerProcessor;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_configuration_GameConfigurationUtil;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_score_NoScoreable;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_physics_movement_Movement;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_weapon_CollidableWeaponBehavior;

class WeaponLayer : org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, org_allbinary_game_tick_TickableInterface.TickableInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias DestroyedLayerProcessor = org_allbinary_game_combat_destroy_DestroyedLayerProcessor.DestroyedLayerProcessor;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias GameConfigurationUtil = org_allbinary_game_configuration_GameConfigurationUtil.GameConfigurationUtil;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias MultiPlayerGameLayer = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias NoScoreable = org_allbinary_game_score_NoScoreable.NoScoreable;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias CollidableWeaponBehavior = org_allbinary_game_layer_weapon_CollidableWeaponBehavior.CollidableWeaponBehavior;
    private Animation animationInterface;
    Animation initAnimationInterface;
    private Animation destroyedAnimationInterface;
    private AllBinaryLayer sourceLayerInterface;
    int totalDamage;
    private int initDamage;
    private bool destroyed = true;
    ScoreableInterface scoreableInterface;
    private Movement movement;
    private WeaponProperties weaponProperties;
    private int multiPlayerType;
    private CollidableWeaponBehavior collidableWeaponBehavior;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WeaponLayer()
{
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
    this.sourceLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.scoreableInterface = NoScoreable.getInstance();
    this.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES;
    this.collidableWeaponBehavior = CollidableWeaponBehavior.getNullInstance();
}
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setCollidableInferface") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setCollidableInferface").length > 0) alias setCollidableInferface = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.setCollidableInferface;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processTick") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processTick").length > 0) alias processTick = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.processTick;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage").length > 0) alias damage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint").length > 0) alias paint = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed").length > 0) alias paintThreed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintThreed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getType") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getType").length > 0) alias getType = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getType;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getMultiPlayerType") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getMultiPlayerType").length > 0) alias getMultiPlayerType = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getMultiPlayerType;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsTickableInterface") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsTickableInterface").length > 0) alias implmentsTickableInterface = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.implmentsTickableInterface;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set").length > 0) alias set = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.set;
    

    this(string name, RemoteInfo remoteInfo, int multiPlayerType, Movement movement, Animation animationInterface, Animation destroyedAnimationInterface, Rectangle rectangle, ViewPositionBase viewPosition)
    {
        super(remoteInfo, BasicGroupFactory.getInstance().NONE_ARRAY, name, rectangle, viewPosition);
        this.jfields_WeaponLayer();
        this.initAnimationInterface = animationInterface;
        this.setAnimationInterface(animationInterface);
        this.destroyedAnimationInterface = destroyedAnimationInterface;
        this.movement = movement;
        this.multiPlayerType = multiPlayerType;
    }
    

    override void setCollidableInferface(CollidableBaseBehavior collidableInferface)
    {
        super.setCollidableInferface(collidableInferface);
        this.collidableWeaponBehavior = jcast!(CollidableWeaponBehavior)(this.getCollidableInferface());
    }
    

    void initXYZ(int x, int y, int z)
    {
        this.x = x;
        this.y = y;
        this.z = z;
    }
    

    void init_(AllBinaryLayer sourceLayerInterface, int angle, int otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreable)
    {
        this.setWeaponPropertiesP(weaponProperties);
        this.setReadyForExplosion(false);
        this.setAnimationInterface(this.getInitAnimationInterfaceP());
        this.setOwnerLayerInterface(sourceLayerInterface);
        this.collidableWeaponBehavior.init_(sourceLayerInterface);
        this.setGroupInterfaces();
        if (scoreable !is null) {
            this.scoreableInterface = scoreable;
        }
        this.totalDamage = 0;
        this.initDamage = weaponProperties.getDamage();
        this.setDestroyed(false);
        this.movement.init_(weaponProperties.getSpeed(), angle, otherAngle);
    }
    

    void setGroupInterfaces()
    {
        BasicGroupFactory basicGroupFactory = BasicGroupFactory.getInstance();
        if (this.sourceLayerInterface.getGroupInterface()[0] is basicGroupFactory.ENEMY) {
            this.setGroupInterface(basicGroupFactory.ENEMY_ARRAY);
        } else {
            this.setGroupInterface(this.sourceLayerInterface.getGroupInterface());
        }
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.isExhausted() && !this.isDestroyed()) {
            if (this.isReadyForExplosion()) {
                IndexedAnimation indexedAnimationInterface = jcast!(IndexedAnimation)(this.getAnimationInterface());
                int currentFrame = indexedAnimationInterface.getFrame();
                if (currentFrame < indexedAnimationInterface.getAnimationSize() - 1) {
                    indexedAnimationInterface.nextFrame();
                } else {
                    this.setDestroyed(true);
                }
            } else {
                CollidableWeaponBehavior collidableWeaponBehavior = jcast!(CollidableWeaponBehavior)(this.getCollidableInferface());
                if (collidableWeaponBehavior.isCollided()) {
                    this.setAnimationInterface(this.destroyedAnimationInterface);
                    this.getMovement().stop();
                    this.setReadyForExplosion(true);
                } else {
                    this.setDestroyed(true);
                }
            }
        }
        this.movement.process(this);
        this.totalDamage += cast(int) (this.weaponProperties.getDissipation());
    }
    

    override bool isDestroyed()
    {
        return this.destroyed;
    }
    

    override void damage(int damage, int damageType)
    {
        this.totalDamage += damage * damage;
    }
    

    void givePoints(int total)
    {
        this.scoreableInterface.addPoints(GameConfigurationUtil.getInstance().getCompetitionValue() * total);
    }
    

    bool isExhausted()
    {
        if (this.totalDamage > this.getInitDamage() || this.totalDamage < 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override int getDamage(int damageType)
    {
        if (!this.isExhausted()) {
            int total = this.getInitDamage() - this.totalDamage;
            this.givePoints(total);
            return total;
        }
        return 0;
    }
    

    void setDestroyed(bool destroyed)
    {
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            this.scoreableInterface = NoScoreable.getInstance();
            DestroyedLayerProcessor.getInstance().add(this);
        }
    }
    

    int getInitDamage()
    {
        return this.initDamage;
    }
    

    void setAnimationInterface(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    Animation getInitAnimationInterfaceP()
    {
        return this.initAnimationInterface;
    }
    

    void setInitAnimationInterfaceP(Animation initAnimationInterface)
    {
        this.initAnimationInterface = initAnimationInterface;
    }
    

    Animation getDestroyedAnimationInterface()
    {
        return this.destroyedAnimationInterface;
    }
    

    AllBinaryLayer getOwnerLayerInterface()
    {
        return this.sourceLayerInterface;
    }
    

    void setOwnerLayerInterface(AllBinaryLayer sourceLayerInterface)
    {
        this.sourceLayerInterface = sourceLayerInterface;
    }
    

    override void paint(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getViewPosition();
        this.animationInterface.paintXY(graphics, viewPosition.getX() - this.getHalfWidth(), viewPosition.getY() - this.getHalfHeight());
    }
    

    override void paintThreed(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getViewPosition();
        this.animationInterface.paintThreedXYZ(graphics, viewPosition.getX() - this.getHalfWidth(), viewPosition.getY() - this.getHalfHeight(), viewPosition.getZ() - this.getHalfDepth());
    }
    

    Movement getMovement()
    {
        return this.movement;
    }
    

    void setMovement(Movement movement)
    {
        this.movement = movement;
    }
    

    override int getType()
    {
        return WeaponLayer.getStaticType();
    }
    

    static int getStaticType()
    {
        return 0;
    }
    

    override int getMultiPlayerType()
    {
        return this.multiPlayerType;
    }
    

    void setWeaponPropertiesP(WeaponProperties weaponProperties)
    {
        this.weaponProperties = weaponProperties;
    }
    

    WeaponProperties getWeaponPropertiesP()
    {
        return this.weaponProperties;
    }
    

    override bool implmentsTickableInterface()
    {
        return true;
    }
    

    override void set(GL gl)
    {
        this.initAnimationInterface.set(gl);
    }
}

