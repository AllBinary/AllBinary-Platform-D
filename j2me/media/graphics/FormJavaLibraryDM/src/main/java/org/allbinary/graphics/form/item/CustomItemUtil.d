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
module org_allbinary_graphics_form_item_CustomItemUtil;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;

class CustomItemUtil : JObjectBase
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    ABCustomItem[] CUSTOM_ITEM_ARRAY;
    private static __gshared CustomItemUtil jcell_instance;
    private static ref CustomItemUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CustomItemUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomItemUtil()
{
    this.CUSTOM_ITEM_ARRAY = new ABCustomItem[](0);
}

this()
{
    this.jfields_CustomItemUtil();
}
    

    static CustomItemUtil getInstance()
    {
        return CustomItemUtil.instance;
    }
}

