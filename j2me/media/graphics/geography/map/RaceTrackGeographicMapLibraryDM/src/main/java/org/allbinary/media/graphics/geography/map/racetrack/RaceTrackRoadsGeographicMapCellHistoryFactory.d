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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;

class RaceTrackRoadsGeographicMapCellHistoryFactory : JObjectBase
{
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    private static __gshared GeographicMapCellHistory jcell_geographicMapCellHistory;
    private static ref GeographicMapCellHistory geographicMapCellHistory() { jclinit(); return jcell_geographicMapCellHistory; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_geographicMapCellHistory = new GeographicMapCellHistory();
}
    

    this()
    {
    }
    

    static GeographicMapCellHistory getInstance()
    {
        return RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory;
    }
}

