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
module org_allbinary_game_collision_CollisionHelper;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_layer_AllBinaryLayer;

class CollisionHelper : JObjectBase
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    AllBinaryLayer sourceLayerInterface;
    

    this(AllBinaryLayer sourceLayerInterface)
    {
        this.sourceLayerInterface = sourceLayerInterface;
    }
    

    bool isCollidable(CollidableCompositeLayer layerInterface)
    {
        return true;
    }
    

    AllBinaryLayer getOwnerLayerInterface()
    {
        return this.sourceLayerInterface;
    }
    

    void setOwnerLayerInterface(AllBinaryLayer sourceLayerInterface)
    {
        this.sourceLayerInterface = sourceLayerInterface;
    }
}

