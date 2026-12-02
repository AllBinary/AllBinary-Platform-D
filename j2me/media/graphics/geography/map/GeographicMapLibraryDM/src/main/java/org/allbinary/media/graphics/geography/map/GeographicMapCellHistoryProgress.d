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
module org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgress;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;

class GeographicMapCellHistoryProgress : org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias GeographicMapCellHistoryProgressBase = org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    private int[] totalVisitedArray;
    private GeographicMapCellHistory[] geographicMapCellHistoryArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellHistoryProgress()
{
    this.totalVisitedArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase, "init_") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase, "init_").length > 0) alias init_ = org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase.init_;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase, "isAnyProgress") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase, "isAnyProgress").length > 0) alias isAnyProgress = org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase.GeographicMapCellHistoryProgressBase.isAnyProgress;
    

    this(GeographicMapCellHistory[] geographicMapCellHistoryArray)
    {
        this.jfields_GeographicMapCellHistoryProgress();
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray;
        this.init_();
    }
    

    override void init_()
    {
        this.totalVisitedArray = new int[](cast(int) this.geographicMapCellHistoryArray.length);
    }
    

    override bool isAnyProgress()
    {
        bool isProgressing = false;
        int size = cast(int) this.geographicMapCellHistoryArray.length;
        int currentTotalVisited;
        int totalVisited;
        for (int index = 0; index < size; index++) {
            totalVisited = this.geographicMapCellHistoryArray[index].getTotalVisited();
            currentTotalVisited = this.totalVisitedArray[index];
            if (currentTotalVisited < totalVisited) {
                isProgressing = true;
                this.totalVisitedArray[index] = totalVisited;
            }
        }
        return isProgressing;
    }
}

