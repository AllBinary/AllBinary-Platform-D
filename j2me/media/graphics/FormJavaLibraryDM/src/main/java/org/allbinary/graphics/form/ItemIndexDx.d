/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_graphics_form_ItemIndexDx;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;

class ItemIndexDx : JObjectBase
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    private static __gshared ItemIndexDx jcell_instance;
    private static ref ItemIndexDx instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ItemIndexDx();
}
    

    static ItemIndexDx getInstance()
    {
        return ItemIndexDx.instance;
    }
    

    int getDx(int index, ABCustomItem item, int dx, int dy)
    {
        return 0;
    }
}

