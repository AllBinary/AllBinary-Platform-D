/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_apache_xmlrpc_NullXmlRpcHandler;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_NullUtil;
static import org_apache_xmlrpc_XmlRpcHandler;

class NullXmlRpcHandler : JObjectBase, org_apache_xmlrpc_XmlRpcHandler.XmlRpcHandler
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias XmlRpcHandler = org_apache_xmlrpc_XmlRpcHandler.XmlRpcHandler;
    private static __gshared NullXmlRpcHandler jcell_NULL_XML_RPC_HANDLER;
    static ref NullXmlRpcHandler NULL_XML_RPC_HANDLER() { jclinit(); return jcell_NULL_XML_RPC_HANDLER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_XML_RPC_HANDLER = new NullXmlRpcHandler();
}
    

    JObject execute(string method, BasicArrayList params)
    {
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
}

