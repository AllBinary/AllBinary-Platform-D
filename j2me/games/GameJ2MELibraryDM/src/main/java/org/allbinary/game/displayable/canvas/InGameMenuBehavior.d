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
module org_allbinary_game_displayable_canvas_InGameMenuBehavior;

import jall;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_game_displayable_canvas_BaseMenuBehavior;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_GameCanvasNonBotPaintable;

class InGameMenuBehavior : org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior
{
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias BaseMenuBehavior = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias GameCanvasNonBotPaintable = org_allbinary_game_displayable_canvas_GameCanvasNonBotPaintable.GameCanvasNonBotPaintable;
    private static __gshared InGameMenuBehavior jcell_instanceC;
    private static ref InGameMenuBehavior instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new InGameMenuBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "getInstance") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "getInstance").length > 0) alias getInstance = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.getInstance;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "onDisplayChangeEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "onDisplayChangeEvent").length > 0) alias onDisplayChangeEvent = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.onDisplayChangeEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "initSpecialPaint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "initSpecialPaint").length > 0) alias initSpecialPaint = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.initSpecialPaint;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "initMenu") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "initMenu").length > 0) alias initMenu = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.initMenu;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "updateMenu") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "updateMenu").length > 0) alias updateMenu = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.updateMenu;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "popupMenu") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "popupMenu").length > 0) alias popupMenu = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.popupMenu;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "closeMenu") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior, "closeMenu").length > 0) alias closeMenu = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior.closeMenu;
    

    static InGameMenuBehavior getInstance()
    {
        return InGameMenuBehavior.instanceC;
    }
    

    override void onDisplayChangeEvent(AllBinaryGameCanvas allBinaryGameCanvas, DisplayChangeEvent displayChangeEvent)
    {
        allBinaryGameCanvas.updateMenuFromEvent(displayChangeEvent);
    }
    

    override void initSpecialPaint(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.setNonBotPaintableP(new GameCanvasNonBotPaintable(allBinaryGameCanvas));
    }
    

    override void initMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.initMenu2();
    }
    

    override void updateMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.initMenu2();
    }
    

    override void popupMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.popupMenu2();
    }
    

    override void closeMenu(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.closeMenu2();
    }
}

