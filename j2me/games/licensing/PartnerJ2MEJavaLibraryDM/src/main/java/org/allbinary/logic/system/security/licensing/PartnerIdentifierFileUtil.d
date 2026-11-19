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
module org_allbinary_logic_system_security_licensing_PartnerIdentifierFileUtil;

import jall;
static import java_io_InputStream;
static import java_io_InputStreamReader;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;

class PartnerIdentifierFileUtil : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias InputStreamReader = java_io_InputStreamReader.InputStreamReader;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    string FILE_NAME = "partner.txt";
    private static __gshared PartnerIdentifierFileUtil jcell_instance;
    private static ref PartnerIdentifierFileUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PartnerIdentifierFileUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PartnerIdentifierFileUtil()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_PartnerIdentifierFileUtil();
}
    

    static PartnerIdentifierFileUtil getInstance()
    {
        return PartnerIdentifierFileUtil.instance;
    }
    

    string get()
    {
        try {
            ResourceUtil resourceUtil = ResourceUtil.getInstance();
            InputStream inputStream = resourceUtil.getResourceAsStream(this.FILE_NAME);
            InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
            wchar[] chars = jnewArray!(wchar[])(30);
            int size = inputStreamReader.read(chars);
            string partnerString = StringUtil.getInstance().EMPTY_STRING;
            if (size > 0) {
                partnerString = JString.newString(chars, 0, size);
            }
            inputStreamReader.close();
            return partnerString;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            return StringUtil.getInstance().NULL_STRING;
        }
        return null;
    }
}

