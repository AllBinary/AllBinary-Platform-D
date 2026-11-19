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
module org_allbinary_game_layer_SWTUtil;

import jall;

class SWTUtil : JObjectBase
{
    private static __gshared bool jcell_isSWT;
    static ref bool isSWT() { jclinit(); return jcell_isSWT; }
    private static __gshared string jcell_SWT;
    static ref string SWT() { jclinit(); return jcell_SWT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_isSWT = false;
    jcell_SWT = "SWT";
}
}

