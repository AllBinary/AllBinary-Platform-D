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
module org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;

class GeographicPathFinderBase : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    CommonStrings commonStrings;
    private static __gshared GeographicPathFinderBase jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE;
    static ref GeographicPathFinderBase NULL_GEOGRAPHIC_PATH_FINDER_BASE() { jclinit(); return jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE = new GeographicPathFinderBase();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicPathFinderBase()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_GeographicPathFinderBase();
}
    

    BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths, MultipassState multipassState)
    {
        throw jthrowable(new JRuntimeException());
    }
}

