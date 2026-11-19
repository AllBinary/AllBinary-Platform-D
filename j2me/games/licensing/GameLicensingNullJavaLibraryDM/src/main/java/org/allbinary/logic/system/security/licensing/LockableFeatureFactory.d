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
module org_allbinary_logic_system_security_licensing_LockableFeatureFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class LockableFeatureFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private BasicArrayList list;
    private static __gshared LockableFeatureFactory jcell_instance;
    private static ref LockableFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LockableFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LockableFeatureFactory()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_LockableFeatureFactory();
}
    

    static LockableFeatureFactory getInstance()
    {
        return LockableFeatureFactory.instance;
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

