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
module org_allbinary_input_motion_button_TouchButtonsPaintableComposite;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_game_input_CompleteMotionGestureInputEventHandler;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_mapping_InputMappingInterface;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_paint_ProcessPaintable;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_input_motion_button_TouchButtonsMappingPaintable;

class TouchButtonsPaintableComposite : org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface.CompleteMotionGestureInputEventListenerInterface
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias CompleteMotionGestureInputEventHandler = org_allbinary_game_input_CompleteMotionGestureInputEventHandler.CompleteMotionGestureInputEventHandler;
    alias CompleteMotionGestureInputEventListenerInterface = org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface.CompleteMotionGestureInputEventListenerInterface;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias InputMappingInterface = org_allbinary_game_input_mapping_InputMappingInterface.InputMappingInterface;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ProcessPaintable = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias TouchButtonsMappingPaintable = org_allbinary_input_motion_button_TouchButtonsMappingPaintable.TouchButtonsMappingPaintable;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private InputMappingInterface inputMappingInterface;
    TouchButtonsMappingPaintable touchButtonsPaintable;
    private TimeDelayHelper timeHelper;
    private bool released = true;
    private string METHOD_NAME = "onCompleteMotionGestureInputEvent";
    private string RELEASE = "Ignoring: MotionGestureInput Release";
    private string FAST_REPEAT = "Ignoring: MotionGestureInput Repeated To Quickly";
    private string IGNORE = "Ignoring: Until Released";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonsPaintableComposite()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.timeHelper = new TimeDelayHelper(250);
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process") && __traits(getOverloads, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process").length > 0) alias process = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable.process;
    

    this(InputMappingInterface inputMappingInterface, BasicColor basicColor)
    {
        this.jfields_TouchButtonsPaintableComposite();
        this.inputMappingInterface = inputMappingInterface;
        CompleteMotionGestureInputEventHandler.getInstance().addListenerInterface(this);
        this.touchButtonsPaintable = new TouchButtonsMappingPaintable(basicColor);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onCompleteMotionGestureInputEvent");
            TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = jcast!(GameKeyCompleteMotionGestureInputEvent)(completeMotionGestureInputEvent);
            GameKey gameKey = gameKeyCompleteMotionGestureInputEvent.getGameKey();
            MotionGestureInput motionGestureInput = completeMotionGestureInputEvent.getMotionGestureInput();
            if (motionGestureInput is touchMotionGestureFactory.RELEASED) {
                this.logUtil.putF(this.RELEASE, this, this.METHOD_NAME);
                this.released = true;
                return;
            }
            if (motionGestureInput is TouchMotionGestureFactory.getInstance().NO_MOTION && !this.timeHelper.isTimeTNT()) {
                this.logUtil.putF(this.FAST_REPEAT, this, this.METHOD_NAME);
                return;
            }
            if (!this.released) {
                this.logUtil.putF(this.IGNORE, this, this.METHOD_NAME);
                return;
            }
            this.released = false;
            this.logUtil.putF(jstr(new StringMaker().append("GameKey: ").append(StringUtil.getInstance().toString(gameKey)).append(" MotionGestureInput: ").append(StringUtil.getInstance().toString(motionGestureInput))), this, this.METHOD_NAME);
            this.inputMappingInterface.processInputMapping(gameKey, motionGestureInput);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_NAME, e);
        }
    }
    

    override void process()
    {
        CompleteMotionGestureInputEventHandler.getInstance().removeListener(this);
    }
}

