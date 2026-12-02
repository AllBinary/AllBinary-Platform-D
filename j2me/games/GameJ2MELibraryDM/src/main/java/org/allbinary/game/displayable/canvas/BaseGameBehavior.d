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
module org_allbinary_game_displayable_canvas_BaseGameBehavior;

import jall;
static import org_allbinary_business_advertisement_GameAdStateFactory;
static import org_allbinary_game_GameAdState;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_opengles_CurrentDisplayableFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_displayable_canvas_DemoGameBehavior;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class BaseGameBehavior : org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior
{
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias CurrentDisplayableFactory = org_allbinary_graphics_opengles_CurrentDisplayableFactory.CurrentDisplayableFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias DemoGameBehavior = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private static __gshared BaseGameBehavior jcell_instanceC;
    private static ref BaseGameBehavior instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new BaseGameBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "getInstance") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "getInstance").length > 0) alias getInstance = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.getInstance;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "init_") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "init_").length > 0) alias init_ = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.init_;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "pause") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "pause").length > 0) alias pause = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.pause;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "unPause") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "unPause").length > 0) alias unPause = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.unPause;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateTouch") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateTouch").length > 0) alias updateTouch = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.updateTouch;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateScreenButtonPaintable") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateScreenButtonPaintable").length > 0) alias updateScreenButtonPaintable = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.updateScreenButtonPaintable;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "setGameState") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "setGameState").length > 0) alias setGameState = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.setGameState;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "removeAllGameKeyInputListeners") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "removeAllGameKeyInputListeners").length > 0) alias removeAllGameKeyInputListeners = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.removeAllGameKeyInputListeners;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateEndGameProcessor") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "updateEndGameProcessor").length > 0) alias updateEndGameProcessor = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.updateEndGameProcessor;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "buildGame") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "buildGame").length > 0) alias buildGame = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.buildGame;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "run") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "run").length > 0) alias run = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.run;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "setHighScore") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior, "setHighScore").length > 0) alias setHighScore = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior.setHighScore;
    

    static DemoGameBehavior getInstance()
    {
        return BaseGameBehavior.instanceC;
    }
    

    override void init_()
    {
        GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
        gameAdState.playingAdState();
    }
    

    override void pause(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        Features features = Features.getInstance();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD)) {
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gamePauseRunnable);
        }
    }
    

    override void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        if (Features.getInstance().isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD)) {
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gameRunnable);
            currentDisplayableFactory.setDisplayable(allBinaryGameCanvas);
        }
    }
    

    override void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.updateTouch2();
    }
    

    override void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.updateScreenButtonPaintable2();
    }
    

    override void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.updateGameState();
    }
    

    override void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.removeAllGameKeyInputListeners2();
    }
    

    override void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.updateEndGameProcessor2();
    }
    

    override void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.buildGame2();
    }
    

    override void run(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        allBinaryGameCanvas.run2();
    }
    

    override void setHighScore(AbeClientInformationInterface abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, string name, long score, bool autoSubmit, bool isLast)
    {
        allBinaryGameCanvas.setHighScore2(abeClientInformation, name, score, autoSubmit, isLast);
    }
}

