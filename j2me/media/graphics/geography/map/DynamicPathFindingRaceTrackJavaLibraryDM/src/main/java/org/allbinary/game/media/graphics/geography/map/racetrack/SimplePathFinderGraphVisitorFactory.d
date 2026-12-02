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
module org_allbinary_game_media_graphics_geography_map_racetrack_SimplePathFinderGraphVisitorFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase;
static import org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor;

class SimplePathFinderGraphVisitorFactory : org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias PathFinderGraphVisitorFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase;
    alias PathFinderGraphVisitorBase = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase;
    alias BasePathFinderGraphVisitor = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor;
    private int edgeMinimum;
    private int minPathWeight;
    private int maxPathWeight;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase, "getInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase, "getInstance").length > 0) alias getInstance = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase.getInstance;
    

    this(int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
    }
    

    override PathFinderGraphVisitorBase getInstance(BasicGeographicMap geographicMapInterface)
    {
        return new BasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
    }
}

