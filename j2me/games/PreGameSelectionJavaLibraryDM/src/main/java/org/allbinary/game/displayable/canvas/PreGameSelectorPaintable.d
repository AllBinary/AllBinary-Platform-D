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
module org_allbinary_game_displayable_canvas_PreGameSelectorPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_draw_CanvasDrawLineString;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_game_displayable_canvas_PreGameScrollSelectionForm;

class PreGameSelectorPaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias CanvasDrawLineString = org_allbinary_graphics_draw_CanvasDrawLineString.CanvasDrawLineString;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias PreGameScrollSelectionForm = org_allbinary_game_displayable_canvas_PreGameScrollSelectionForm.PreGameScrollSelectionForm;
    private string title;
    private CanvasDrawLineString canvasDrawLineString;
    private PreGameScrollSelectionForm preGameScrollSelectionForm;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    

    this(string title, PreGameScrollSelectionForm preGameScrollSelectionForm)
    {
        this.title = title;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = new CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
        this.preGameScrollSelectionForm = preGameScrollSelectionForm;
    }
    

    override void update()
    {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = new CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
    }
    

    override void paint(Graphics graphics)
    {
        graphics.setColor(BasicColorFactory.getInstance().WHITE.intValue());
        this.canvasDrawLineString.paint(graphics, title, 0);
        this.getPreGameSelectionForm().paint(graphics);
    }
    

    PreGameScrollSelectionForm getPreGameSelectionForm()
    {
        return this.preGameScrollSelectionForm;
    }
}

