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
module org_allbinary_logic_io_NullReader;

import jall;
static import java_io_IOException;
static import java_io_Reader;

class NullReader : java_io_Reader.Reader
{
    alias JIOException = java_io_IOException.JIOException;
    alias Reader = java_io_Reader.Reader;
    private static __gshared NullReader jcell_NULL_READER;
    static ref NullReader NULL_READER() { jclinit(); return jcell_NULL_READER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_READER = new NullReader();
}
    static if (__traits(hasMember, java_io_Reader.Reader, "read") && __traits(getOverloads, java_io_Reader.Reader, "read").length > 0) alias read = java_io_Reader.Reader.read;
    static if (__traits(hasMember, java_io_Reader.Reader, "ready") && __traits(getOverloads, java_io_Reader.Reader, "ready").length > 0) alias ready = java_io_Reader.Reader.ready;
    static if (__traits(hasMember, java_io_Reader.Reader, "skip") && __traits(getOverloads, java_io_Reader.Reader, "skip").length > 0) alias skip = java_io_Reader.Reader.skip;
    static if (__traits(hasMember, java_io_Reader.Reader, "close") && __traits(getOverloads, java_io_Reader.Reader, "close").length > 0) alias close = java_io_Reader.Reader.close;
    

    override int read()
    {
        return -1;
    }
    

    override int read(wchar[] cbuf, int off, int len)
    {
        return -1;
    }
    

    override bool ready()
    {
        return false;
    }
    

    override long skip(long n)
    {
        return 0L;
    }
    

    override void close()
    {
    }
}

