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
module org_allbinary_input_motion_button_MultitouchReleaseHelper;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_input_motion_button_ReleaseHelper;
static import org_allbinary_input_motion_button_TouchButtonRecognizer;
static import org_allbinary_input_motion_button_CancelTouchButtonInputFactory;
static import org_allbinary_input_motion_button_TouchButtonInput;

class MultitouchReleaseHelper : org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias ReleaseHelper = org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper;
    alias TouchButtonRecognizer = org_allbinary_input_motion_button_TouchButtonRecognizer.TouchButtonRecognizer;
    alias CancelTouchButtonInputFactory = org_allbinary_input_motion_button_CancelTouchButtonInputFactory.CancelTouchButtonInputFactory;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    static if (__traits(hasMember, org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper, "release") && __traits(getOverloads, org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper, "release").length > 0) alias release = org_allbinary_input_motion_button_ReleaseHelper.ReleaseHelper.release;
    

    this(TouchButtonRecognizer touchButtonRecognizer)
    {
        super(touchButtonRecognizer);
    }
    

    override void release(TouchButtonInput touchButtonInput, int deviceId)
    {
        TouchButtonInput cancelTouchButtonInput = CancelTouchButtonInputFactory.getInstance().getCancel(touchButtonInput);
        TouchButtonInput nextTouchButtonInput;
        GameKeyEvent gameKeyEvent;
        for (int index = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1; index >= 0; index--) {
            nextTouchButtonInput = jcast!(TouchButtonInput)(this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get(index));
            if (cancelTouchButtonInput is nextTouchButtonInput) {
                gameKeyEvent = nextTouchButtonInput.getGameKeyEvent();
                this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
                this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index);
            }
        }
    }
}

