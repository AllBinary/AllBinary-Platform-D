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
module org_allbinary_logic_io_file_SimpleFileUtil;

import jall;
static import java_io_ByteArrayOutputStream;
static import java_io_InputStream;
static import java_io_OutputStream;
static import java_io_Reader;
static import java_io_Writer;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_NullOutputStream;
static import org_allbinary_logic_io_NullReader;
static import org_allbinary_logic_io_NullWriter;
static import org_allbinary_logic_io_StreamUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class SimpleFileUtil : JObjectBase
{
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias Reader = java_io_Reader.Reader;
    alias Writer = java_io_Writer.Writer;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias NullOutputStream = org_allbinary_logic_io_NullOutputStream.NullOutputStream;
    alias NullReader = org_allbinary_logic_io_NullReader.NullReader;
    alias NullWriter = org_allbinary_logic_io_NullWriter.NullWriter;
    alias StreamUtil = org_allbinary_logic_io_StreamUtil.StreamUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    LogUtil logUtil;
    Writer NULL_WRITER;
    Reader NULL_READER;
    private CommonStrings commonStrings;
    private NullUtil nullUtil;
    private StreamUtil streamUtil;
    private static __gshared SimpleFileUtil jcell_instance;
    private static ref SimpleFileUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SimpleFileUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SimpleFileUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.NULL_WRITER = SimpleFileUtil.nullWriter();
    this.NULL_READER = SimpleFileUtil.nullReader();
    this.commonStrings = CommonStrings.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.streamUtil = StreamUtil.getInstance();
}

this()
{
    this.jfields_SimpleFileUtil();
}
    

    static SimpleFileUtil getInstance()
    {
        return SimpleFileUtil.instance;
    }
    

    static OutputStream nullOutputStream()
    {
        return NullOutputStream.NULL_OUTPUT_STREAM;
    }
    

    static Writer nullWriter()
    {
        return NullWriter.NULL_WRITER;
    }
    

    static Reader nullReader()
    {
        return NullReader.NULL_READER;
    }
    

    BasicArrayList loadFileAsList(InputStream inputStream, int max, byte[] byteArray1)
    {
        return this.loadFileAsListReturnLine(inputStream, max, byteArray1, 0);
    }
    

    BasicArrayList loadFileAsListReturnLine(InputStream inputStream, int max, byte[] byteArray1, int includeReturnLine)
    {
        BasicArrayList stringList = new BasicArrayListD();
        if (inputStream is null) {
            return stringList;
        }
        byte[] byteArray = this.nullUtil.NULL_BYTE_ARRAY;
        try {
            ByteArrayOutputStream outputStream2 = new ByteArrayOutputStream(max);
            byteArray = this.streamUtil.getByteArray(inputStream, outputStream2, byteArray1);
            this.streamUtil.close(inputStream);
        } catch (JException e) {
            this.streamUtil.close(inputStream);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        if (byteArray is null) {
            return stringList;
        }
        int size = cast(int) byteArray.length;
        int index = 0;
        int startIndex;
        int returnLine = 0;
        while (index < size) {
            startIndex = index;
            while (index < size - 1 && byteArray[index] != cast(byte) (cast(wchar) '\n')) {
                index++;
            }
            if (includeReturnLine == 0) {
                if (index > 0 && byteArray[index - 1] == cast(byte) (cast(wchar) '\r')) {
                    returnLine = 1;
                } else {
                    returnLine = 0;
                }
            }
            string s = JString.newString(byteArray, startIndex, (index + includeReturnLine - returnLine - startIndex));
            stringList.add(jbox(s));
            index++;
        }
        return stringList;
    }
    

    string createStringFromArrayOfStrings(string[] stringArray)
    {
        StringMaker stringMaker = new StringMaker();
        int size = cast(int) stringArray.length;
        for (int index = 0; index < size; index++) {
            stringMaker.append(stringArray[index]);
        }
        return jstr(stringMaker);
    }
}

