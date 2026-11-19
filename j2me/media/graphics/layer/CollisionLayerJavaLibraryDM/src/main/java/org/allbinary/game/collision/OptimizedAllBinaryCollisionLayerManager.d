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
module org_allbinary_game_collision_OptimizedAllBinaryCollisionLayerManager;

import jall;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_layer_LayerManagerNoDebug;

class OptimizedAllBinaryCollisionLayerManager : org_allbinary_layer_LayerManager.LayerManager
{
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias LayerManagerNoDebug = org_allbinary_layer_LayerManagerNoDebug.LayerManagerNoDebug;
    

    this()
    {
        super(LayerManagerNoDebug.getInstance());
    }
}

