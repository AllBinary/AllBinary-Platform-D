/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_waypoint_CollidableWaypointBehavior;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_CollidableRTSBehavior;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;

class CollidableWaypointBehavior : org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableRTSBehavior = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collide") && __traits(getOverloads, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collide").length > 0) alias collide = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior.isCollisionInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior.collideInterface;
    

    this(bool collidable)
    {
        super(collidable);
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
    }
    

    override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterface)
    {
        return false;
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterface)
    {
    }
}

