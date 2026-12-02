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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoData;

import jall;

class PathFindingNodeCostInfoData : JObjectBase
{
    int MAX_TOTAL_COST;
    int MAX_NODE_COST;
    private static __gshared PathFindingNodeCostInfoData jcell_instance;
    private static ref PathFindingNodeCostInfoData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathFindingNodeCostInfoData();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFindingNodeCostInfoData()
{
    this.MAX_TOTAL_COST = Integer.MAX_VALUE;
    this.MAX_NODE_COST = Integer.MAX_VALUE / 10000;
}
    

    static PathFindingNodeCostInfoData getInstance()
    {
        return PathFindingNodeCostInfoData.instance;
    }
    

    this()
    {
        this.jfields_PathFindingNodeCostInfoData();
    }
}

