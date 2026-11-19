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
module org_allbinary_logic_io_BufferedWriterUtil;

import jall;
static import java_io_BufferedWriter;
static import java_io_FileWriter;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_file_AbFileNativeUtil;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;

class BufferedWriterUtil : JObjectBase
{
    alias BufferedWriter = java_io_BufferedWriter.BufferedWriter;
    alias FileWriter = java_io_FileWriter.FileWriter;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileNativeUtil = org_allbinary_logic_io_file_AbFileNativeUtil.AbFileNativeUtil;
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private LogUtil logUtil;
    private CommonStrings commonStrings;
    private CommonLabels commonLabels;
    private string REMOVING_OLD = "Remove old for overwriting: ";
    private static __gshared BufferedWriterUtil jcell_instance;
    private static ref BufferedWriterUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BufferedWriterUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BufferedWriterUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonLabels = CommonLabels.getInstance();
}

this()
{
    this.jfields_BufferedWriterUtil();
}
    

    static BufferedWriterUtil getInstance()
    {
        return BufferedWriterUtil.instance;
    }
    

    void overwrite(string path, string data)
    {
        AbFile abFile = AbFile.createAbFile(path);
        if (abFile.exists()) {
            this.logUtil.putF(this.REMOVING_OLD ~ path, this, this.commonStrings.CREATE);
            abFile.delete_();
        } else {
            string name = AbPathData.getInstance().removeNameFromPath(path);
            AbFile abFileDirectory = AbFile.createAbFile(name);
            if (abFileDirectory.exists()) {
            } else {
                StringMaker stringBuilder = new StringMaker();
                this.logUtil.putF(jstr(stringBuilder.append(this.commonStrings.CREATE).append(this.commonLabels.COLON_SEP).append(name)), this, this.commonStrings.CREATE);
                bool result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                this.logUtil.putF(jstr(stringBuilder.append(this.commonLabels.RESULT_).appendboolean(result)), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
    }
    

    void overwrite(AbFile abFile, string data)
    {
        if (abFile.exists()) {
            this.logUtil.putF(this.REMOVING_OLD ~ abFile.getPath(), this, this.commonStrings.CREATE);
            abFile.delete_();
        } else {
            string name = AbPathData.getInstance().removeNameFromPath(abFile.getAbsolutePath());
            AbFile abFileDirectory = AbFile.createAbFile(name);
            if (abFileDirectory.exists()) {
            } else {
                StringMaker stringBuilder = new StringMaker();
                this.logUtil.putF(jstr(stringBuilder.append(this.commonStrings.CREATE).append(this.commonLabels.COLON_SEP).append(name)), this, this.commonStrings.CREATE);
                bool result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                this.logUtil.putF(jstr(stringBuilder.append(this.commonLabels.RESULT_).appendboolean(result)), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
    }
    

    void write(AbFile abFile, string data)
    {
        BufferedWriter fileOut = new BufferedWriter(new FileWriter(AbFileNativeUtil.get(abFile)));
        fileOut.write(data, 0, jlength(data));
        fileOut.newLine();
        fileOut.flush();
    }
}

