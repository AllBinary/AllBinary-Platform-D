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
module org_allbinary_media_graphics_geography_map_racetrack_FinalPositionRaceTrackFactory;

import jall;

class FinalPositionRaceTrackFactory : JObjectBase
{
    enum int FIRST_POSITION = 1;
    private static __gshared int jcell_index;
    private static ref int index() { jclinit(); return jcell_index; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_index = FinalPositionRaceTrackFactory.FIRST_POSITION;
}
    

    this()
    {
    }
    

    static int getInstance()
    {
        return FinalPositionRaceTrackFactory.index++;
    }
    

    static void reset()
    {
        FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION;
    }
}

