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
module org_allbinary_game_ag_layer_pickup_points_PointsLayerCircularStaticPool;

import jall;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerCircularPool;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_game_ag_layer_pickup_points_PointsLayer;

class PointsLayerCircularStaticPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias PointsLayer = org_allbinary_game_ag_layer_pickup_points_PointsLayer.PointsLayer;
    

    this(AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface, int total)
    {
        super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
    }
    

    void visit(AllBinaryLayer sourceLayerInterface)
    {
        PointsLayer pointsLayer = jcast!(PointsLayer)(this.getNextInstance());
        ScoreableInterface scoreableInterface = jcast!(ScoreableInterface)(sourceLayerInterface);
        pointsLayer.visit(scoreableInterface);
    }
}

