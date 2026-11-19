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
module org_allbinary_layer_relationship_MiddleRelativeLayerRelationship;

import jall;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_layer_relationship_RelativeLayerRelationship;

class MiddleRelativeLayerRelationship : org_allbinary_layer_relationship_RelativeLayerRelationship.RelativeLayerRelationship
{
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias RelativeLayerRelationship = org_allbinary_layer_relationship_RelativeLayerRelationship.RelativeLayerRelationship;
    

    this(AllBinaryLayer layer)
    {
        super(layer, PointFactory.getInstance().createXY(layer.getHalfWidth(), layer.getHalfHeight()), BasicArrayListUtil.getInstance().getImmutableInstance());
    }
}

