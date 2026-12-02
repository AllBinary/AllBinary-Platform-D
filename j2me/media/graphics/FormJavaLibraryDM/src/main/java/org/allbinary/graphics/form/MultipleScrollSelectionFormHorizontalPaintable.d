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
module org_allbinary_graphics_form_MultipleScrollSelectionFormHorizontalPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_ItemIndexPaintable;
static import org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm;

class MultipleScrollSelectionFormHorizontalPaintable : org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ItemIndexPaintable = org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable;
    alias MultipleScrollSelectionHorizontalForm = org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm.MultipleScrollSelectionHorizontalForm;
    private MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm;
    static if (__traits(hasMember, org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable, "paint").length > 0) alias paint = org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable.paint;
    

    this(MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm)
    {
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
    }
    

    override int paint(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
    {
        return this.multipleScrollSelectionForm.paintHorizontal(graphics, index, item, dx, dy);
    }
}

