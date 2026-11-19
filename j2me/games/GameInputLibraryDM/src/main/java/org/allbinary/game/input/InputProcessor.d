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
module org_allbinary_game_input_InputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameInputStrings;

class InputProcessor : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    GameInputStrings gameInputStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputProcessor()
{
    this.gameInputStrings = GameInputStrings.getInstance();
}

this()
{
    this.jfields_InputProcessor();
}
    

    void keyPressedByDevice(int keyCode, int deviceId)
    {
    }
    

    void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
    {
    }
}

