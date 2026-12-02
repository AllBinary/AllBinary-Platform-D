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
module org_allbinary_game_displayable_canvas_PreGameScrollSelectionForm;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;

class PreGameScrollSelectionForm : org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "init_") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "init_").length > 0) alias init_ = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.init_;
    

    this(string title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor);
    }
    

    void init_(Rectangle rectangle)
    {
        super.init_(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM);
    }
}

