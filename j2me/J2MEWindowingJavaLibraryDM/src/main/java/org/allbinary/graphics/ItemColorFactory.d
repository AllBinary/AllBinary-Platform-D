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
module org_allbinary_graphics_ItemColorFactory;

import jall;

class ItemColorFactory : JObjectBase
{
    int INVERT_PAINT;
    int PAINT;
    int TEXT_FIELD_NO_FOCUS = 0x7F7F7F;
    private static __gshared ItemColorFactory jcell_instance;
    private static ref ItemColorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ItemColorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ItemColorFactory()
{
    this.INVERT_PAINT = cast(int) 0xFF000000;
    this.PAINT = cast(int) 0xFFe07718;
}

this()
{
    this.jfields_ItemColorFactory();
}
    

    static ItemColorFactory getInstance()
    {
        return ItemColorFactory.instance;
    }
}

