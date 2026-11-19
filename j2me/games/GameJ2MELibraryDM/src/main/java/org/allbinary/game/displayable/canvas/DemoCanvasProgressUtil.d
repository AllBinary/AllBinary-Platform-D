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
module org_allbinary_game_displayable_canvas_DemoCanvasProgressUtil;

import jall;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_paint_PaintableComposite;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_game_displayable_canvas_DemoCanvas;

class DemoCanvasProgressUtil : JObjectBase
{
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias PaintableComposite = org_allbinary_graphics_paint_PaintableComposite.PaintableComposite;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    

    static void showProgress(DemoCanvas demoCanvas)
    {
        DemoCanvasProgressUtil.showProgressOptionallyInTheBackground(demoCanvas, false);
    }
    

    static void showProgressOptionallyInTheBackground(DemoCanvas demoCanvas, bool background)
    {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.startBackground(background);
        PaintableInterface[] paintableArray = new PaintableInterface[](2);
        paintableArray[0] = progressCanvas;
        paintableArray[1] = demoCanvas.getDefaultPaintableInterface();
        demoCanvas.setDefaultPaintableInterface(new PaintableComposite(paintableArray));
        demoCanvas.setPaintableInterface(demoCanvas.getDefaultPaintableInterface());
    }
}

