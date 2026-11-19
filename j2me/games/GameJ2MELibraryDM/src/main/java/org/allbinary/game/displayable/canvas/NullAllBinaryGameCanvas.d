/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_displayable_canvas_NullAllBinaryGameCanvas;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface;

class NullAllBinaryGameCanvas : JObjectBase, org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface.AllBinaryGameCanvasInterface
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryGameCanvasInterface = org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface.AllBinaryGameCanvasInterface;
    private static __gshared NullAllBinaryGameCanvas jcell_NULL_ALLBINARY_GAME_CANVAS;
    static ref NullAllBinaryGameCanvas NULL_ALLBINARY_GAME_CANVAS() { jclinit(); return jcell_NULL_ALLBINARY_GAME_CANVAS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_GAME_CANVAS = new NullAllBinaryGameCanvas();
}
    

    AllBinaryGameLayerManager getLayerManager()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void addCommand(Command cmd)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getHeight()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getWidth()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void removeCommand(Command cmd)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setCommandListener(CommandListener l)
    {
        throw jthrowable(new JRuntimeException());
    }
}

