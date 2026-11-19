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
module org_allbinary_business_user_role_AdminRoleFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_business_user_role_BasicUserRoleFactory;

class AdminRoleFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicUserRoleFactory = org_allbinary_business_user_role_BasicUserRoleFactory.BasicUserRoleFactory;
    private BasicArrayList adminRoles;
    private BasicArrayList storeAdminRoles;
    private BasicArrayList storeManagementRoles;
    private BasicArrayList productManagementRoles;
    private BasicArrayList reviewManagementRoles;
    private BasicArrayList customerManagementRoles;
    private BasicArrayList workflowManagementRoles;
    private BasicArrayList orderManagementRoles;
    private BasicArrayList adjusterManagementRoles;
    private BasicArrayList shippingManagementRoles;
    private BasicArrayList webManagementRoles;
    private static __gshared AdminRoleFactory jcell_instance;
    private static ref AdminRoleFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AdminRoleFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AdminRoleFactory()
{
    this.adminRoles = new BasicArrayListD();
    this.storeAdminRoles = new BasicArrayListD();
    this.storeManagementRoles = new BasicArrayListD();
    this.productManagementRoles = new BasicArrayListD();
    this.reviewManagementRoles = new BasicArrayListD();
    this.customerManagementRoles = new BasicArrayListD();
    this.workflowManagementRoles = new BasicArrayListD();
    this.orderManagementRoles = new BasicArrayListD();
    this.adjusterManagementRoles = new BasicArrayListD();
    this.shippingManagementRoles = new BasicArrayListD();
    this.webManagementRoles = new BasicArrayListD();
}
    

    static AdminRoleFactory getInstance()
    {
        return AdminRoleFactory.instance;
    }
    

    this()
    {
        this.jfields_AdminRoleFactory();
        BasicUserRoleFactory basicUserRoleFactory = BasicUserRoleFactory.getInstance();
        this.adminRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.CUSTOMERMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.ADJUSTER);
        this.storeManagementRoles.add(basicUserRoleFactory.PRODUCTMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.REVIEWER);
        this.storeManagementRoles.add(basicUserRoleFactory.SHIPPING);
        this.productManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.productManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.productManagementRoles.add(basicUserRoleFactory.PRODUCTMANAGER);
        this.reviewManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.reviewManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.reviewManagementRoles.add(basicUserRoleFactory.REVIEWER);
        this.customerManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.customerManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.customerManagementRoles.add(basicUserRoleFactory.CUSTOMERMANAGER);
        this.workflowManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.workflowManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.workflowManagementRoles.add(basicUserRoleFactory.WORKFLOWEDITOR);
        this.orderManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.orderManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.adjusterManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add(basicUserRoleFactory.ADJUSTER);
        this.shippingManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.shippingManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.shippingManagementRoles.add(basicUserRoleFactory.SHIPPING);
        this.webManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.webManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.webManagementRoles.add(basicUserRoleFactory.WEBMANAGER);
        this.webManagementRoles.add(basicUserRoleFactory.WORKFLOWEDITOR);
        this.webManagementRoles.add(basicUserRoleFactory.VIEWEDITOR);
    }
    

    BasicArrayList getProductManagementRoles()
    {
        return this.productManagementRoles;
    }
    

    BasicArrayList getAdminRoles()
    {
        return this.adminRoles;
    }
    

    BasicArrayList getStoreAdminRoles()
    {
        return this.storeAdminRoles;
    }
    

    BasicArrayList getStoreManagementRoles()
    {
        return this.storeManagementRoles;
    }
    

    BasicArrayList getReviewManagementRoles()
    {
        return this.reviewManagementRoles;
    }
    

    BasicArrayList getCustomerManagementRoles()
    {
        return this.customerManagementRoles;
    }
    

    BasicArrayList getWorkflowManagementRoles()
    {
        return this.workflowManagementRoles;
    }
    

    BasicArrayList getWebManagementRoles()
    {
        return this.webManagementRoles;
    }
    

    BasicArrayList getShippingManagementRoles()
    {
        return this.shippingManagementRoles;
    }
    

    BasicArrayList getAdjusterManagementRoles()
    {
        return this.adjusterManagementRoles;
    }
    

    BasicArrayList getOrderManagementRoles()
    {
        return this.orderManagementRoles;
    }
}

