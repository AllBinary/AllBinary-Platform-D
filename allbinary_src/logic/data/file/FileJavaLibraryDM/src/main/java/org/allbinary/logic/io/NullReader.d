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

