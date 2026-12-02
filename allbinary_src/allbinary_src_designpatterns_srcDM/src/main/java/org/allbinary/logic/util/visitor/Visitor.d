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
module org_allbinary_logic_util_visitor_Visitor;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_util_visitor_VisitorInterface;

class Visitor : JObjectBase, org_allbinary_logic_util_visitor_VisitorInterface.VisitorInterface
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias VisitorInterface = org_allbinary_logic_util_visitor_VisitorInterface.VisitorInterface;
    NullUtil nullUtil;
    private static __gshared Visitor jcell_instance;
    private static ref Visitor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new Visitor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Visitor()
{
    this.nullUtil = NullUtil.getInstance();
}

this()
{
    this.jfields_Visitor();
}
    

    JObject visit(JObject anyType)
    {
        return jboxAny(this.nullUtil.NULL_OBJECT);
    }
    

    static Visitor getInstance()
    {
        return Visitor.instance;
    }
}

