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
module org_allbinary_input_motion_button_TouchButtonRecognizer;

import jall;
static import org_allbinary_game_input_event_DownGameKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;
static import org_allbinary_input_motion_button_TouchButtonInput;
static import org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton;
static import org_allbinary_input_motion_button_ReleaseHelper;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_input_motion_button_MultitouchReleaseHelper;
static import org_allbinary_input_motion_button_TouchButtonFactory;
static import org_allbinary_input_motion_button_TouchButton;

class TouchButtonRecognizer : JObjectBase
{
    alias DownGameKeyEventHandler = org_allbinary_game_input_event_DownGameKeyEventHandler.DownGameKeyEventHandler;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    alias CurrentlyPressedTouchButtonSingleton = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton;
    alias ReleaseHelper = org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias MultitouchReleaseHelper = org_allbinary_input_motion_button_MultitouchReleaseHelper.MultitouchReleaseHelper;
    alias TouchButtonFactory = org_allbinary_input_motion_button_TouchButtonFactory.TouchButtonFactory;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    LogUtil logUtil;
    private RectangleCollisionUtil rectangleCollisionUtil;
    UpGameKeyEventHandler upGameKeyEventHandler;
    private DownGameKeyEventHandler downGameKeyEventHandler;
    private TouchButtonInput lastPressedTouchButtonInput;
    CurrentlyPressedTouchButtonSingleton currentlyPressedTouchButtonSingleton;
    private ReleaseHelper releaseHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonRecognizer()
{
    this.logUtil = LogUtil.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
    this.lastPressedTouchButtonInput = BasicTouchInputFactory.getInstance().NONE;
    this.currentlyPressedTouchButtonSingleton = CurrentlyPressedTouchButtonSingleton.getInstance();
}
    

    this()
    {
        this.jfields_TouchButtonRecognizer();
        if (TouchScreenFactory.getInstance().isMultiTouch()) {
            this.releaseHelper = new MultitouchReleaseHelper(this);
        } else {
            this.releaseHelper = new ReleaseHelper(this);
        }
    }
    

    private void processRelease(TouchButtonInput touchButtonInput, int deviceId)
    {
        this.releaseHelper.release(touchButtonInput, deviceId);
        GameKeyEvent gameKeyEvent = touchButtonInput.getGameKeyEvent();
        this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
        this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
        this.currentlyPressedTouchButtonSingleton.remove(touchButtonInput);
    }
    

    bool releaseTouchButtonInput(int x, int y, int deviceId)
    {
        TouchButtonInput touchButtonInput = this.lastPressedTouchButtonInput;
        if (this.currentlyPressedTouchButtonSingleton.contains(touchButtonInput)) {
            this.lastPressedTouchButtonInput = BasicTouchInputFactory.getInstance().NONE;
            this.processRelease(touchButtonInput, deviceId);
            return true;
        } else {
            BasicArrayList list = TouchButtonFactory.getInstance().getList();
            Rectangle rectangle;
            GPoint point;
            TouchButton touchButton;
            for (int index = list.size() - 1; index >= 0; index--) {
                touchButton = jcast!(TouchButton)(list.objectArray[index]);
                rectangle = touchButton.getRectangle();
                point = rectangle.getPoint();
                if (this.rectangleCollisionUtil.isInside(point.getX(), point.getY(), rectangle.getMaxX(), rectangle.getMaxY(), x, y)) {
                    touchButtonInput = touchButton.getTouchButtonInput();
                    this.processRelease(touchButtonInput, deviceId);
                    return true;
                }
            }
        }
        return false;
    }
    

    bool pressTouchButtonInput(int x, int y, int deviceId)
    {
        BasicArrayList list = TouchButtonFactory.getInstance().getList();
        Rectangle rectangle;
        GPoint point;
        TouchButton touchButton;
        TouchButtonInput touchButtonInput;
        GameKeyEvent gameKeyEvent;
        for (int index = list.size() - 1; index >= 0; index--) {
            touchButton = jcast!(TouchButton)(list.objectArray[index]);
            rectangle = touchButton.getRectangle();
            point = rectangle.getPoint();
            if (this.rectangleCollisionUtil.isInside(point.getX(), point.getY(), rectangle.getMaxX(), rectangle.getMaxY(), x, y)) {
                touchButtonInput = touchButton.getTouchButtonInput();
                if (!this.currentlyPressedTouchButtonSingleton.contains(touchButtonInput)) {
                    this.releaseHelper.release(touchButtonInput, deviceId);
                    this.lastPressedTouchButtonInput = touchButtonInput;
                    this.currentlyPressedTouchButtonSingleton.add(touchButtonInput);
                    gameKeyEvent = touchButtonInput.getGameKeyEvent();
                    this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                    this.downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
                }
                return true;
            }
        }
        return false;
    }
}

