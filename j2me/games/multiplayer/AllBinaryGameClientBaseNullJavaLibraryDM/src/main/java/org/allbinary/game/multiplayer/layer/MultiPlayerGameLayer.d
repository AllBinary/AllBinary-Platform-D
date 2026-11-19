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
module org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;

import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayerInterface;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_multiplayer_layer_MultiplayerBehavior;

class MultiPlayerGameLayer : org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayerInterface.MultiPlayerGameLayerInterface
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias MultiPlayerGameLayerInterface = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayerInterface.MultiPlayerGameLayerInterface;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias MultiplayerBehavior = org_allbinary_game_multiplayer_layer_MultiplayerBehavior.MultiplayerBehavior;
    

    this(RemoteInfo remoteInfo, Group[] groupInterface, string name, Rectangle layerInfo, ViewPositionBase viewPosition)
    {
        super(groupInterface, name, layerInfo, viewPosition);
    }
    

    MultiplayerBehavior getMultiplayerBehavior()
    {
        return MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR;
    }
    

    void setPingInfo(bool show)
    {
    }
    

    void setFiring(short firing)
    {
    }
    

    short getFiring()
    {
        return 0;
    }
}

