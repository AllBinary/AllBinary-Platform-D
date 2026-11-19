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
module org_allbinary_game_displayable_canvas_GameRunnable;

import jall;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;

class GameRunnable : JObjectBase, Runnable
{
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    int WAIT = 240;
    int FAST = 60;
    long waitInMillis;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameRunnable()
{
    this.waitInMillis = cast(long) (this.WAIT);
}
    

    this()
    {
        this.jfields_GameRunnable();
    }
    

    void run()
    {
        DisplayInfoSingleton.getInstance().process();
    }
    

    void processLoopSleep()
    {
        Thread.sleep(this.waitInMillis);
    }
}

