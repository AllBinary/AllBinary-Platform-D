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
module org_allbinary_logic_system_security_licensing_LicenseServerInitFileUtil;

import jall;
static import java_io_InputStream;
static import java_io_OutputStream;
static import org_allbinary_business_init_LicenseInitInfoUtil;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_FileStreamFactory;
static import org_allbinary_logic_io_StreamUtil;
static import org_allbinary_logic_io_file_FileFactory;
static import org_allbinary_logic_io_file_SimpleFileUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;

class LicenseServerInitFileUtil : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias LicenseInitInfoUtil = org_allbinary_business_init_LicenseInitInfoUtil.LicenseInitInfoUtil;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias FileStreamFactory = org_allbinary_logic_io_FileStreamFactory.FileStreamFactory;
    alias StreamUtil = org_allbinary_logic_io_StreamUtil.StreamUtil;
    alias FileFactory = org_allbinary_logic_io_file_FileFactory.FileFactory;
    alias SimpleFileUtil = org_allbinary_logic_io_file_SimpleFileUtil.SimpleFileUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private OutputStream NULL_OUTPUT_STREAM;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LicenseServerInitFileUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.NULL_OUTPUT_STREAM = SimpleFileUtil.nullOutputStream();
}

this()
{
    this.jfields_LicenseServerInitFileUtil();
}
    

    final void init_()
    {
        try {
            string filePath = LicenseInitInfoUtil.getInstance().INITFILENAME;
            LicenseInitInfoUtil.getInstance().setFilePath(StringUtil.getInstance().EMPTY_STRING);
            if (FileFactory.getInstance_jstatic().isFile(filePath)) {
                this.logUtil.putF("Using Existing License File", this, this.commonStrings.INIT);
            } else {
                this.write();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
    }
    

    private void write()
    {
        OutputStream fileOutputStream = this.NULL_OUTPUT_STREAM;
        try {
            ResourceUtil resourceUtil = ResourceUtil.getInstance();
            string filePath = LicenseInitInfoUtil.getInstance().INITFILENAME;
            InputStream inputStream = resourceUtil.getResourceAsStream(filePath);
            this.logUtil.putF("Writing Default License File", this, this.commonStrings.INIT);
            FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
            fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath);
            int b;
            int index = 0;
            while (true) {
                b = inputStream.read();
                if (b == -1) {
                    break;
                }
                fileOutputStream.write(b);
                index++;
            }
            this.logUtil.putF("Wrote Bytes: " ~ jstr(index), this, this.commonStrings.INIT);
            fileOutputStream.flush();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        } finally {
            StreamUtil.getInstance().close(fileOutputStream);
        }
    }
}

