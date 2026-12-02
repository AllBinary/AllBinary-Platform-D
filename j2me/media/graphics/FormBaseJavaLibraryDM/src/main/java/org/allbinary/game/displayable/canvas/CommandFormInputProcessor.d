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
module org_allbinary_game_displayable_canvas_CommandFormInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_form_CommandCurrentSelectionForm;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_thread_PrimaryThreadPool;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_CommandRunnable;

//In general allow scrolling of the menu and selection the center item
class CommandFormInputProcessor : org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias CommandCurrentSelectionForm = org_allbinary_graphics_form_CommandCurrentSelectionForm.CommandCurrentSelectionForm;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias PrimaryThreadPool = org_allbinary_thread_PrimaryThreadPool.PrimaryThreadPool;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    alias CommandRunnable = org_allbinary_game_displayable_canvas_CommandRunnable.CommandRunnable;
    private int MOTION_GESTURE_SOURCE_ID;
    private int CLICK_DELAY = 150;
    private TimeDelayHelper clickTimeHelper;
    private int DOUBLE_CLICK_DELAY = 1200;
    private TimeDelayHelper doubleClickTimeHelper;
    bool isSingleKeyProcessing;
    private ScrollSelectionForm form;
    private bool hasPressed = false;
    private string PROCESS_COMMAND = "processCommand";
    private string NAME_LABEL = " ScrollSelectionForm: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandFormInputProcessor()
{
    this.MOTION_GESTURE_SOURCE_ID = GameKeyEventFactory.getInstance().MOTION_GESTURE_SOURCE_ID;
    this.clickTimeHelper = new TimeDelayHelper(this.CLICK_DELAY);
    this.doubleClickTimeHelper = new TimeDelayHelper(this.DOUBLE_CLICK_DELAY);
    this.isSingleKeyProcessing = InputFeatureFactory.getInstance().isSingleKeyProcessing();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList").length > 0) alias processInputList = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.processInputList;
    

    this(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, ScrollSelectionForm form)
    {
        super(gameKeyEventList, playerInputId, gameCanvas);
        this.jfields_CommandFormInputProcessor();
        this.form = form;
    }
    

    int processInput(int key)
    {
        if (key == Canvas.LEFT || key == Canvas.RIGHT || key == Canvas.UP || key == Canvas.DOWN) {
            PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            this.form.processInputKey(key);
            return 1;
        } else if (key == Canvas.FIRE) {
            PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            return this.processCommand();
        }
        return 0;
    }
    

    private int processCommand()
    {
        CommandCurrentSelectionForm commandCurrentSelectionForm = jcast!(CommandCurrentSelectionForm)(this.form);
        Command command = commandCurrentSelectionForm.getSelectedCommand();
        this.logUtil.putF(jstr(command), this, this.PROCESS_COMMAND);
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (SWTUtil.isSWT && features.isFeature(openGLFeatureFactory.OPENGL) && command !is GameCommandsFactory.getInstance().EXIT_COMMAND) {
            new CommandRunnable(this, command).run();
        } else {
            PrimaryThreadPool.getInstance().runTask(new CommandRunnable(this, command));
        }
        if (command is GameCommandsFactory.getInstance().QUIT_COMMAND) {
            return -1;
        } else {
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
                key = gameKeyEvent.getKey();
                if (gameKeyEvent.getSourceId() != this.MOTION_GESTURE_SOURCE_ID) {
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
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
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
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        if (motionGestureInput is touchMotionGestureFactory.RELEASED) {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.form.isInForm(point)) {
                int index = this.form.getSelectedIndexForPoint(point);
                if (index != -1) {
                    PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                    if (index == this.form.getSelectedIndex()) {
                        if (this.clickTimeHelper.isTimeTNT()) {
                            this.processCommand();
                        }
                    } else {
                        this.form.setSelectedIndex(index);
                    }
                } else {
                }
            }
            if (this.hasPressed) {
                if (!this.doubleClickTimeHelper.isTimeTNT()) {
                    this.logUtil.putF("Double Press", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
                    this.processCommand();
                }
                this.doubleClickTimeHelper.delay = this.DOUBLE_CLICK_DELAY;
                this.doubleClickTimeHelper.setStartTimeTNT();
            }
            this.hasPressed = false;
        } else if (motionGestureInput is touchMotionGestureFactory.PRESSED) {
            this.doubleClickTimeHelper.delay = 0;
            this.hasPressed = true;
        }
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(super.toString()).append(this.NAME_LABEL).append(jstr(this.form)));
    }
}

