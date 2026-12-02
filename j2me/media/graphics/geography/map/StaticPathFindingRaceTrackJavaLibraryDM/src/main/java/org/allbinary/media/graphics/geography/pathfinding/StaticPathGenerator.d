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
module org_allbinary_media_graphics_geography_pathfinding_StaticPathGenerator;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_PathData;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface;
static import org_allbinary_media_graphics_geography_pathfinding_PathCacheFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;

class StaticPathGenerator : JObjectBase, org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface.PathGeneratorInterface
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias PathData = org_allbinary_media_graphics_geography_map_PathData.PathData;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias PathGeneratorInterface = org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface.PathGeneratorInterface;
    alias PathCacheFactory = org_allbinary_media_graphics_geography_pathfinding_PathCacheFactory.PathCacheFactory;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    LogUtil logUtil;
    private BasicArrayListUtil basicArrayListUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StaticPathGenerator()
{
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_StaticPathGenerator();
        PreLogUtil.put("Using Static Path Finding", this, CommonStrings.getInstance().CONSTRUCTOR);
    }
    

    void init_(JObject geographicMapInterface, int totalPaths)
    {
    }
    

    private BasicArrayList getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory, BasicArrayList pathList)
    {
        BasicArrayList list = new BasicArrayListD();
        int size = pathList.size();
        CellPosition basicGeographicMapCellPosition;
        GeographicMapCellPosition geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            basicGeographicMapCellPosition = jcast!(CellPosition)(pathList.get(index));
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
            list.add(geographicMapCellPosition);
        }
        return list;
    }
    

    BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int totalPaths)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            PathCacheFactory pathCacheFactory = PathCacheFactory.getInstance();
            Integer mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer().getDataId();
            BasicArrayList list = pathCacheFactory.getOrCreate(mapIdInteger);
            if (list is this.basicArrayListUtil.getImmutableInstance()) {
                list = new BasicArrayListD();
                SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
                BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
                int id = PathData.getInstance().OFFSET + mapIdInteger.intValue();
                BasicArrayList basicList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id));
                int size = basicList.size();
                BasicArrayList pathList;
                for (int index = 0; index < size; index++) {
                    pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, jcast!(BasicArrayList)(basicList.get(index)));
                    list.add(pathList);
                }
                pathCacheFactory.add(mapIdInteger, list);
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id));
            }
            this.logUtil.putF(jstr(new StringMaker().append("Using Cached Path(s): ").append(StringUtil.getInstance().toString(list))), this, commonStrings.GET_INSTANCE);
            return list;
        } catch (JException e) {
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return new BasicArrayListD();
        }
        return null;
    }
}

