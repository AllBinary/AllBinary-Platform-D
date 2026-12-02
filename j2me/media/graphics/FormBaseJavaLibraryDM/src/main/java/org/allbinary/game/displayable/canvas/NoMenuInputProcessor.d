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
module org_allbinary_game_displayable_canvas_NoMenuInputProcessor;

import jall;
static import javax_microedition_lcdui_NullCanvas;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;

class NoMenuInputProcessor : org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor
{
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    private static __gshared NoMenuInputProcessor jcell_SINGLETON;
    private static ref NoMenuInputProcessor SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NoMenuInputProcessor();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onDownGameKeyEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onDownGameKeyEvent").length > 0) alias onDownGameKeyEvent = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.onDownGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onUpGameKeyEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onUpGameKeyEvent").length > 0) alias onUpGameKeyEvent = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.onUpGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onMotionGestureEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "onMotionGestureEvent").length > 0) alias onMotionGestureEvent = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.onMotionGestureEvent;
    

    static NoMenuInputProcessor getInstance()
    {
        return NoMenuInputProcessor.SINGLETON;
    }
    

    this()
    {
        super(BasicArrayListUtil.getInstance().getImmutableInstance(), -1, NullCanvas.NULL_CANVAS);
    }
    

    override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
}

