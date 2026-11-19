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
module org_allbinary_game_input_GameKeyUtil;

import jall;
static import javax_microedition_lcdui_Canvas;

class GameKeyUtil : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    private static __gshared GameKeyUtil jcell_instance;
    private static ref GameKeyUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameKeyUtil();
}
    

    bool isDirectionKey(int key)
    {
        if (key == Canvas.UP || key == Canvas.DOWN || key == Canvas.LEFT || key == Canvas.RIGHT) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    static GameKeyUtil getInstance()
    {
        return GameKeyUtil.instance;
    }
}

