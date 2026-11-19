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
module org_allbinary_business_user_role_BasicUserRoleFactory;

import jall;
static import org_allbinary_business_user_role_BasicUserRole;

class BasicUserRoleFactory : JObjectBase
{
    alias BasicUserRole = org_allbinary_business_user_role_BasicUserRole.BasicUserRole;
    private long INACTIVITYTIMEOUT = 360000000L;
    private long CUSTOMERTIMEOUT = 360000000L;
    private long CUSTOMERMAXSESSIONTIME = 360000000L;
    private long MAXSESSIONTIME = 360000000L;
    BasicUserRole INSTALLER;
    BasicUserRole ADMINISTRATOR;
    BasicUserRole CUSTOMER;
    BasicUserRole SUBSCRIBERCUSTOMER;
    BasicUserRole WHOLESALECUSTOMER;
    BasicUserRole STOREMANAGER;
    BasicUserRole PRODUCTMANAGER;
    BasicUserRole CUSTOMERMANAGER;
    BasicUserRole PAYMENTMANAGER;
    BasicUserRole ORDERMANAGER;
    BasicUserRole WEBMANAGER;
    BasicUserRole REVIEWER;
    BasicUserRole SHIPPING;
    BasicUserRole ADJUSTER;
    BasicUserRole WORKFLOWEDITOR;
    BasicUserRole WIZARD;
    BasicUserRole VIEWEDITOR;
    private static __gshared BasicUserRoleFactory jcell_instance;
    private static ref BasicUserRoleFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicUserRoleFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicUserRoleFactory()
{
    this.INSTALLER = new BasicUserRole("Installer", 16, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ADMINISTRATOR = new BasicUserRole("Administrator", 0, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.CUSTOMER = new BasicUserRole("CustomerUser", "Customer User", 1, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.SUBSCRIBERCUSTOMER = new BasicUserRole("SubscriberUser", "Subscriber User", 2, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.WHOLESALECUSTOMER = new BasicUserRole("WholesaleUser", "Wholesale User", 3, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.STOREMANAGER = new BasicUserRole("StoreManager", "Store Manager", 4, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.PRODUCTMANAGER = new BasicUserRole("ProductManager", "Product Manager", 5, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.CUSTOMERMANAGER = new BasicUserRole("UserManager", "User Manager", 6, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.PAYMENTMANAGER = new BasicUserRole("PaymentManager", "Payment Manager", 7, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ORDERMANAGER = new BasicUserRole("OrderManager", "Order Manager", 8, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WEBMANAGER = new BasicUserRole("WebManager", "Web Manager", 9, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.REVIEWER = new BasicUserRole("Reviewer", 10, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.SHIPPING = new BasicUserRole("Shipping", 11, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ADJUSTER = new BasicUserRole("Adjuster", 12, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WORKFLOWEDITOR = new BasicUserRole("WorkFlowEditor", "WorkFlow Editor", 13, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WIZARD = new BasicUserRole("WizardUser", "Wizard User", 14, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.VIEWEDITOR = new BasicUserRole("ViewEditor", "View Editor", 15, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
}

this()
{
    this.jfields_BasicUserRoleFactory();
}
    

    static BasicUserRoleFactory getInstance()
    {
        return BasicUserRoleFactory.instance;
    }
}

