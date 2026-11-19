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
module org_allbinary_game_midlet_LicenseLevelUtil;

import jall;

class LicenseLevelUtil : JObjectBase
{
    private static __gshared LicenseLevelUtil jcell_instance;
    private static ref LicenseLevelUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LicenseLevelUtil();
}
    

    static LicenseLevelUtil getInstance()
    {
        return LicenseLevelUtil.instance;
    }
    

    int getMaxLevel(int maxLevel, int demoLevel)
    {
        return demoLevel;
    }
}

