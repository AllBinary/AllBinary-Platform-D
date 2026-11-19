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
module org_allbinary_game_layer_weapon_DamageWeaponLayer;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_physics_movement_Movement;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_weapon_WeaponLayer;
static import org_allbinary_game_layer_weapon_CollidableDamageWeaponBehavior;

class DamageWeaponLayer : org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    alias CollidableDamageWeaponBehavior = org_allbinary_game_layer_weapon_CollidableDamageWeaponBehavior.CollidableDamageWeaponBehavior;
    

    this(string name, RemoteInfo remoteInfo, Movement movement, Animation animationInterface, Animation destroyedAnimationInterface, Rectangle rectangle, ViewPositionBase viewPosition, string username, int actorSessionId, int id, int multiPlayerType)
    {
        super(name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition);
        this.setCollidableInferface(new CollidableDamageWeaponBehavior(true));
    }
}

