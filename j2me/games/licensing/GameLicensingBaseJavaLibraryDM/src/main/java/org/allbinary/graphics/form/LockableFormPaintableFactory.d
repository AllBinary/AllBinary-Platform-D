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
module org_allbinary_graphics_form_LockableFormPaintableFactory;

import jall;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_LockablePaintable;
static import org_allbinary_graphics_form_ItemPaintable;
static import org_allbinary_graphics_form_PaintableForm;

class LockableFormPaintableFactory : org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory
{
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias LockablePaintable = org_allbinary_graphics_form_LockablePaintable.LockablePaintable;
    alias ItemPaintable = org_allbinary_graphics_form_ItemPaintable.ItemPaintable;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    private int lockedIndex;
    static if (__traits(hasMember, org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory, "getInstanceItemPaintable") && __traits(getOverloads, org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory, "getInstanceItemPaintable").length > 0) alias getInstanceItemPaintable = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory.getInstanceItemPaintable;
    

    this(int lockedIndex)
    {
        this.lockedIndex = lockedIndex;
    }
    

    override ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm)
    {
        return new LockablePaintable(this.lockedIndex);
    }
}

