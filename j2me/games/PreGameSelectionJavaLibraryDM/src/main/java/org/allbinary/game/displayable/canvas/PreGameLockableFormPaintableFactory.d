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
module org_allbinary_game_displayable_canvas_PreGameLockableFormPaintableFactory;

import jall;
static import org_allbinary_graphics_form_ItemPaintable;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_PaintableForm;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;
static import org_allbinary_game_displayable_canvas_PreGameLockablePaintable;

class PreGameLockableFormPaintableFactory : org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory
{
    alias ItemPaintable = org_allbinary_graphics_form_ItemPaintable.ItemPaintable;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    alias PreGameLockablePaintable = org_allbinary_game_displayable_canvas_PreGameLockablePaintable.PreGameLockablePaintable;
    private int lockedIndex;
    static if (__traits(hasMember, org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory, "getInstanceItemPaintable") && __traits(getOverloads, org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory, "getInstanceItemPaintable").length > 0) alias getInstanceItemPaintable = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory.getInstanceItemPaintable;
    

    this(int lockedIndex)
    {
        this.lockedIndex = lockedIndex;
    }
    

    override ItemPaintable getInstanceItemPaintable(PaintableForm paintableForm)
    {
        return new PreGameLockablePaintable(jcast!(ScrollCurrentSelectionForm)(paintableForm), this.lockedIndex);
    }
}

