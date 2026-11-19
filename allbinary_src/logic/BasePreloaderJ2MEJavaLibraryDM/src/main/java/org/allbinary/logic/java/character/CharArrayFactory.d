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
module org_allbinary_logic_java_character_CharArrayFactory;

import jall;

class CharArrayFactory : JObjectBase
{
    private wchar[] zeroCharArray;
    private static __gshared CharArrayFactory jcell_instance;
    private static ref CharArrayFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CharArrayFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CharArrayFactory()
{
    this.zeroCharArray = jnewArray!(wchar[])(0);
}

this()
{
    this.jfields_CharArrayFactory();
}
    

    static CharArrayFactory getInstance()
    {
        return CharArrayFactory.instance;
    }
    

    wchar[] getZeroCharArray()
    {
        return this.zeroCharArray;
    }
}

