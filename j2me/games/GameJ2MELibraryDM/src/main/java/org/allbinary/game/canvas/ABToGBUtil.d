/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_canvas_ABToGBUtil;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_NullCanvas;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;

class ABToGBUtil : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    Canvas abCanvas;
    AllBinaryGameLayerManager allBinaryGameLayerManager;
    private static __gshared ABToGBUtil jcell_instance;
    private static ref ABToGBUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ABToGBUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ABToGBUtil()
{
    this.abCanvas = NullCanvas.NULL_CANVAS;
    this.allBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance();
}

this()
{
    this.jfields_ABToGBUtil();
}
    

    static ABToGBUtil getInstance()
    {
        return ABToGBUtil.instance;
    }
}

