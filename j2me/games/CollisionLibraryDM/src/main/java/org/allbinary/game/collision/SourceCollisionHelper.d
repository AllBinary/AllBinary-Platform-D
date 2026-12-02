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
module org_allbinary_game_collision_SourceCollisionHelper;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_collision_CollisionHelper;

class SourceCollisionHelper : org_allbinary_game_collision_CollisionHelper.CollisionHelper
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CollisionHelper = org_allbinary_game_collision_CollisionHelper.CollisionHelper;
    static if (__traits(hasMember, org_allbinary_game_collision_CollisionHelper.CollisionHelper, "isCollidable") && __traits(getOverloads, org_allbinary_game_collision_CollisionHelper.CollisionHelper, "isCollidable").length > 0) alias isCollidable = org_allbinary_game_collision_CollisionHelper.CollisionHelper.isCollidable;
    

    this(AllBinaryLayer layerInterface)
    {
        super(layerInterface);
    }
    

    override bool isCollidable(CollidableCompositeLayer layerInterface)
    {
        if (this.sourceLayerInterface !is layerInterface) {
            return true;
        }
        return false;
    }
}

