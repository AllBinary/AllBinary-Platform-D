/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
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

