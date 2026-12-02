/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase;

import jall;
static import org_allbinary_logic_NullUtil;

class CustomMapGeneratorBase : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    

    void copyMapIntoCustomMap()
    {
    }
    

    int[][] getCustomMapArray()
    {
        return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
    }
    

    int getCustomType(int column, int row, int currentType)
    {
        return -1;
    }
}

