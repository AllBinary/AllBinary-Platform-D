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
module org_allbinary_logic_io_StreamUtil;

import jall;
static import java_io_ByteArrayOutputStream;
static import java_io_Closeable;
static import java_io_InputStream;
static import java_io_OutputStream;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class StreamUtil : JObjectBase
{
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias Closeable = java_io_Closeable.Closeable;
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private static __gshared StreamUtil jcell_instance;
    private static ref StreamUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new StreamUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StreamUtil()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static StreamUtil getInstance()
    {
        return StreamUtil.instance;
    }
    

    this()
    {
        this.jfields_StreamUtil();
    }
    

    OutputStream get(InputStream inputStream, OutputStream outputStream, byte[] buffer)
    {
        int len = 0;
        while (true) {
            len = inputStream.read(buffer, 0, cast(int) buffer.length);
            if (len != -1) {
            } else {
                break;
            }
            outputStream.write(buffer, 0, len);
        }
        return outputStream;
    }
    

    byte[] getByteArray(InputStream inputStream, ByteArrayOutputStream outputStream2, byte[] byteArray)
    {
        ByteArrayOutputStream outputStream = outputStream2;
        try {
            this.get(inputStream, outputStream, byteArray);
            return outputStream.toByteArray();
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            this.close(outputStream);
        }
        return null;
    }
    

    bool close(Closeable closeable)
    {
        try {
            if (closeable !is null) {
                closeable.close();
            }
            return true;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CLOSE, e);
            return false;
        }
        return false;
    }
}

