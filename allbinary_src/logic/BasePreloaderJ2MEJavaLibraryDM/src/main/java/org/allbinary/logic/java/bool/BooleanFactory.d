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
module org_allbinary_logic_java_bool_BooleanFactory;

import jall;

class BooleanFactory : JObjectBase
{
    Boolean TRUE;
    Boolean FALSE;
    string TRUE_STRING;
    string FALSE_STRING;
    string YES = "yes";
    string NO = "no";
    private static __gshared BooleanFactory jcell_instance;
    private static ref BooleanFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BooleanFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BooleanFactory()
{
    this.TRUE = new Boolean(true);
    this.FALSE = new Boolean(false);
    this.TRUE_STRING = jstr(this.TRUE);
    this.FALSE_STRING = jstr(this.FALSE);
}

this()
{
    this.jfields_BooleanFactory();
}
    

    static BooleanFactory getInstance()
    {
        return BooleanFactory.instance;
    }
    

    string toStringb(bool bool_)
    {
        if (bool_) {
            return this.TRUE_STRING;
        } else {
            return this.FALSE_STRING;
        }
        return null;
    }
}

