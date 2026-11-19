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
module org_allbinary_android_AndroidInfoFactory;

import jall;

class AndroidInfoFactory : JObjectBase
{
    private int version_ = 8;
    private static __gshared AndroidInfoFactory jcell_instance;
    private static ref AndroidInfoFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AndroidInfoFactory();
}
    

    static AndroidInfoFactory getInstance()
    {
        return AndroidInfoFactory.instance;
    }
    

    int getVersion()
    {
        return this.version_;
    }
}

