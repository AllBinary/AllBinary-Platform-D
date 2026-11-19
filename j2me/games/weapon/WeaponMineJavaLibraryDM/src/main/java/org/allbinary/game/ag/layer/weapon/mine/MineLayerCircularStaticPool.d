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
module org_allbinary_game_ag_layer_weapon_mine_MineLayerCircularStaticPool;

import jall;
static import org_allbinary_game_layer_weapon_WeaponLayerCircularPool;
static import org_allbinary_view_ViewPositionFactoryInterface;
static import org_allbinary_game_ag_layer_weapon_mine_MineCountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_ag_layer_weapon_mine_MineLayerFactory;

class MineLayerCircularStaticPool : JObjectBase
{
    alias WeaponLayerCircularPool = org_allbinary_game_layer_weapon_WeaponLayerCircularPool.WeaponLayerCircularPool;
    alias ViewPositionFactoryInterface = org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface;
    alias MineCountedPickedUpLayerInterfaceFactory = org_allbinary_game_ag_layer_weapon_mine_MineCountedPickedUpLayerInterfaceFactory.MineCountedPickedUpLayerInterfaceFactory;
    alias MineLayerFactory = org_allbinary_game_ag_layer_weapon_mine_MineLayerFactory.MineLayerFactory;
    private static __gshared WeaponLayerCircularPool jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL;
    private static ref WeaponLayerCircularPool WEAPON_LAYER_CIRCULAR_STATIC_POOL() { jclinit(); return jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_WEAPON_LAYER_CIRCULAR_STATIC_POOL = new WeaponLayerCircularPool();
}
    

    static void init_(ViewPositionFactoryInterface viewPositionFactoryInterface)
    {
        MineCountedPickedUpLayerInterfaceFactory.init_();
        MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool(new MineLayerFactory(viewPositionFactoryInterface), 20);
    }
    

    static WeaponLayerCircularPool getInstance()
    {
        return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL;
    }
}

