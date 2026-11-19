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
module org_allbinary_game_displayable_canvas_NullDemoPaintable;

import jall;
static import org_allbinary_game_displayable_canvas_DemoPaintableInterface;

class NullDemoPaintable : JObjectBase, org_allbinary_game_displayable_canvas_DemoPaintableInterface.DemoPaintableInterface
{
    alias DemoPaintableInterface = org_allbinary_game_displayable_canvas_DemoPaintableInterface.DemoPaintableInterface;
    private static __gshared NullDemoPaintable jcell_NULL_DEMO_PAINTABLE;
    static ref NullDemoPaintable NULL_DEMO_PAINTABLE() { jclinit(); return jcell_NULL_DEMO_PAINTABLE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_DEMO_PAINTABLE = new NullDemoPaintable();
}
    

    void showGamePaintable()
    {
    }
}

