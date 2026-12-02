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
module org_allbinary_canvas_FullScreenUtil;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_canvas_RunnableCanvas;

class FullScreenUtil : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    private static __gshared FullScreenUtil jcell_instance;
    private static ref FullScreenUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FullScreenUtil();
}
    

    static FullScreenUtil getInstance()
    {
        return FullScreenUtil.instance;
    }
    

    final void initOnRun(Canvas fullScreenInterface, CommandListener commandListener)
    {
        (jcast!(RunnableCanvas)(fullScreenInterface)).waitOnNotify(0);
        if (commandListener !is null) {
            this.init_(fullScreenInterface);
        }
    }
    

    final void init_(Canvas fullScreenInterface)
    {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        Features features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN)) {
            fullScreenInterface.setFullScreenMode(true);
        } else {
            fullScreenInterface.setFullScreenMode(false);
        }
    }
    

    final bool isScreenChange(bool isFullScreen)
    {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        Features features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN) != isFullScreen) {
            return true;
        }
        return false;
    }
    

    final bool isScreenChangeCanvas(Canvas fullScreenInterface)
    {
        return this.isScreenChange(fullScreenInterface.isFullScreenMode());
    }
}

