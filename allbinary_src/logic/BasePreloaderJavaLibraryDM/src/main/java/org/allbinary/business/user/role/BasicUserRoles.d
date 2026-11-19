/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_business_user_role_BasicUserRoles;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_business_user_role_BasicUserRole;

class BasicUserRoles : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicUserRole = org_allbinary_business_user_role_BasicUserRole.BasicUserRole;
    BasicArrayList roleVector;
    private static __gshared BasicUserRoles jcell_instance;
    private static ref BasicUserRoles instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicUserRoles();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicUserRoles()
{
    this.roleVector = new BasicArrayListD();
}

this()
{
    this.jfields_BasicUserRoles();
}
    

    static BasicUserRoles getInstance()
    {
        return BasicUserRoles.instance;
    }
    

    BasicUserRole getRole(string role)
    {
        BasicArrayList roleVector = this.getAll();
        int size = roleVector.size();
        for (int index = 0; index < size; index++) {
            BasicUserRole userRole = jcast!(BasicUserRole)(roleVector.get(index));
            if (jstring_compareTo(role, jstr(userRole)) == 0) {
                return userRole;
            }
        }
        throw jthrowable(new JException("Unable to get role - Unknown Role"));
    }
    

    BasicArrayList getAll()
    {
        return this.roleVector;
    }
}

