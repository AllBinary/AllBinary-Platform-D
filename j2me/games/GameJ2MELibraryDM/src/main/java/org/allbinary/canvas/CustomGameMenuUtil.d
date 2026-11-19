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
module org_allbinary_canvas_CustomGameMenuUtil;

import jall;
static import org_allbinary_AppletUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_graphics_displayable_MyCanvas;

class CustomGameMenuUtil : JObjectBase
{
    alias AppletUtil = org_allbinary_AppletUtil.AppletUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    

    static void add(MyCanvas canvas)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        if (AppletUtil.isAppletLoader(canvas)) {
        } else if (J2MEUtil.isHTML()) {
        } else {
            canvas.addCommand(gameCommandsFactory.EXIT_COMMAND);
        }
    }
}

