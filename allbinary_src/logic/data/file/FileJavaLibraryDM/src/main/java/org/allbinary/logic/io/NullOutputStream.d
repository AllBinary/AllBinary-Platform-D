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
module org_allbinary_logic_io_NullOutputStream;

import jall;
static import java_io_IOException;
static import java_io_OutputStream;

class NullOutputStream : java_io_OutputStream.OutputStream
{
    alias JIOException = java_io_IOException.JIOException;
    alias OutputStream = java_io_OutputStream.OutputStream;
    private static __gshared NullOutputStream jcell_NULL_OUTPUT_STREAM;
    static ref NullOutputStream NULL_OUTPUT_STREAM() { jclinit(); return jcell_NULL_OUTPUT_STREAM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_OUTPUT_STREAM = new NullOutputStream();
}
    static if (__traits(hasMember, java_io_OutputStream.OutputStream, "write") && __traits(getOverloads, java_io_OutputStream.OutputStream, "write").length > 0) alias write = java_io_OutputStream.OutputStream.write;
    static if (__traits(hasMember, java_io_OutputStream.OutputStream, "close") && __traits(getOverloads, java_io_OutputStream.OutputStream, "close").length > 0) alias close = java_io_OutputStream.OutputStream.close;
    

    override void write(int b)
    {
    }
    

    override void write(byte[] b, int off, int len)
    {
    }
    

    override void close()
    {
    }
}

