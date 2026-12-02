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
module org_allbinary_game_displayable_canvas_GameCanvasPauseRunnable;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_GameRunnable;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class GameCanvasPauseRunnable : org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    LogUtil logUtil;
    private AllBinaryGameCanvas allBinaryGameCanvas;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameCanvasPauseRunnable()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run").length > 0) alias run = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.run;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep").length > 0) alias processLoopSleep = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.processLoopSleep;
    

    this(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        this.jfields_GameCanvasPauseRunnable();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }
    

    override void run()
    {
    }
    

    override void processLoopSleep()
    {
        try {
            Features features = Features.getInstance();
            bool isOpenGL = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
            if (isOpenGL) {
                this.allBinaryGameCanvas.processSleep();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
}

