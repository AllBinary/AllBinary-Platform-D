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
module org_allbinary_input_DirectionalAnalogLocationInputProcessor;

import jall;
static import org_allbinary_android_input_motion_AnalogLocationInputProcessor;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_analog_AnalogLocationInput;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_graphics_CustomGPoint;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class DirectionalAnalogLocationInputProcessor : org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface
{
    alias AnalogLocationInputProcessor = org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias AnalogLocationInput = org_allbinary_game_input_analog_AnalogLocationInput.AnalogLocationInput;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias CustomGPoint = org_allbinary_graphics_CustomGPoint.CustomGPoint;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private GameInputProcessor[] inputProcessorArray;
    private GameKeyFactory gameKeyFactory;
    private GameKeyEvent leftGameKeyEvent;
    private GameKeyEvent rightGameKeyEvent;
    private GameKeyEvent upGameKeyEvent;
    private GameKeyEvent downGameKeyEvent;
    private GameKeyEvent leftTriggerGameKeyEvent;
    private GameKeyEvent rightTriggerGameKeyEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DirectionalAnalogLocationInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.gameKeyFactory = GameKeyFactory.getInstance();
    this.leftGameKeyEvent = GameKeyEvent.NONE;
    this.rightGameKeyEvent = GameKeyEvent.NONE;
    this.upGameKeyEvent = GameKeyEvent.NONE;
    this.downGameKeyEvent = GameKeyEvent.NONE;
    this.leftTriggerGameKeyEvent = GameKeyEvent.NONE;
    this.rightTriggerGameKeyEvent = GameKeyEvent.NONE;
}
    static if (__traits(hasMember, org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor, "process") && __traits(getOverloads, org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor, "process").length > 0) alias process = org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor.process;
    

    this(GameInputProcessor[] inputProcessorArray)
    {
        this.jfields_DirectionalAnalogLocationInputProcessor();
        this.inputProcessorArray = inputProcessorArray;
        try {
            this.leftGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.LEFT);
            this.rightGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.RIGHT);
            this.upGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.UP);
            this.downGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.DOWN);
            this.leftTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM0);
            this.rightTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM5);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
    

    override void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInput analogLocationInput)
    {
        try {
            CustomGPoint customGPoint;
            customGPoint = analogLocationInput.getCustomGPoint();
            int x = customGPoint.getX();
            int y = customGPoint.getY();
            int leftTrigger = analogLocationInput.getLeftTrigger();
            int rightTrigger = analogLocationInput.getRightTrigger();
            if (x < 0) {
                this.inputProcessorArray[this.leftGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftGameKeyEvent, x);
            } else if (x > 0) {
                this.inputProcessorArray[this.rightGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightGameKeyEvent, x);
            }
            if (y < 0) {
                this.inputProcessorArray[this.downGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.downGameKeyEvent, y);
            } else if (y > 0) {
                this.inputProcessorArray[this.upGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.upGameKeyEvent, y);
            }
            if (leftTrigger > 0) {
                this.inputProcessorArray[this.leftTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftTriggerGameKeyEvent, leftTrigger);
            }
            if (rightTrigger > 0) {
                this.inputProcessorArray[this.rightTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightTriggerGameKeyEvent, rightTrigger);
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put("Unable to process analog input", this, commonStrings.PROCESS, e);
        }
    }
    

    int getSourceId()
    {
        return 0;
    }
}

