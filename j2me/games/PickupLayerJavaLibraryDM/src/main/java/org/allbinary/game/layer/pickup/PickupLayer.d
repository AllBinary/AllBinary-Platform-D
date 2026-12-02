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
module org_allbinary_game_layer_pickup_PickupLayer;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory;
static import org_allbinary_game_combat_destroy_DestroyedLayerProcessor;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_game_layer_pickup_PickupableInterface;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;

class PickupLayer : org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface, org_allbinary_game_layer_pickup_PickupableInterface.PickupableInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CollidableAlwaysPickupNeverCollideBehaviorFactory = org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory.CollidableAlwaysPickupNeverCollideBehaviorFactory;
    alias DestroyedLayerProcessor = org_allbinary_game_combat_destroy_DestroyedLayerProcessor.DestroyedLayerProcessor;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias MultiPlayerGameLayer = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias PickupableInterface = org_allbinary_game_layer_pickup_PickupableInterface.PickupableInterface;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    private PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface;
    private bool destroyed;
    private Animation animationInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PickupLayer()
{
    this.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
}
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint").length > 0) alias paint = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed").length > 0) alias paintThreed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintThreed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage").length > 0) alias damage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set").length > 0) alias set = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.set;
    

    this(string name, RemoteInfo remoteInfo, int total, PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface, Animation animationInterface, Rectangle rectangle, ViewPositionBase viewPosition)
    {
        super(remoteInfo, BasicGroupFactory.getInstance().NONE_ARRAY, name, rectangle, viewPosition);
        this.jfields_PickupLayer();
        this.setCollidableInferface(CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance().createBehavior());
        this.setLayerWidth(10);
        this.setLayerHeight(10);
        this.init_(pickedUpLayerInterfaceFactoryInterface, animationInterface);
    }
    

    void init_(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface, Animation animationInterface)
    {
        this.pickedUpLayerInterfaceFactoryInterface = pickedUpLayerInterfaceFactoryInterface;
        this.animationInterface = animationInterface;
        this.setDestroyed(false);
    }
    

    void initXYZ(int x, int y, int z)
    {
        this.setPosition(x, y, z);
    }
    

    override void paint(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.animationInterface.paintXY(graphics, viewX, viewY);
    }
    

    override void paintThreed(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.animationInterface.paintThreedXYZ(graphics, viewX, viewY, 3);
    }
    

    PickedUpLayerInterfaceFactoryInterface getPickedUpLayerInterfaceFactoryInterface()
    {
        return this.pickedUpLayerInterfaceFactoryInterface;
    }
    

    void setPickedUp()
    {
        this.setDestroyed(true);
    }
    

    override bool isDestroyed()
    {
        return this.destroyed;
    }
    

    void setDestroyed(bool destroyed)
    {
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            DestroyedLayerProcessor.getInstance().add(this);
        }
    }
    

    override void damage(int damage, int damageType)
    {
    }
    

    override int getDamage(int damageType)
    {
        return 0;
    }
    

    override void set(GL gl)
    {
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface = jcast!(OpenGLSurfaceChangedInterface)(this.animationInterface);
        openGLSurfaceChangedInterface.set(gl);
    }
}

