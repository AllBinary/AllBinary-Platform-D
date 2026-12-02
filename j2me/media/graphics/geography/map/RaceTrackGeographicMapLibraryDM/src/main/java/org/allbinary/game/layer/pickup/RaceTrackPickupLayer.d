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
module org_allbinary_game_layer_pickup_RaceTrackPickupLayer;

import jall;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_view_TileLayerPositionIntoViewPosition;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_view_event_ViewPositionEventHandler;
static import org_allbinary_game_layer_pickup_PickupLayer;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;

class RaceTrackPickupLayer : org_allbinary_game_layer_pickup_PickupLayer.PickupLayer
{
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias TileLayerPositionIntoViewPosition = org_allbinary_game_view_TileLayerPositionIntoViewPosition.TileLayerPositionIntoViewPosition;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ViewPositionEventHandler = org_allbinary_view_event_ViewPositionEventHandler.ViewPositionEventHandler;
    alias PickupLayer = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    private ViewPositionEventHandler viewPositionEventHandler;
    enum string NAME = "RaceTrackPickupLayer";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackPickupLayer()
{
    this.viewPositionEventHandler = ViewPositionEventHandler.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer.setDestroyed;
    

    this()
    {
        super(NAME, RemoteInfo.REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), new TileLayerPositionIntoViewPosition());
        this.jfields_RaceTrackPickupLayer();
    }
    

    void setTiledLayer(AllBinaryTiledLayer tiledLayer)
    {
        TileLayerPositionIntoViewPosition viewPosition = jcast!(TileLayerPositionIntoViewPosition)(this.getViewPosition());
        viewPosition.setTiledLayer(tiledLayer);
        this.viewPositionEventHandler.addListener(jcast!(AllBinaryLayer)(this));
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler.removeListener(this);
        }
    }
}

