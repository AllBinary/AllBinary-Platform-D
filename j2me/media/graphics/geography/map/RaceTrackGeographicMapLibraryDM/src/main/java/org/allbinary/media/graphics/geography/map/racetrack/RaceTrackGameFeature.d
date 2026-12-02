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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGameFeature;

import jall;
static import org_allbinary_game_configuration_feature_GameFeature;

class RaceTrackGameFeature : org_allbinary_game_configuration_feature_GameFeature.GameFeature
{
    alias GameFeature = org_allbinary_game_configuration_feature_GameFeature.GameFeature;
    private static __gshared GameFeature jcell_MINI_MAP;
    static ref GameFeature MINI_MAP() { jclinit(); return jcell_MINI_MAP; }
    private static __gshared GameFeature jcell_AUTO_FINISH_AI;
    static ref GameFeature AUTO_FINISH_AI() { jclinit(); return jcell_AUTO_FINISH_AI; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_MINI_MAP = new RaceTrackGameFeature("Mini Map");
    jcell_AUTO_FINISH_AI = new RaceTrackGameFeature("Auto Finish AI");
}
    

    this(string name)
    {
        super(name);
    }
}

