/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase;

import jall;

class GeographicMapCellHistoryProgressBase : JObjectBase
{
    private static __gshared GeographicMapCellHistoryProgressBase jcell_instance;
    private static ref GeographicMapCellHistoryProgressBase instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GeographicMapCellHistoryProgressBase();
}
    

    static GeographicMapCellHistoryProgressBase getInstance()
    {
        return GeographicMapCellHistoryProgressBase.instance;
    }
    

    this()
    {
    }
    

    void init_()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isAnyProgress()
    {
        throw jthrowable(new JRuntimeException());
    }
}

