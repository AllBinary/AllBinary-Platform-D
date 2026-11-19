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
module org_allbinary_game_collision_CollidableInterface;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_NamedInterface;
static import org_allbinary_game_collision_CollisionType;

interface CollidableInterface : JObject, org_allbinary_layer_NamedInterface.NamedInterface
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias NamedInterface = org_allbinary_layer_NamedInterface.NamedInterface;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    bool isCollidable(CollidableCompositeLayer ownerLayer);
    bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface);
    void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface);
    CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface);
}

