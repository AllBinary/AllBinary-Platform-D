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
module org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_graphics_canvas_transition_progress_LazyProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;

class ProgressCanvasFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LazyProgressCanvas = org_allbinary_graphics_canvas_transition_progress_LazyProgressCanvas.LazyProgressCanvas;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    private static __gshared JObject jcell_PROGRESS_FORM_SCREEN;
    private static ref JObject PROGRESS_FORM_SCREEN() { jclinit(); return jcell_PROGRESS_FORM_SCREEN; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_PROGRESS_FORM_SCREEN = NullUtil.getInstance().NULL_OBJECT;
}
    

    static ProgressCanvas getInstance()
    {
        if (ProgressCanvasFactory.PROGRESS_FORM_SCREEN is NullUtil.getInstance().NULL_OBJECT) {
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = new LazyProgressCanvas(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(ProgressCanvas)(ProgressCanvasFactory.PROGRESS_FORM_SCREEN);
    }
    

    static PaintableInterface getLazyInstance()
    {
        return ProgressCanvasFactory.getInstance();
    }
}

