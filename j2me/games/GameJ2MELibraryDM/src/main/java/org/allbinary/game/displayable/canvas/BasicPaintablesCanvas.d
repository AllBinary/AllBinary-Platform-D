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
module org_allbinary_game_displayable_canvas_BasicPaintablesCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_paint_ColorFillBasePaintable;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;

class BasicPaintablesCanvas : org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    private Paintable[] paintableArray;
    private ColorFillBasePaintable colorFillPaintable;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint").length > 0) alias paint = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.paint;
    

    this(CommandListener cmdListener, string name, AllBinaryGameLayerManager allBinaryGameLayerManager, Paintable[] paintableArray)
    {
        super(cmdListener, name, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        this.paintableArray = paintableArray;
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance_jstatic().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
    }
    

    override void paint(Graphics graphics)
    {
        this.colorFillPaintable.paint(graphics);
        graphics.setColor(this.foregroundColor);
        for (int index = cast(int) this.paintableArray.length - 1; index >= 0; index--) {
            this.paintableArray[index].paint(graphics);
        }
        super.paint(graphics);
    }
}

