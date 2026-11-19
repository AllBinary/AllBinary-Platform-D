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
module org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;

import jall;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;

class GameTickDisplayInfoSingleton : JObjectBase
{
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    private DisplayInfoSingleton displayInfoSingleton;
    private int lastWidth;
    private int lastHeight;
    private int lastHalfWidth;
    private int lastHalfHeight;
    private static __gshared GameTickDisplayInfoSingleton jcell_instance;
    private static ref GameTickDisplayInfoSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameTickDisplayInfoSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameTickDisplayInfoSingleton()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.lastWidth = this.displayInfoSingleton.getLastWidth();
    this.lastHeight = this.displayInfoSingleton.getLastHeight();
    this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
    this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
}

this()
{
    this.jfields_GameTickDisplayInfoSingleton();
}
    

    static GameTickDisplayInfoSingleton getInstance()
    {
        return GameTickDisplayInfoSingleton.instance;
    }
    

    void update()
    {
        this.lastWidth = this.displayInfoSingleton.getLastWidth();
        this.lastHeight = this.displayInfoSingleton.getLastHeight();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
    }
    

    int getLastWidth()
    {
        return this.lastWidth;
    }
    

    int getLastHeight()
    {
        return this.lastHeight;
    }
    

    int getLastHalfWidth()
    {
        return this.lastHalfWidth;
    }
    

    int getLastHalfHeight()
    {
        return this.lastHalfHeight;
    }
}

