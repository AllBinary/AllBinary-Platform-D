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
module org_allbinary_business_user_role_StoreRoleFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_business_user_role_BasicUserRoleFactory;

class StoreRoleFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicUserRoleFactory = org_allbinary_business_user_role_BasicUserRoleFactory.BasicUserRoleFactory;
    private BasicArrayList roles;
    private BasicArrayList subscriberRoles;
    private BasicArrayList wholesaleRoles;
    private static __gshared StoreRoleFactory jcell_instance;
    private static ref StoreRoleFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new StoreRoleFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StoreRoleFactory()
{
    this.roles = new BasicArrayListD();
    this.subscriberRoles = new BasicArrayListD();
    this.wholesaleRoles = new BasicArrayListD();
}
    

    static StoreRoleFactory getInstance()
    {
        return StoreRoleFactory.instance;
    }
    

    this()
    {
        this.jfields_StoreRoleFactory();
        BasicUserRoleFactory basicUserRoleFactory = BasicUserRoleFactory.getInstance();
        this.roles.add(basicUserRoleFactory.CUSTOMER);
        this.roles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.roles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
        this.subscriberRoles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.wholesaleRoles.add(basicUserRoleFactory.WHOLESALECUSTOMER);
    }
    

    BasicArrayList getRoles()
    {
        return this.roles;
    }
    

    BasicArrayList getSubscriberRoles()
    {
        return this.subscriberRoles;
    }
    

    BasicArrayList getWholesaleRoles()
    {
        return this.wholesaleRoles;
    }
}

