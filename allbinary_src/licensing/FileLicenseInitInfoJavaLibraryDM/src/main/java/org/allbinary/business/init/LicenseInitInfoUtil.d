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
module org_allbinary_business_init_LicenseInitInfoUtil;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_globals_PATH_GLOBALS;
static import org_allbinary_globals_URLGLOBALS;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_AbDataInputStream;
static import org_allbinary_logic_io_AbDataOutputStream;
static import org_allbinary_logic_io_AbFileInputStream;
static import org_allbinary_logic_io_DataOutputStreamFactory;
static import org_allbinary_logic_io_FileStreamFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_crypt_DatabaseEncoder;
static import org_allbinary_logic_system_security_crypt_WeakCrypt;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_business_init_LicenseInitInfo;

class LicenseInitInfoUtil : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias PATH_GLOBALS = org_allbinary_globals_PATH_GLOBALS.PATH_GLOBALS;
    alias URLGLOBALS = org_allbinary_globals_URLGLOBALS.URLGLOBALS;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AbDataInputStream = org_allbinary_logic_io_AbDataInputStream.AbDataInputStream;
    alias AbDataOutputStream = org_allbinary_logic_io_AbDataOutputStream.AbDataOutputStream;
    alias AbFileInputStream = org_allbinary_logic_io_AbFileInputStream.AbFileInputStream;
    alias DataOutputStreamFactory = org_allbinary_logic_io_DataOutputStreamFactory.DataOutputStreamFactory;
    alias FileStreamFactory = org_allbinary_logic_io_FileStreamFactory.FileStreamFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias DatabaseEncoder = org_allbinary_logic_system_security_crypt_DatabaseEncoder.DatabaseEncoder;
    alias WeakCrypt = org_allbinary_logic_system_security_crypt_WeakCrypt.WeakCrypt;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias LicenseInitInfo = org_allbinary_business_init_LicenseInitInfo.LicenseInitInfo;
    LogUtil logUtil;
    private StringUtil stringUtil;
    string INITFILENAME = "licenseinitdata.dat";
    string ABOUT = "about";
    string PRIVACY_POLICY = "privacy_policy";
    private string filePath;
    private static __gshared LicenseInitInfoUtil jcell_instance;
    private static ref LicenseInitInfoUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LicenseInitInfoUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LicenseInitInfoUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.filePath = this.stringUtil.EMPTY_STRING;
}

this()
{
    this.jfields_LicenseInitInfoUtil();
}
    

    static LicenseInitInfoUtil getInstance()
    {
        return LicenseInitInfoUtil.instance;
    }
    

    void setFilePath(string filePath)
    {
        this.filePath = filePath;
    }
    

    void write(LicenseInitInfo initData)
    {
        if (this.filePath == this.stringUtil.EMPTY_STRING) {
            this.filePath = URLGLOBALS.getMainPath() ~ PATH_GLOBALS.getInstance().INIT_PATH;
        }
        try {
            TsUtil tsUtil = TsUtil.getInstance();
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance_jstatic().getInstance(this.filePath, this.INITFILENAME);
            byte[] licenseIdCrypted = tsUtil.getByteArray(new WeakCrypt(1).encrypt(initData.getLicenseId()));
            dataOutputStream.writeUTF(DatabaseEncoder.encode(licenseIdCrypted));
            int numberOfLicenseServers = initData.getNumberOfServers();
            dataOutputStream.writeInt(numberOfLicenseServers);
            byte[] licenseServerCrypted;
            for (int index = 0; index < numberOfLicenseServers; index++) {
                licenseServerCrypted = tsUtil.getByteArray(new WeakCrypt(3).encrypt(initData.getServer(index)));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(licenseServerCrypted));
            }
        } catch (JException e) {
            this.logUtil.put("Command Failed: " ~ this.INITFILENAME, this, "write", e);
            FileStreamFactory.getInstance().delete_(this.filePath, this.INITFILENAME);
            throw jthrowable(e);
        }
    }
    

    LicenseInitInfo read()
    {
        return this.readAgain(0);
    }
    

    LicenseInitInfo readAgain(int initializeCounter)
    {
        string METHOD_NAME = "readAgain";
        if (this.filePath == this.stringUtil.EMPTY_STRING) {
            this.filePath = URLGLOBALS.getMainPath() ~ PATH_GLOBALS.getInstance().INIT_PATH;
        }
        try {
            this.logUtil.putF("LicenseInitInfo File: " ~ this.INITFILENAME, this, METHOD_NAME);
            FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
            AbFileInputStream iFile = fileStreamFactory.getFileInputStreamInstance(this.filePath, this.INITFILENAME);
            if (iFile !is null) {
                AbDataInputStream iData = new AbDataInputStream(iFile);
                LicenseInitInfo initInfo = new LicenseInitInfo();
                byte[] decodedByteArray = DatabaseEncoder.decode(iData.readUTF());
                string licenseIdDecoded = JString.newString(decodedByteArray);
                initInfo.setLicenseId(new WeakCrypt(1).decrypt(licenseIdDecoded));
                int numberOfLicenseServers = iData.readInt();
                string NEXT_FILE = jstr(new StringMaker().append(CommonLabels.getInstance().NEXT).append(" License Server From File: "));
                string licenseServerDecoded;
                for (int index = 0; index < numberOfLicenseServers; index++) {
                    decodedByteArray = DatabaseEncoder.decode(iData.readUTF());
                    licenseServerDecoded = JString.newString(decodedByteArray);
                    initInfo.setServer(new WeakCrypt(3).decrypt(licenseServerDecoded), index);
                    this.logUtil.putF(NEXT_FILE ~ initInfo.getServer(index), this, METHOD_NAME);
                }
                return initInfo;
            } else {
                throw jthrowable(new JException("Could Not Load License InitInfo: " ~ this.INITFILENAME));
            }
        } catch (JException e) {
            try {
                this.logUtil.put("Command Failed: " ~ this.INITFILENAME, this, METHOD_NAME, e);
            } catch (JException e2) {
                this.logUtil.put("LicenseInitInfo Read Retry: " ~ this.INITFILENAME, this, "readAgain()", e2);
            }
            throw jthrowable(new JException("LicenseInitInfo Read Error: " ~ this.INITFILENAME));
        }
        return null;
    }
    

    string getFilePath()
    {
        return this.filePath;
    }
}

