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
module org_allbinary_input_motion_button_ReleaseHelper;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_input_motion_button_TouchButtonRecognizer;
static import org_allbinary_input_motion_button_TouchButtonInput;

class ReleaseHelper : JObjectBase
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias TouchButtonRecognizer = org_allbinary_input_motion_button_TouchButtonRecognizer.TouchButtonRecognizer;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    TouchButtonRecognizer touchButtonRecognizer;
    

    this(TouchButtonRecognizer touchButtonRecognizer)
    {
        this.touchButtonRecognizer = touchButtonRecognizer;
    }
    

    void release(TouchButtonInput touchButtonInput, int deviceId)
    {
        TouchButtonInput nextTouchButtonInput;
        GameKeyEvent gameKeyEvent;
        for (int index = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1; index >= 0; index--) {
            nextTouchButtonInput = jcast!(TouchButtonInput)(this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get(index));
            gameKeyEvent = nextTouchButtonInput.getGameKeyEvent();
            this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent);
            this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index);
        }
    }
}

