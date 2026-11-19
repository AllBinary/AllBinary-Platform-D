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
module org_allbinary_logic_io_NullCloseable;

import jall;
static import java_io_Closeable;
static import java_io_IOException;

class NullCloseable : JObjectBase, java_io_Closeable.Closeable
{
    alias Closeable = java_io_Closeable.Closeable;
    alias JIOException = java_io_IOException.JIOException;
    private static __gshared NullCloseable jcell_NULL_CLOSEABLE;
    static ref NullCloseable NULL_CLOSEABLE() { jclinit(); return jcell_NULL_CLOSEABLE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CLOSEABLE = new NullCloseable();
}
    

    void close()
    {
    }
}

