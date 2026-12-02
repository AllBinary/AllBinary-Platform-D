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
module org_allbinary_business_user_role_BasicUserRole;

import jall;
static import java_io_Serializable;
static import org_allbinary_business_user_role_BasicUserRoles;

class BasicUserRole : JObjectBase, java_io_Serializable.Serializable
{
    alias Serializable = java_io_Serializable.Serializable;
    alias BasicUserRoles = org_allbinary_business_user_role_BasicUserRoles.BasicUserRoles;
    private int m_int_RoleId;
    private string role;
    private string displayValue;
    private long sessionTimeout;
    private long sessionInactivityTimeout;
    static if (__traits(hasMember, JObjectBase, "equals") && __traits(getOverloads, JObjectBase, "equals").length > 0) alias equals = JObjectBase.equals;
    

    this(string aRole, int a_int_RoleId, long aSessionTimeout, long aSessionInactivityTimeout)
    {
        this(aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout);
    }
    

    this(string aRole, string aDisplayValue, int a_int_RoleId, long aSessionTimeout, long aSessionInactivityTimeout)
    {
        this.m_int_RoleId = a_int_RoleId;
        this.role = aRole;
        this.displayValue = aDisplayValue;
        this.sessionTimeout = aSessionTimeout;
        this.sessionInactivityTimeout = aSessionInactivityTimeout;
        BasicUserRoles.getInstance().roleVector.add(this);
    }
    

    private int getRoleId()
    {
        return this.m_int_RoleId;
    }
    

    string getRole()
    {
        return this.role;
    }
    

    long getSessionTimeout()
    {
        return this.sessionTimeout;
    }
    

    long getSessionInactivityTimeout()
    {
        return this.sessionInactivityTimeout;
    }
    

    bool equals(BasicUserRole basicUserRole)
    {
        if (this.getRoleId() == basicUserRole.getRoleId()) {
            return true;
        }
        return false;
    }
    

    override string toString()
    {
        return this.getRole();
    }
}

