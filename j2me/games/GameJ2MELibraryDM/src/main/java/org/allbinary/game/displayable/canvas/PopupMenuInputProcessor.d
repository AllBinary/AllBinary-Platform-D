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
module org_allbinary_game_displayable_canvas_PopupMenuInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameInputStrings;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class PopupMenuInputProcessor : org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private RectangleCollisionUtil rectangleCollisionUtil;
    private int CLICK_DELAY = 120;
    private TimeDelayHelper clickTimeHelper;
    private Rectangle rectangle;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PopupMenuInputProcessor()
{
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.clickTimeHelper = new TimeDelayHelper(this.CLICK_DELAY);
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList").length > 0) alias processInputList = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.processInputList;
    

    this(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, Rectangle rectangle)
    {
        super(gameKeyEventList, playerInputId, gameCanvas);
        this.jfields_PopupMenuInputProcessor();
        this.rectangle = rectangle;
    }
    

    void init_(Rectangle rectangle)
    {
        this.rectangle = rectangle;
    }
    

    int processInput(int key)
    {
        if (key == Canvas.KEY_STAR) {
            AllBinaryGameCanvas gameCanvas = jcast!(AllBinaryGameCanvas)(this.getCanvas());
            gameCanvas.toggleMenu();
            return 1;
        }
        return 0;
    }
    

    override int processInputList()
    {
        try {
            int motionInputsIndex = this.processMotionInputs();
            BasicArrayList list = this.getGameKeyEventList();
            int size = list.size();
            int key = 0;
            GameKeyEvent gameKeyEvent;
            for (int index = 0; index < size; index++) {
                gameKeyEvent = jcast!(GameKeyEvent)(list.objectArray[index]);
                if (gameKeyEvent !is null) {
                    key = gameKeyEvent.getKey();
                    if (this.processInput(key) == 1) {
                        break;
                    }
                }
            }
            this.clear();
            if (size > 0 || motionInputsIndex >= 0) {
                return 1;
            } else {
                return -1;
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, GameInputStrings.getInstance().PROCESS_INPUT, e);
            return -1;
        }
        return 0;
    }
    

    int processMotionInputs()
    {
        int lastIndex = this.motionGestureEventList.size() - 1;
        if (lastIndex >= 0) {
            MotionGestureEvent motionGestureEvent = jcast!(MotionGestureEvent)(this.motionGestureEventList.objectArray[lastIndex]);
            this.processMotionInput(motionGestureEvent);
        }
        this.motionGestureEventList.clear();
        return lastIndex;
    }
    

    void processMotionInput(MotionGestureEvent motionGestureEvent)
    {
        if (motionGestureEvent is null) {
            this.logUtil.putF("Exception: Bug", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
            return;
        }
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        if (motionGestureInput is touchMotionGestureFactory.RELEASED) {
            GPoint point = motionGestureEvent.getCurrentPoint();
            GPoint rectPoint = this.rectangle.getPoint();
            if (this.rectangleCollisionUtil.isInside(rectPoint.getX(), rectPoint.getY(), this.rectangle.getMaxX() + 20, this.rectangle.getMaxY(), point.getX(), point.getY())) {
                if (this.clickTimeHelper.isTimeTNT()) {
                    AllBinaryGameCanvas gameCanvas = jcast!(AllBinaryGameCanvas)(this.getCanvas());
                    gameCanvas.toggleMenu();
                }
            }
        }
    }
}

