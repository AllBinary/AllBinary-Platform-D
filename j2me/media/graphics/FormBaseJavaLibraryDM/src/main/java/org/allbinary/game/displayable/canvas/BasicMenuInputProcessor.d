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
module org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_NullCanvas;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class BasicMenuInputProcessor : org_allbinary_game_input_PlayerGameInput.PlayerGameInput, org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList motionGestureEventList;
    private Canvas canvas;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicMenuInputProcessor()
{
    this.motionGestureEventList = new BasicArrayListD();
    this.canvas = NullCanvas.NULL_CANVAS;
}
    

    this(BasicArrayList gameKeyEventList, int playerInputId, Canvas gameCanvas)
    {
        super(gameKeyEventList, new BasicArrayListD(), playerInputId);
        this.jfields_BasicMenuInputProcessor();
        this.canvas = gameCanvas;
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
        this.motionGestureEventList.add(motionGestureEvent);
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    private void setCanvas(MyCanvas canvas)
    {
        this.canvas = canvas;
    }
    

    MyCanvas getCanvas()
    {
        return jcast!(MyCanvas)(this.canvas);
    }
    

    int processInputList()
    {
        return -1;
    }
}

