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
module org_allbinary_logic_system_security_licensing_ThirdPartyInApplicationPurchase;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_ThirdPartyInApplicationPurchaseInterface;
static import org_allbinary_logic_system_security_licensing_LockableFeature;

class ThirdPartyInApplicationPurchase : JObjectBase, org_allbinary_logic_system_security_licensing_ThirdPartyInApplicationPurchaseInterface.ThirdPartyInApplicationPurchaseInterface
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ThirdPartyInApplicationPurchaseInterface = org_allbinary_logic_system_security_licensing_ThirdPartyInApplicationPurchaseInterface.ThirdPartyInApplicationPurchaseInterface;
    alias LockableFeature = org_allbinary_logic_system_security_licensing_LockableFeature.LockableFeature;
    

    bool isPurchased(LockableFeature lockableFeature)
    {
        return false;
    }
    

    void onCreate(JObject anyType, JObject stateObject)
    {
    }
    

    void onDestroy()
    {
    }
    

    void onStart()
    {
    }
    

    void onActivityResult(int requestCode, int resultCode, JObject dataObject)
    {
    }
    

    void onSaveInstanceState(JObject anyType)
    {
    }
    

    void onStop()
    {
    }
    

    void requestPurchase(LockableFeature lockableFeature)
    {
    }
    

    void requestReceipts()
    {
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
    

    void requestProducts()
    {
    }
}

