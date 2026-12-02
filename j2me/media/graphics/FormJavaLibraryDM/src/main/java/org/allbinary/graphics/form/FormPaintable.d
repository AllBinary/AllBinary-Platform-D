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
module org_allbinary_graphics_form_FormPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_form_PaintableForm;

class FormPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    private PaintableForm form;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(PaintableForm form)
    {
        this.form = form;
    }
    

    override void paint(Graphics graphics)
    {
        this.form.paint(graphics);
    }
    

    PaintableForm getForm()
    {
        return this.form;
    }
}

