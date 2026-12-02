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
module org_allbinary_graphics_form_TempHorizontalItemIndexDx;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_ItemIndexDx;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;

class TempHorizontalItemIndexDx : org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ItemIndexDx = org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    private ScrollCurrentSelectionForm scrollCurrentSelectionForm;
    static if (__traits(hasMember, org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx, "getDx") && __traits(getOverloads, org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx, "getDx").length > 0) alias getDx = org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx.getDx;
    

    this(ScrollCurrentSelectionForm scrollCurrentSelectionForm)
    {
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
    }
    

    override int getDx(int index, ABCustomItem item, int dx, int dy)
    {
        return this.scrollCurrentSelectionForm.getXTempHorizontalForm(index, item, dx, dy);
    }
}

