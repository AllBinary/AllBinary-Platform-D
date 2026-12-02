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
module org_allbinary_game_combat_destroy_DestroyableSimpleBehavior;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_combat_destroy_DestroyableBaseBehavior;
static import org_allbinary_game_combat_destroy_DestroyedLayerProcessor;

class DestroyableSimpleBehavior : org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias DestroyableBaseBehavior = org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior;
    alias DestroyedLayerProcessor = org_allbinary_game_combat_destroy_DestroyedLayerProcessor.DestroyedLayerProcessor;
    CollidableCompositeLayer ownerLayer;
    private bool destroyed = false;
    static if (__traits(hasMember, org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior, "isDestroyed") && __traits(getOverloads, org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior, "setDestroyed") && __traits(getOverloads, org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior.setDestroyed;
    

    this(CollidableCompositeLayer ownerLayer)
    {
        this.ownerLayer = ownerLayer;
    }
    

    override bool isDestroyed()
    {
        return this.destroyed;
    }
    

    override void setDestroyed(bool destroyed)
    {
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            DestroyedLayerProcessor.getInstance().add(this.ownerLayer);
        }
    }
}

