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
module org_allbinary_graphics_form_ItemPaintableFactory;

import jall;
static import org_allbinary_graphics_form_ItemPaintable;
static import org_allbinary_graphics_form_PaintableForm;

class ItemPaintableFactory : org_allbinary_graphics_form_ItemPaintable.ItemPaintable
{
    alias ItemPaintable = org_allbinary_graphics_form_ItemPaintable.ItemPaintable;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    private static __gshared ItemPaintableFactory jcell_instance;
    private static ref ItemPaintableFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ItemPaintableFactory();
}
    

    static ItemPaintableFactory getInstance()
    {
        return ItemPaintableFactory.instance;
    }
    

    ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm)
    {
        return ItemPaintableFactory.instance;
    }
}

