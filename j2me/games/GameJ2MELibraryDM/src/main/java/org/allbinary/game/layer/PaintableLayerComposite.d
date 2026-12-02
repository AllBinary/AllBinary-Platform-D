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
module org_allbinary_game_layer_PaintableLayerComposite;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_Layer;

class PaintableLayerComposite : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias Layer = org_allbinary_layer_Layer.Layer;
    private Layer[] paintableArray;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paintThreed") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paintThreed").length > 0) alias paintThreed = org_allbinary_graphics_paint_Paintable.Paintable.paintThreed;
    

    this(Layer[] paintableArray)
    {
        this.paintableArray = paintableArray;
    }
    

    override void paint(Graphics graphics)
    {
        for (int index = cast(int) this.paintableArray.length; --index >= 0; ) {
            this.paintableArray[index].paint(graphics);
        }
    }
    

    override void paintThreed(Graphics graphics)
    {
        PaintableInterface paintableInterface;
        for (int index = cast(int) this.paintableArray.length; --index >= 0; ) {
            paintableInterface = jcast!(PaintableInterface)(this.paintableArray[index]);
            paintableInterface.paintThreed(graphics);
        }
    }
}

