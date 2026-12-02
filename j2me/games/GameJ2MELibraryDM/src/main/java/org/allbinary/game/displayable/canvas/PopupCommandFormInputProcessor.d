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
module org_allbinary_game_displayable_canvas_PopupCommandFormInputProcessor;

import jall;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_CommandFormInputProcessor;
static import org_allbinary_game_displayable_canvas_PopupMenuInputProcessor;

class PopupCommandFormInputProcessor : org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor
{
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CommandFormInputProcessor = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor;
    alias PopupMenuInputProcessor = org_allbinary_game_displayable_canvas_PopupMenuInputProcessor.PopupMenuInputProcessor;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "processInput") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "processInput").length > 0) alias processInput = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.processInput;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "processMotionInput") && __traits(getOverloads, org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor, "processMotionInput").length > 0) alias processMotionInput = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor.processMotionInput;
    

    this(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, ScrollSelectionForm form, PopupMenuInputProcessor popupMenuInputProcessor)
    {
        super(gameKeyEventList, playerInputId, gameCanvas, form);
    }
    

    override int processInput(int key)
    {
        return super.processInput(key);
    }
    

    override void processMotionInput(MotionGestureEvent motionGestureEvent)
    {
        super.processMotionInput(motionGestureEvent);
    }
}

