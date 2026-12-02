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
module org_allbinary_logic_communication_xmlrpc_XmlRpcAbeClient;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_apache_xmlrpc_NullXmlRpcHandler;
static import org_apache_xmlrpc_XmlRpcClient;
static import org_apache_xmlrpc_XmlRpcHandler;

class XmlRpcAbeClient : JObjectBase
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NullXmlRpcHandler = org_apache_xmlrpc_NullXmlRpcHandler.NullXmlRpcHandler;
    alias XmlRpcClient = org_apache_xmlrpc_XmlRpcClient.XmlRpcClient;
    alias XmlRpcHandler = org_apache_xmlrpc_XmlRpcHandler.XmlRpcHandler;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private string remoteMethod;
    private AbeClientInformationInterface clientInfo;
    private XmlRpcHandler client;
    private int server;
    private int start;
    private int maxServers;
    private bool isDone;
    private string START_SERVER = "Start With Server #";
    string TRYING = "Trying Server #";
    string SEP;
    string CLIENT_INFO = "Client Info: \n";
    string RESULT;
    string INVALID = "License data is Invalid Trying Other Servers";
    string EXCEPTION_IN_CLIENT = "Exception in client";
    string SERVER_REPORTED_ERROR = "Server reported error";
    string UNKNOWN_ERROR = "Unknown License Retrieval Failure";
    string TRYING_OTHER_SERVERS = "IOException Trying Other Servers";
    string HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved";
    string HOST_NOT_RESOLVED = "Host is unresolved";
    private MyRandomFactory myRandomFactory;
    private static __gshared bool jcell_isOnline;
    static ref bool isOnline() { jclinit(); return jcell_isOnline; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_isOnline = true;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_XmlRpcAbeClient()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.client = NullXmlRpcHandler.NULL_XML_RPC_HANDLER;
    this.SEP = CommonLabels.getInstance().COLON_SEP;
    this.RESULT = CommonLabels.getInstance().RESULT_ ~ CommonSeps.getInstance().NEW_LINE;
    this.myRandomFactory = MyRandomFactory.getInstance();
}
    

    this(AbeClientInformationInterface clientInfo, string remoteMethod)
    {
        this.jfields_XmlRpcAbeClient();
        this.remoteMethod = remoteMethod;
        this.clientInfo = clientInfo;
        if (clientInfo.getNumberOfLicenseServers() > 1) {
            this.maxServers = clientInfo.getNumberOfLicenseServers() - 2;
            this.start = this.myRandomFactory.getAbsoluteNextInt(this.maxServers) + 1;
        } else if (clientInfo.getNumberOfLicenseServers() == 1) {
            this.maxServers = 0;
            this.start = 0;
        }
        this.isDone = false;
        this.server = this.start;
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.START_SERVER);
        stringBuffer.appendint(this.getServer());
        stringBuffer.append(this.SEP);
        stringBuffer.append(clientInfo.getLicenseServer(this.getServer()));
        this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.CONSTRUCTOR);
    }
    

    JObject get(JObject anyType)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    JObject tryAnother(JObject anyType)
    {
        if (getServer() < getMaxServers()) {
            this.setServer(getServer() + 1);
        } else {
            this.setServer(0);
        }
        if (getServer() != getStart() && !isIsDone()) {
            return jbox(this.get(anyType));
        } else {
            this.setIsDone(true);
        }
        throw jthrowable(new JException("Tried All Servers But Still Failed"));
    }
    

    AbeClientInformationInterface getClientInfo()
    {
        return this.clientInfo;
    }
    

    XmlRpcHandler getClient()
    {
        return this.client;
    }
    

    void setClient(XmlRpcClient client)
    {
        this.client = client;
    }
    

    int getServer()
    {
        return this.server;
    }
    

    void setServer(int server)
    {
        this.server = server;
    }
    

    int getStart()
    {
        return this.start;
    }
    

    void setStart(int start)
    {
        this.start = start;
    }
    

    int getMaxServers()
    {
        return this.maxServers;
    }
    

    void setMaxServers(int maxServers)
    {
        this.maxServers = maxServers;
    }
    

    bool isIsDone()
    {
        return this.isDone;
    }
    

    void setIsDone(bool isDone)
    {
        this.isDone = isDone;
    }
    

    string getRemoteMethod()
    {
        return this.remoteMethod;
    }
}

