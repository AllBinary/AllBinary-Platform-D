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
module org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase;

import jall;
static import org_allbinary_util_BasicArrayList;

//1.4.2
class PathFinderGraphVisitorBase : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    

    void visit(JObject graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isValid(JObject graphPath)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getInvalidReason(JObject graphPath)
    {
        throw jthrowable(new JRuntimeException());
    }
}

