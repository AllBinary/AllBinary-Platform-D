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
module org_allbinary_logic_io_AbDataInputStream;

import jall;
static import java_io_DataInputStream;
static import java_io_InputStream;

class AbDataInputStream : java_io_DataInputStream.DataInputStream
{
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias InputStream = java_io_InputStream.InputStream;
    

    this(InputStream out_)
    {
        super(out_);
    }
}

