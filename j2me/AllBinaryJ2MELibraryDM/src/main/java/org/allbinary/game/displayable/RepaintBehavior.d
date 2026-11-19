/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_displayable_RepaintBehavior;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_displayable_RepaintRunnable;

class RepaintBehavior : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias RepaintRunnable = org_allbinary_game_displayable_RepaintRunnable.RepaintRunnable;
    LogUtil logUtil;
    private string NAME = "RepaintBehavior";
    private static __gshared RepaintBehavior jcell_instance;
    private static ref RepaintBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RepaintBehavior();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RepaintBehavior()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_RepaintBehavior();
}
    

    static RepaintBehavior getInstance()
    {
        return RepaintBehavior.instance;
    }
    

    void repaint(Canvas canvas)
    {
    }
    

    void onChangeRepaint(Canvas canvas)
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL)) {
            DisplayInfoSingleton.getInstance().process();
        } else {
            Thread thread = new Thread(new RepaintRunnable(canvas), this.NAME);
            thread.start();
        }
    }
}

