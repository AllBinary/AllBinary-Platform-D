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
module org_allbinary_logic_system_os_GenericOperatingSystem;

import jall;
static import org_allbinary_logic_java_character_CharacterSet;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_system_os_OperatingSystemInterface;
static import org_allbinary_logic_system_os_SystemProperties;

class GenericOperatingSystem : JObjectBase, org_allbinary_logic_system_os_OperatingSystemInterface.OperatingSystemInterface
{
    alias CharacterSet = org_allbinary_logic_java_character_CharacterSet.CharacterSet;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias OperatingSystemInterface = org_allbinary_logic_system_os_OperatingSystemInterface.OperatingSystemInterface;
    alias SystemProperties = org_allbinary_logic_system_os_SystemProperties.SystemProperties;
    private string osName;
    private string osArch;
    private string osVersion;
    private CharacterSet characterSet;
    bool scalable = false;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GenericOperatingSystem()
{
    this.characterSet = new CharacterSet();
}
    

    this()
    {
        this.jfields_GenericOperatingSystem();
        SystemProperties systemProperties = SystemProperties.getInstance();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        string EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        if (stringValidationUtil.isEmpty(systemProperties.getName())) {
            this.osName = EMPTY_STRING;
        } else {
            this.osName = systemProperties.getName();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getArch())) {
            this.osArch = EMPTY_STRING;
        } else {
            this.osArch = systemProperties.getArch();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getVersion())) {
            this.osVersion = EMPTY_STRING;
        } else {
            this.osVersion = systemProperties.getVersion();
        }
    }
    

    string getName()
    {
        return this.osName;
    }
    

    string getVersion()
    {
        return this.osVersion;
    }
    

    string getArch()
    {
        return this.osArch;
    }
    

    CharacterSet getCharacterSet()
    {
        return this.characterSet;
    }
    

    bool isOverScan()
    {
        return false;
    }
    

    int getOverScanXPercent()
    {
        return 100;
    }
    

    int getOverScanYPercent()
    {
        return 100;
    }
    

    bool isScalable()
    {
        return this.scalable;
    }
    

    bool isAutoHide()
    {
        return false;
    }
    

    override string toString()
    {
        string NEW_LINE = CommonSeps.getInstance().NEW_LINE;
        StringMaker osBuffer = new StringMaker();
        osBuffer.append("Operating System Info: \n");
        osBuffer.append(this.getName());
        osBuffer.append(NEW_LINE);
        osBuffer.append(this.getArch());
        osBuffer.append(NEW_LINE);
        osBuffer.append(this.getVersion());
        osBuffer.append(NEW_LINE);
        osBuffer.append(StringUtil.getInstance().toString(this.getCharacterSet()));
        osBuffer.append(NEW_LINE);
        return jstr(osBuffer);
    }
}

