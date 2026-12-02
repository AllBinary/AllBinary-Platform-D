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
module org_allbinary_game_displayable_canvas_ImmediateCommandFormInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_CommandFormInputProcessor;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;

class ImmediateCommandFormInputProcessor : org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CommandFormInputProcessor = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    private TimeDelayHelper timeHelper;
    GameCommandCanvas gameCommandCanvas;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImmediateCommandFormInputProcessor()
{
    this.timeHelper = new TimeDelayHelper(25);
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onPressGameKeyEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onPressGameKeyEvent").length > 0) alias onPressGameKeyEvent = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.onPressGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onDownGameKeyEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onDownGameKeyEvent").length > 0) alias onDownGameKeyEvent = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.onDownGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onUpGameKeyEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onUpGameKeyEvent").length > 0) alias onUpGameKeyEvent = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.onUpGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onMotionGestureEvent") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "onMotionGestureEvent").length > 0) alias onMotionGestureEvent = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.onMotionGestureEvent;
    

    this(BasicArrayList gameKeyEventList, int playerInputId, GameCommandCanvas gameCommandCanvas, ScrollSelectionForm form)
    {
        super(gameKeyEventList, playerInputId, gameCommandCanvas, form);
        this.jfields_ImmediateCommandFormInputProcessor();
        this.gameCommandCanvas = gameCommandCanvas;
    }
    

    override void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        try {
            super.onPressGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT()) {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_PRESS_GAME_KEY, e);
        }
    }
    

    override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        try {
            super.onDownGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT()) {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_DOWN_GAME_KEY, e);
        }
    }
    

    override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        try {
            super.onUpGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT()) {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_UP_GAME_KEY, e);
        }
    }
    

    override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
        try {
            super.onMotionGestureEvent(motionGestureEvent);
            if (this.timeHelper.isTimeTNT()) {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMotionGestureEvent", e);
        }
    }
}

