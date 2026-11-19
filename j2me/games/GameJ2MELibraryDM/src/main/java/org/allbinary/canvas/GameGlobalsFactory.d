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
module org_allbinary_canvas_GameGlobalsFactory;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;

class GameGlobalsFactory : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    bool newCanvas = true;
    long newDisplaybleTime;
    GPoint point;
    private static __gshared GameGlobalsFactory jcell_instance;
    private static ref GameGlobalsFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameGlobalsFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameGlobalsFactory()
{
    this.newDisplaybleTime = cast(long) (Integer.MIN_VALUE);
    this.point = PointFactory.getInstance().ZERO_ZERO;
}

this()
{
    this.jfields_GameGlobalsFactory();
}
    

    static GameGlobalsFactory getInstance()
    {
        return GameGlobalsFactory.instance;
    }
}

