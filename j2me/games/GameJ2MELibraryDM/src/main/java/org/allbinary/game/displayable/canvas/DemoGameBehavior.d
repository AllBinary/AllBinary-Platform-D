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
module org_allbinary_game_displayable_canvas_DemoGameBehavior;

import jall;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class DemoGameBehavior : JObjectBase
{
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    LogUtil logUtil;
    private static __gshared DemoGameBehavior jcell_instance;
    private static ref DemoGameBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DemoGameBehavior();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DemoGameBehavior()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_DemoGameBehavior();
}
    

    static DemoGameBehavior getInstance()
    {
        return DemoGameBehavior.instance;
    }
    

    void init_()
    {
    }
    

    void pause(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.setTouchPaintableP(NullPaintable.getInstance());
    }
    

    void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
    {
    }
    

    void run(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(GameTypeFactory.getInstance().BOT), this, commonStrings.RUN);
    }
    

    void setHighScore(AbeClientInformationInterface abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, string name, long score, bool autoSubmit, bool isLast)
    {
    }
}

