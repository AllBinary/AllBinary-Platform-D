// Generated Code Do Not Modify
module org_allbinary_game_layer_weapon_TempExplosionWeaponLayer;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_physics_movement_Movement;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_weapon_SimpleWeaponLayer;

class TempExplosionWeaponLayer : org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias SimpleWeaponLayer = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer;
    WeaponProperties weaponProperties;
    private TimeDelayHelper timeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TempExplosionWeaponLayer()
{
    this.weaponProperties = new WeaponProperties(-1L, -1L, 0, 1000, cast(short) (0));
    this.timeDelayHelper = new TimeDelayHelper(0);
}
    static if (__traits(hasMember, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "processTick") && __traits(getOverloads, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "processTick").length > 0) alias processTick = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer.processTick;
    

    this(string name, Movement movement, Animation animationInterface, Rectangle rectangle, ViewPositionBase viewPosition, int timeDelay)
    {
        super(name, RemoteInfo.REMOTE_INFO, -1, movement, animationInterface, SimpleWeaponLayer.createDestroyed(), rectangle, viewPosition);
        this.jfields_TempExplosionWeaponLayer();
        this.timeDelayHelper.delay = timeDelay;
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            this.getCollidableInferface().collide(this, this);
            this.totalDamage = this.getInitDamage() + 1;
        }
        super.processTick(allBinaryLayerManager);
    }
}

