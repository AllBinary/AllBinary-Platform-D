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
module org_allbinary_game_displayable_canvas_NullWaitGameRunnable;

import jall;
static import org_allbinary_game_displayable_canvas_GameRunnable;

class NullWaitGameRunnable : org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable
{
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    private static __gshared GameRunnable jcell_instance;
    private static ref GameRunnable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullWaitGameRunnable();
}
    

    static GameRunnable getInstance()
    {
        return NullWaitGameRunnable.instance;
    }
}

