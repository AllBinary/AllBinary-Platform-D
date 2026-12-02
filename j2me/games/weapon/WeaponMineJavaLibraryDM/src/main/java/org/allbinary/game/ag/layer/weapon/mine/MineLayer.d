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
module org_allbinary_game_ag_layer_weapon_mine_MineLayer;

import jall;
static import org_allbinary_ag_weapon_media_audio_DropWeaponSound;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_layer_weapon_SimpleWeaponLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_physics_movement_NoMovementFactory;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_view_event_ViewPositionEventHandler;
static import org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources;

class MineLayer : org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer
{
    alias DropWeaponSound = org_allbinary_ag_weapon_media_audio_DropWeaponSound.DropWeaponSound;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias SimpleWeaponLayer = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias NoMovementFactory = org_allbinary_physics_movement_NoMovementFactory.NoMovementFactory;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias ViewPositionEventHandler = org_allbinary_view_event_ViewPositionEventHandler.ViewPositionEventHandler;
    alias MineWeaponResources = org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources.MineWeaponResources;
    private ViewPositionEventHandler viewPositionEventHandler;
    enum string NAME = "MineLayer";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MineLayer()
{
    this.viewPositionEventHandler = ViewPositionEventHandler.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "initXYZ") && __traits(getOverloads, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "initXYZ").length > 0) alias initXYZ = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer.initXYZ;
    static if (__traits(hasMember, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "damage") && __traits(getOverloads, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "damage").length > 0) alias damage = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_weapon_SimpleWeaponLayer.SimpleWeaponLayer.setDestroyed;
    

    this(ViewPositionBase viewPosition)
    {
        super(MineLayer.NAME, RemoteInfo.REMOTE_INFO, -1, NoMovementFactory.getInstance().getMovmentInstance(), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().RESOURCE).getInstance(0), SimpleWeaponLayer.createDestroyed(), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 10, 10), viewPosition);
        this.jfields_MineLayer();
    }
    

    override void initXYZ(int x, int y, int z)
    {
        this.setPosition(x + 5, y + 5, z);
        this.viewPositionEventHandler.addListener(jcast!(AllBinaryLayer)(this));
        SecondaryPlayerQueueFactory.getInstance().add(DropWeaponSound.getInstance());
    }
    

    override void damage(int damage, int damageType)
    {
        this.totalDamage = this.getInitDamage() + 1;
    }
    

    override int getDamage(int damageType)
    {
        super.getDamage(damageType);
        return this.getInitDamage();
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler.removeListener(this);
        }
    }
}

