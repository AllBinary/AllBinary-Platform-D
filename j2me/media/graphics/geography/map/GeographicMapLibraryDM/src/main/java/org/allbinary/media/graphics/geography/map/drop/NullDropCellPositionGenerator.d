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
module org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator;

import jall;
static import org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator;

class NullDropCellPositionGenerator : org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator
{
    alias BaseDropCellPositionGenerator = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator;
    private static __gshared NullDropCellPositionGenerator jcell_instance;
    private static ref NullDropCellPositionGenerator instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullDropCellPositionGenerator();
}
    

    static NullDropCellPositionGenerator getInstance()
    {
        return NullDropCellPositionGenerator.instance;
    }
}

