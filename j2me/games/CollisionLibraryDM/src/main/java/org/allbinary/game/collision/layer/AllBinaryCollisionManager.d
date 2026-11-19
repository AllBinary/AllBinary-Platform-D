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
module org_allbinary_game_collision_layer_AllBinaryCollisionManager;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_layer_LayerManager;

class AllBinaryCollisionManager : JObjectBase
{
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    private static __gshared AllBinaryCollisionManager jcell_allBinaryCollisionManager;
    private static ref AllBinaryCollisionManager allBinaryCollisionManager() { jclinit(); return jcell_allBinaryCollisionManager; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_allBinaryCollisionManager = new AllBinaryCollisionManager();
}
    

    this()
    {
    }
    

    static AllBinaryCollisionManager getInstance()
    {
        return AllBinaryCollisionManager.allBinaryCollisionManager;
    }
    

    void process(LayerManager layerManager, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface, int startIndex)
    {
        int size = layerManager.getSize();
        for (int index = startIndex + 1; index < size; index++) {
            CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2 = jcast!(CollidableInterfaceCompositeInterface)(layerManager.getLayerAt(index));
            this.collide(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
        }
    }
    

    private void collide(LayerManager layerManager, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
    {
        CollidableBaseBehavior collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface();
        CollidableBaseBehavior collidableBase = collidableInterfaceCompositeInterface.getCollidableInferface();
        if (collidableBase2.isCollidable(jcast!(CollidableCompositeLayer)(collidableInterfaceCompositeInterface))) {
            if (collidableBase.isCollisionInterface(jcast!(CollidableCompositeLayer)(collidableInterfaceCompositeInterface), collidableInterfaceCompositeInterface2)) {
                collidableBase.collideInterface(jcast!(CollidableCompositeLayer)(collidableInterfaceCompositeInterface), collidableInterfaceCompositeInterface2);
                collidableBase2.collideInterface(jcast!(CollidableCompositeLayer)(collidableInterfaceCompositeInterface), collidableInterfaceCompositeInterface);
            }
        }
    }
}

