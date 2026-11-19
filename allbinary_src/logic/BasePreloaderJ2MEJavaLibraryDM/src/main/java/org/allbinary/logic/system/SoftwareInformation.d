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
module org_allbinary_logic_system_SoftwareInformation;

import jall;
static import org_allbinary_KotlinUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

class SoftwareInformation : JObjectBase
{
    alias KotlinUtil = org_allbinary_KotlinUtil.KotlinUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private string name;
    private string shortName;
    private string version_;
    

    this(string name, string version_, string shortName)
    {
        this.name = name;
        this.version_ = version_;
        this.shortName = jstr(new StringMaker().append(shortName).append(KotlinUtil.getShortName()));
    }
    

    string getName()
    {
        return this.name;
    }
    

    string getVersion()
    {
        return this.version_;
    }
    

    string toShortString()
    {
        return this.shortName;
    }
    

    override string toString()
    {
        string NAME = "Name: ";
        string VERSION = "Version: ";
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(NAME);
        stringBuffer.append(this.getName());
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(VERSION);
        stringBuffer.append(this.getVersion());
        return jstr(stringBuffer);
    }
}

