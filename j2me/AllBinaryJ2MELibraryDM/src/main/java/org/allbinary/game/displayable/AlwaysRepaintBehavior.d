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
module org_allbinary_game_displayable_AlwaysRepaintBehavior;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_game_displayable_RepaintBehavior;
static import org_allbinary_game_displayable_RepaintRunnable;

class AlwaysRepaintBehavior : org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias RepaintBehavior = org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior;
    alias RepaintRunnable = org_allbinary_game_displayable_RepaintRunnable.RepaintRunnable;
    private string NAME = "AlwaysRepaintBehavior";
    private static __gshared AlwaysRepaintBehavior jcell_instanceC;
    private static ref AlwaysRepaintBehavior instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new AlwaysRepaintBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "getInstance") && __traits(getOverloads, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "getInstance").length > 0) alias getInstance = org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior.getInstance;
    static if (__traits(hasMember, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "repaint") && __traits(getOverloads, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "repaint").length > 0) alias repaint = org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior.repaint;
    static if (__traits(hasMember, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "onChangeRepaint") && __traits(getOverloads, org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior, "onChangeRepaint").length > 0) alias onChangeRepaint = org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior.onChangeRepaint;
    

    static AlwaysRepaintBehavior getInstance()
    {
        return AlwaysRepaintBehavior.instanceC;
    }
    

    override void repaint(Canvas canvas)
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
    

    override void onChangeRepaint(Canvas canvas)
    {
    }
}

