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
module org_allbinary_game_displayable_canvas_BaseMenuBehavior;

import jall;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class BaseMenuBehavior : JObjectBase
{
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private static __gshared BaseMenuBehavior jcell_instance;
    private static ref BaseMenuBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BaseMenuBehavior();
}
    

    static BaseMenuBehavior getInstance()
    {
        return BaseMenuBehavior.instance;
    }
    

    void onDisplayChangeEvent(AllBinaryGameCanvas allBinaryGameCanvas, DisplayChangeEvent displayChangeEvent)
    {
    }
    

    void initSpecialPaint(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.setNonBotPaintableP(NullPaintable.getInstance());
    }
    

    void initMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void updateMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void popupMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void closeMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
}

