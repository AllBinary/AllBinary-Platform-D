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
module org_allbinary_math_PositionStrings;

import jall;

class PositionStrings : JObjectBase
{
    string X = "x";
    string Y = "y";
    string X_LABEL = "x: ";
    string Y_LABEL = "y: ";
    string Z_LABEL = "z: ";
    string DX_LABEL = "dx: ";
    string DY_LABEL = "dy: ";
    string DZ_LABEL = "dz: ";
    private static __gshared PositionStrings jcell_instance;
    private static ref PositionStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PositionStrings();
}
    

    static PositionStrings getInstance()
    {
        return PositionStrings.instance;
    }
}

