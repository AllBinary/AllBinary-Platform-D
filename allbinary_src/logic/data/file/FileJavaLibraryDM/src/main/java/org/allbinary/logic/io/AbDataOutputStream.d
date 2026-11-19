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
module org_allbinary_logic_io_AbDataOutputStream;

import jall;
static import java_io_DataOutputStream;
static import java_io_OutputStream;

class AbDataOutputStream : java_io_DataOutputStream.DataOutputStream
{
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    

    this(OutputStream out_)
    {
        super(out_);
    }
}

