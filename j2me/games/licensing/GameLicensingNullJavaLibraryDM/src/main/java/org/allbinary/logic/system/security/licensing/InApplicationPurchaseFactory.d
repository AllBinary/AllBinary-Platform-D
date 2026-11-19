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
module org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_LockableFeature;

class InApplicationPurchaseFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias LockableFeature = org_allbinary_logic_system_security_licensing_LockableFeature.LockableFeature;
    private static __gshared InApplicationPurchaseFactory jcell_instance;
    private static ref InApplicationPurchaseFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new InApplicationPurchaseFactory();
}
    

    static InApplicationPurchaseFactory getInstance()
    {
        return InApplicationPurchaseFactory.instance;
    }
    

    this()
    {
    }
    

    void init_(JObject anyType, JObject stateObject)
    {
    }
    

    void onCreate(JObject anyType, JObject stateObject)
    {
    }
    

    void onStart()
    {
    }
    

    void onResult(int requestCode, int resultCode, JObject data)
    {
    }
    

    void onSaveState(JObject anyType)
    {
    }
    

    void onStop()
    {
    }
    

    void onDestroy()
    {
    }
    

    void purchase(LockableFeature lockableFeature)
    {
    }
    

    bool isPurchased(LockableFeature lockableFeature)
    {
        return false;
    }
    

    void add(LockableFeature lockableFeature)
    {
    }
    

    string getUserName()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool isEnabled()
    {
        return false;
    }
}

