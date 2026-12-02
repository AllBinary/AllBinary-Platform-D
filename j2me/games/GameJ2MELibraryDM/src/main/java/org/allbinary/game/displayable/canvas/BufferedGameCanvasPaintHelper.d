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
module org_allbinary_game_displayable_canvas_BufferedGameCanvasPaintHelper;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullCanvas;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_paint_ProcessPaintable;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class BufferedGameCanvasPaintHelper : org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias ProcessPaintable = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private Canvas gameCanvas;
    private Image[] offScreenImage;
    private Image previousImage;
    private CircularIndexUtil circularIndexUtil;
    private CircularIndexUtil drawCircularIndexUtil;
    private int anchor;
    enum int MAX_IMAGES = 4;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BufferedGameCanvasPaintHelper()
{
    this.gameCanvas = NullCanvas.NULL_CANVAS;
    this.offScreenImage = new Image[](BufferedGameCanvasPaintHelper.MAX_IMAGES);
    this.previousImage = NullImage.NULL_IMAGE;
    this.circularIndexUtil = CircularIndexUtil.createInstance(BufferedGameCanvasPaintHelper.MAX_IMAGES);
    this.drawCircularIndexUtil = CircularIndexUtil.createInstanceAt(BufferedGameCanvasPaintHelper.MAX_IMAGES - 1, BufferedGameCanvasPaintHelper.MAX_IMAGES);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process") && __traits(getOverloads, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process").length > 0) alias process = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable.process;
    static if (__traits(hasMember, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable.paint;
    

    this(AllBinaryGameCanvas gameCanvas)
    {
        this.jfields_BufferedGameCanvasPaintHelper();
        throw jthrowable(new JException("No Longer Used"));
    }
    

    override void process()
    {
        MyCanvas myCanvas = (jcast!(MyCanvas)(this.gameCanvas));
        myCanvas.draw(this.offScreenImage[this.circularIndexUtil.getIndex()].getGraphics());
        this.circularIndexUtil.next();
        this.drawCircularIndexUtil.next();
    }
    

    override void paint(Graphics graphics)
    {
        this.previousImage = this.offScreenImage[this.drawCircularIndexUtil.getIndex()];
        graphics.drawImage(this.previousImage, 0, 0, this.anchor);
    }
}

