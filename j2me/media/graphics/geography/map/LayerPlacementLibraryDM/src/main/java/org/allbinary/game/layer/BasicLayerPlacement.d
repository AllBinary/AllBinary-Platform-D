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
module org_allbinary_game_layer_BasicLayerPlacement;

import jall;
static import org_allbinary_game_layer_LayerPlacementType;

class BasicLayerPlacement : JObjectBase
{
    alias LayerPlacementType = org_allbinary_game_layer_LayerPlacementType.LayerPlacementType;
    private LayerPlacementType layerType;
    private int width;
    private int height;
    

    this(LayerPlacementType layerType, int width, int height)
    {
        this.layerType = layerType;
        this.width = width;
        this.height = height;
    }
    

    int getWidth()
    {
        return this.width;
    }
    

    int getHeight()
    {
        return this.height;
    }
    

    LayerPlacementType getLayerType()
    {
        return this.layerType;
    }
    

    void setLayerType(LayerPlacementType layerType)
    {
        this.layerType = layerType;
    }
}

