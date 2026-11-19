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
module org_allbinary_logic_io_NullWriter;

import jall;
static import java_io_IOException;
static import java_io_Writer;

class NullWriter : java_io_Writer.Writer
{
    alias JIOException = java_io_IOException.JIOException;
    alias Writer = java_io_Writer.Writer;
    private static __gshared NullWriter jcell_NULL_WRITER;
    static ref NullWriter NULL_WRITER() { jclinit(); return jcell_NULL_WRITER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_WRITER = new NullWriter();
}
    

    override void write(int c)
    {
    }
    

    override void write(wchar[] cbuf, int off, int len)
    {
    }
    

    override void write(string str)
    {
    }
    

    override void write(string str, int off, int len)
    {
    }
    

    override void flush()
    {
    }
    

    override void close()
    {
    }
}

