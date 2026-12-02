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
module org_allbinary_layer_NullLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_layer_Layer;

class NullLayer : org_allbinary_layer_Layer.Layer
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Layer = org_allbinary_layer_Layer.Layer;
    private static __gshared NullLayer jcell_instance;
    private static ref NullLayer instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullLayer();
}
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "paint") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "paint").length > 0) alias paint = org_allbinary_layer_Layer.Layer.paint;
    

    static NullLayer getInstance()
    {
        return NullLayer.instance;
    }
    

    this()
    {
        super(0, 0);
    }
    

    override void paint(Graphics graphics)
    {
    }
}

