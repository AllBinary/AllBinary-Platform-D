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
module org_allbinary_graphics_opengles_CurrentDisplayableFactory;

import jall;
static import javax_microedition_lcdui_Displayable;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_DemoCanvas;
static import org_allbinary_game_displayable_canvas_GameInputMappingCanvas;
static import org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas;
static import org_allbinary_game_displayable_canvas_GameRunnable;
static import org_allbinary_game_displayable_canvas_NullDisplayable;
static import org_allbinary_game_displayable_canvas_NullWaitGameRunnable;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_graphics_GraphicsStrings;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_NullRunnable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;

class CurrentDisplayableFactory : JObjectBase
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    alias GameInputMappingCanvas = org_allbinary_game_displayable_canvas_GameInputMappingCanvas.GameInputMappingCanvas;
    alias GameInputMappingInstructionsCanvas = org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas.GameInputMappingInstructionsCanvas;
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    alias NullDisplayable = org_allbinary_game_displayable_canvas_NullDisplayable.NullDisplayable;
    alias NullWaitGameRunnable = org_allbinary_game_displayable_canvas_NullWaitGameRunnable.NullWaitGameRunnable;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias GraphicsStrings = org_allbinary_graphics_GraphicsStrings.GraphicsStrings;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NullRunnable = org_allbinary_thread_NullRunnable.NullRunnable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    private CommonStrings commonStrings;
    private CanvasStrings canvasStrings;
    private StringUtil stringUtil;
    private string SET_DISPLAYABLE = "setDisplayable";
    private string SET_RUNNABLE = "setRunnable";
    private string CLEAR_RUNNABLE = "clearRunnable";
    private string SET_USED_RUNNABLE = "setUsedRunnable";
    private string RUNNABLE = "Runnable: ";
    private string RUNNABLE_WAS_ALREADY_IN_USE = "Runnable was already in use: ";
    BasicArrayList DEFAULT_CHILD_NAME_LIST;
    private Displayable displayable;
    private Displayable openGlReadydisplayable;
    private GameRunnable runnable;
    private GameRunnable usedRunnable;
    private static __gshared CurrentDisplayableFactory jcell_instance;
    private static ref CurrentDisplayableFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CurrentDisplayableFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CurrentDisplayableFactory()
{
    this.commonStrings = CommonStrings.getInstance();
    this.canvasStrings = CanvasStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.DEFAULT_CHILD_NAME_LIST = new BasicArrayListD();
    this.displayable = NullDisplayable.getInstance();
    this.openGlReadydisplayable = NullDisplayable.getInstance();
    this.runnable = NullWaitGameRunnable.getInstance();
    this.usedRunnable = NullWaitGameRunnable.getInstance();
}
    

    static CurrentDisplayableFactory getInstance()
    {
        return CurrentDisplayableFactory.instance;
    }
    

    this()
    {
        this.jfields_CurrentDisplayableFactory();
        this.DEFAULT_CHILD_NAME_LIST.add(jbox(this.canvasStrings.ABOUT));
        this.DEFAULT_CHILD_NAME_LIST.add(jbox(this.canvasStrings.OPTIONS));
        this.DEFAULT_CHILD_NAME_LIST.add(jbox(GameInputMappingCanvas.NAME));
        this.DEFAULT_CHILD_NAME_LIST.add(jbox(GameInputMappingInstructionsCanvas.NAME));
        this.DEFAULT_CHILD_NAME_LIST.add(jbox(HighScoresCanvas.NAME));
    }
    

    void setMyCanvas(MyCanvas displayable)
    {
        if ((jcast!(MyCanvas)(this.displayable) !is null)) {
            if (displayable.hasChild(jcast!(MyCanvas)(this.displayable))) {
                PreLogUtil.put(jstr(new StringMaker().append("Child Displayable is already set for: ").append(this.stringUtil.toString(displayable))), this, this.SET_DISPLAYABLE);
                return;
            }
        }
        this.setDisplayable(displayable);
    }
    

    void setDisplayable(Displayable displayable)
    {
        this.displayable = displayable;
        this.setOpenGlReadydisplayable(displayable);
    }
    

    void setOpenGlReadydisplayable(Displayable openGlReadydisplayable)
    {
        this.openGlReadydisplayable = openGlReadydisplayable;
        this.update();
    }
    

    Displayable getOpenGlReadydisplayable()
    {
        return this.openGlReadydisplayable;
    }
    

    void setRunnable(GameRunnable runnable)
    {
        PreLogUtil.put(jstr(new StringMaker().append(this.RUNNABLE).append(this.stringUtil.toString(runnable))), this, this.SET_RUNNABLE);
        this.runnable = runnable;
        if (this.usedRunnable !is this.runnable) {
            this.update();
        } else {
            PreLogUtil.put(jstr(new StringMaker().append(this.RUNNABLE_WAS_ALREADY_IN_USE).append(this.stringUtil.toString(runnable))), this, this.SET_RUNNABLE);
        }
    }
    

    void clearRunnable()
    {
        PreLogUtil.put(jstr(new StringMaker().append(this.RUNNABLE).append(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.CLEAR_RUNNABLE);
        this.setUsedRunnable(NullWaitGameRunnable.getInstance());
    }
    

    private void update()
    {
        {
            CommonSeps commonSeps = CommonSeps.getInstance();
            Features features = Features.getInstance();
            StringMaker stringMaker = new StringMaker();
            stringMaker.append(this.stringUtil.toString(this.openGlReadydisplayable));
            if (SWTUtil.isSWT && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
                PreLogUtil.put(jstr(stringMaker.append(commonSeps.SPACE).append(SWTUtil.SWT).append(commonSeps.SPACE).append(this.RUNNABLE).append(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable.getInstance());
            } else if (J2MEUtil.isHTML()) {
                PreLogUtil.put(jstr(stringMaker.append(commonSeps.SPACE).append(GraphicsStrings.getInstance().HTML).append(commonSeps.SPACE).append(this.RUNNABLE).append(this.stringUtil.toString(this.runnable))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            } else if ((jcast!(DemoCanvas)(this.openGlReadydisplayable) !is null) || (jcast!(AllBinaryGameCanvas)(this.openGlReadydisplayable) !is null) || features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
                PreLogUtil.put(jstr(stringMaker.append(commonSeps.SPACE).append(jstr(OpenGLFeatureFactory.getInstance().OPENGL)).append(commonSeps.SPACE).append(this.RUNNABLE).append(this.stringUtil.toString(this.runnable))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            } else {
                PreLogUtil.put(jstr(stringMaker.append(this.RUNNABLE).append(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable.getInstance());
            }
        }
    }
    

    Displayable getDisplayable()
    {
        return this.displayable;
    }
    

    GameRunnable getUsedRunnable()
    {
        return this.usedRunnable;
    }
    

    void setUsedRunnable(GameRunnable usedRunnable)
    {
        PreLogUtil.put(jstr(new StringMaker().append(this.RUNNABLE).append(this.stringUtil.toString(this.runnable)).append(CommonSeps.getInstance().COLON_SEP).append(this.stringUtil.toString(usedRunnable))), this, this.SET_USED_RUNNABLE);
        this.usedRunnable = usedRunnable;
    }
}

