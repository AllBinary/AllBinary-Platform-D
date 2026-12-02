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
module org_allbinary_game_view_StaticTileLayerViewPositionFactory;

import jall;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_view_ViewPositionFactoryInterface;
static import org_allbinary_game_view_StaticTileLayerIntoPositionViewPosition;

class StaticTileLayerViewPositionFactory : JObjectBase, org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface
{
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias ViewPositionFactoryInterface = org_allbinary_view_ViewPositionFactoryInterface.ViewPositionFactoryInterface;
    alias StaticTileLayerIntoPositionViewPosition = org_allbinary_game_view_StaticTileLayerIntoPositionViewPosition.StaticTileLayerIntoPositionViewPosition;
    

    ViewPositionBase getInstance()
    {
        return new StaticTileLayerIntoPositionViewPosition();
    }
}

