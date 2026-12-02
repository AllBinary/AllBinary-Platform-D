/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_RTSLayerInfoPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_graphics_paint_NullInitUpdatePaintable;
static import org_allbinary_game_layer_SelectionHudPaintable;

class RTSLayerInfoPaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias NullInitUpdatePaintable = org_allbinary_graphics_paint_NullInitUpdatePaintable.NullInitUpdatePaintable;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    private InitUpdatePaintable initUpdatePaintable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerInfoPaintable()
{
    this.initUpdatePaintable = NullInitUpdatePaintable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    

    this()
    {
        this.jfields_RTSLayerInfoPaintable();
    }
    

    override void update()
    {
        this.initUpdatePaintable.update();
    }
    

    override void paint(Graphics graphics)
    {
        this.initUpdatePaintable.paint(graphics);
    }
    

    void updateRTSLayerInfoInit(InitUpdatePaintable hudPaintable)
    {
        this.initUpdatePaintable = hudPaintable;
    }
    

    void updateRTSLayerInfoSelection(SelectionHudPaintable hudPaintable)
    {
        hudPaintable.updateSelectionInfo();
        this.initUpdatePaintable = hudPaintable;
    }
}

