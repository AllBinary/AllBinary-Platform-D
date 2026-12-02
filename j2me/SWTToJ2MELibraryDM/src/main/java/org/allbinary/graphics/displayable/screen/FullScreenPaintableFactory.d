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
module org_allbinary_graphics_displayable_screen_FullScreenPaintableFactory;

import jall;
static import org_allbinary_game_paint_FullScreenPaintable;
static import org_allbinary_graphics_paint_Paintable;

class FullScreenPaintableFactory : JObjectBase
{
    alias FullScreenPaintable = org_allbinary_game_paint_FullScreenPaintable.FullScreenPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    Paintable paintable;
    private static __gshared FullScreenPaintableFactory jcell_instance;
    private static ref FullScreenPaintableFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FullScreenPaintableFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FullScreenPaintableFactory()
{
    this.paintable = FullScreenPaintable.getInstance();
}

this()
{
    this.jfields_FullScreenPaintableFactory();
}
    

    static FullScreenPaintableFactory getInstance()
    {
        return FullScreenPaintableFactory.instance;
    }
}

