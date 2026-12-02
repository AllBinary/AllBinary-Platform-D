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
module org_allbinary_graphics_form_MultipleScrollSelectionFormRectPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm;

class MultipleScrollSelectionFormRectPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias MultipleScrollSelectionHorizontalForm = org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm.MultipleScrollSelectionHorizontalForm;
    private MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(MultipleScrollSelectionHorizontalForm multipleScrollSelectionForm)
    {
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
    }
    

    override void paint(Graphics graphics)
    {
        this.multipleScrollSelectionForm.fillRect(graphics);
    }
}

