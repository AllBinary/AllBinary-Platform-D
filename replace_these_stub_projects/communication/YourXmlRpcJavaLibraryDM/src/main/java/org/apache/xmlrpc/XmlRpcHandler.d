// Generated Code Do Not Modify
module org_apache_xmlrpc_XmlRpcHandler;

import jall;
static import org_allbinary_util_BasicArrayList;

interface XmlRpcHandler : JObject
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    JObject execute(string method, BasicArrayList params);
}

