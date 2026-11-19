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
module org_allbinary_logic_io_path_AbPath;

import jall;
static import org_allbinary_logic_io_file_FilePathData;
static import org_allbinary_logic_io_file_FilePathUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_io_path_PathUtil;

class AbPath : JObjectBase
{
    alias FilePathData = org_allbinary_logic_io_file_FilePathData.FilePathData;
    alias FilePathUtil = org_allbinary_logic_io_file_FilePathUtil.FilePathUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias PathUtil = org_allbinary_logic_io_path_PathUtil.PathUtil;
    private CommonSeps commonSeps;
    private AbPathData abPathData;
    private PathUtil abPathUtil;
    private string EMPTY_STRING;
    string schema;
    private string path;
    string nameP;
    private bool hasSchemaP = false;
    private int numberOfSeps = 0;
    enum string NETWORK_SEP = ":/";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbPath()
{
    this.commonSeps = CommonSeps.getInstance();
    this.abPathData = AbPathData.getInstance();
    this.abPathUtil = PathUtil.getInstance();
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.schema = this.EMPTY_STRING;
    this.path = this.EMPTY_STRING;
    this.nameP = this.EMPTY_STRING;
}
    

    static AbPath createAbPath()
    {
        try {
            string EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            return new AbPath(EMPTY_STRING, EMPTY_STRING);
        } catch (JException ex) {
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
    

    this(string aPath, string name)
    {
        this.jfields_AbPath();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!stringValidationUtil.isEmpty(aPath)) {
            this.schema = this.getSchema(aPath);
            this.nameP = name;
            this.path = this.abPathUtil.adjustEnd(this.abPathUtil.adjust(this.getPathFromPath(aPath)));
        } else {
            this.init_();
            if (!stringValidationUtil.isEmpty(name)) {
                this.nameP = name;
            }
        }
    }
    

    private void init_()
    {
        this.schema = this.EMPTY_STRING;
        this.setPath(this.abPathData.SEPARATOR);
        this.nameP = this.EMPTY_STRING;
    }
    

    string getSchema(string aPath)
    {
        int beginIndex = jstring_indexOf(aPath, this.commonSeps.COLON);
        if (beginIndex >= 0) {
            this.hasSchemaP = true;
            return jstring_substring(aPath, 0, beginIndex);
        }
        this.hasSchemaP = false;
        return this.EMPTY_STRING;
    }
    

    bool hasSchema()
    {
        return this.hasSchemaP;
    }
    

    string getPathFromPath(string aPath)
    {
        FilePathData filePathData = FilePathData.getInstance();
        string tempPath = aPath;
        if (!this.hasSchema()) {
            tempPath = this.abPathUtil.adjustStart(tempPath);
        } else {
            int beginIndex = jstring_indexOf(tempPath, this.commonSeps.COLON);
            if (beginIndex >= 0) {
                beginIndex++;
                while (jstring_charAt(tempPath, beginIndex) == this.abPathData.SEPARATORCHAR || jstring_charAt(tempPath, beginIndex) == filePathData.SEPARATORCHAR) {
                    beginIndex++;
                    this.numberOfSeps++;
                    if (this.numberOfSeps > 2) {
                        throw jthrowable(new JException("Should Not Have More Than Two Seps"));
                    }
                }
                tempPath = jstring_substring(tempPath, beginIndex, jlength(tempPath));
            }
        }
        return tempPath;
    }
    

    void setName(string name)
    {
        this.nameP = name;
    }
    

    string getName()
    {
        return this.nameP;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        if (this.hasSchema()) {
            stringBuffer.append(this.schema);
            stringBuffer.append(AbPath.NETWORK_SEP);
        }
        stringBuffer.append(this.getPath());
        stringBuffer.append(this.nameP);
        return jstr(stringBuffer);
    }
    

    string toFileSystemString()
    {
        if (this.hasSchema()) {
            FilePathData filePathData = FilePathData.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.schema);
            stringBuffer.append(this.commonSeps.COLON);
            stringBuffer.append(filePathData.PATH_START);
            stringBuffer.append(FilePathUtil.adjust(this.getPath()));
            stringBuffer.append(this.nameP);
            return jstr(stringBuffer);
        } else {
            return FilePathUtil.adjust(this.getPath()) ~ this.nameP;
        }
        return null;
    }
    

    string getPath()
    {
        return this.path;
    }
    

    void setPath(string path)
    {
        this.path = path;
    }
}

