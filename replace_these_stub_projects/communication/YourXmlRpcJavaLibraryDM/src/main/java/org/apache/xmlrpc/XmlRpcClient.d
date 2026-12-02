// Generated Code Do Not Modify
module org_apache_xmlrpc_XmlRpcClient;

import jall;
static import java_io_IOException;
static import java_net_MalformedURLException;
static import java_net_URL;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_init_crypt_jcehelper_CryptInterface;
static import org_allbinary_logic_NullUtil;
static import org_apache_xmlrpc_XmlRpcHandler;
static import org_apache_xmlrpc_XmlRpcException;

class XmlRpcClient : JObjectBase, org_apache_xmlrpc_XmlRpcHandler.XmlRpcHandler
{
    alias JIOException = java_io_IOException.JIOException;
    alias JMalformedURLException = java_net_MalformedURLException.JMalformedURLException;
    alias URL = java_net_URL.URL;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CryptInterface = org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias XmlRpcHandler = org_apache_xmlrpc_XmlRpcHandler.XmlRpcHandler;
    alias XmlRpcException = org_apache_xmlrpc_XmlRpcException.XmlRpcException;
    private URL url;
    

    this(string url)
    {
        this.url = new URL(url);
    }
    

    URL getURL()
    {
        return this.url;
    }
    

    void setBasicAuthentication(string user, string password)
    {
    }
    

    JObject execute(string method, BasicArrayList params)
    {
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    JObject executeWithCrypt(string method, BasicArrayList params, CryptInterface cryptInterface)
    {
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
}

