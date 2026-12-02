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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCost;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo;

class PathFindingNodeCost : org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode, Comparable
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    alias PathFindingNodeCostInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo.PathFindingNodeCostInfo;
    private CommonSeps commonSeps;
    PathFindingNodeCostInfo pathFindingNodeCostInfoP;
    private static __gshared PathFindingNodeCost[][] jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
    static ref PathFindingNodeCost[][] NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY() { jclinit(); return jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = new PathFindingNodeCost[][](0, 0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFindingNodeCost()
{
    this.commonSeps = CommonSeps.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode, "toString") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode, "toString").length > 0) alias toString = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode.toString;
    

    this(JObject parent, GeographicMapCellPosition geographicMapCellPosition, PathFindingNodeCostInfo pathFindingNodeCostInfo)
    {
        super(parent, geographicMapCellPosition);
        this.jfields_PathFindingNodeCost();
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if (this.geographicMapCellPosition is null) {
            throw jthrowable(new JException("No GeographicMapCellPosition"));
        }
        if (this.getPathFindingNodeCostInfo() is null) {
            throw jthrowable(new JException("No PathFindingNodeCostInfo"));
        }
    }
    

    PathFindingNodeCostInfo getPathFindingNodeCostInfo()
    {
        return this.pathFindingNodeCostInfoP;
    }
    

    void setPathFindingNodeCostInfo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
    {
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
    }
    

    int compareTo(PathFindingNodeCost pathFindingNodeCost)
    {
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP);
    }

    int compareTo(JObject other) { return this.compareTo(jcast!(PathFindingNodeCost)(other)); }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(jclassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append(jstr(this.getPathFindingNodeCostInfo()));
        stringBuffer.append(" Path: ");
        stringBuffer.append(jstr(this.geographicMapCellPosition));
        PathFindingNode pathFindingNode = jcast!(PathFindingNode)(this.parent);
        while (pathFindingNode !is null) {
            stringBuffer.append(jstr(pathFindingNode.geographicMapCellPosition));
            stringBuffer.append(this.commonSeps.SPACE);
            pathFindingNode = jcast!(PathFindingNode)(pathFindingNode.parent);
        }
        return jstr(stringBuffer);
    }
}

