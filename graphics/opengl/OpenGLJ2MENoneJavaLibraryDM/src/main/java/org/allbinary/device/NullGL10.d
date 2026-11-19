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
module org_allbinary_device_NullGL10;

import jall;
static import javax_microedition_khronos_opengles_GL10;

class NullGL10 : JObjectBase, javax_microedition_khronos_opengles_GL10.GL10
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    private static __gshared NullGL10 jcell_NULL_GL10;
    static ref NullGL10 NULL_GL10() { jclinit(); return jcell_NULL_GL10; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GL10 = new NullGL10();
}
}

