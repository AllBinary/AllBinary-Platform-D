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
module org_allbinary_game_ag_layer_weapon_mine_MineLayerFactory;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_view_ViewPositionFactoryInterface;
static import org_allbinary_game_ag_layer_weapon_mine_MineLayer;

class MineLayerFactory : JObjectBase, org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias ViewPositionFactoryInterface = org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface;
    alias MineLayer = org_allbinary_game_ag_layer_weapon_mine_MineLayer.MineLayer;
    private ViewPositionFactoryInterface viewPositionFactoryInterface;
    

    this(ViewPositionFactoryInterface viewPositionFactoryInterface)
    {
        this.viewPositionFactoryInterface = viewPositionFactoryInterface;
    }
    

    AllBinaryLayer getInstance()
    {
        return new MineLayer(this.viewPositionFactoryInterface.getInstance());
    }
}

