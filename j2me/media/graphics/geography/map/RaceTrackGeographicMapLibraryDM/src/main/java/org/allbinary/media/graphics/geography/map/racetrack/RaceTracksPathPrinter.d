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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTracksPathPrinter;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonLabels;

class RaceTracksPathPrinter : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    

    private void printPath(BasicArrayList list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = list.get(index);
            PreLogUtil.put(jstr(new StringMaker().append("pathList.add(cellPositionFactory.getInstance").append(jstr(anyType)).append(");")), this, "printPath");
        }
    }
    

    void printPaths(BasicArrayList list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            System.out_println(jstr(new StringMaker().append(" Path ").appendint(index).append(CommonLabels.getInstance().COLON_SEP)));
            this.printPath(jcast!(BasicArrayList)(list.get(index)));
        }
    }
}

