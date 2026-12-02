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
module org_allbinary_game_displayable_canvas_GameCanvasRunnable;

import jall;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_game_displayable_canvas_GameRunnable;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class GameCanvasRunnable : org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable
{
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    LogUtil logUtil;
    private GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
    private AllBinaryGameCanvas allBinaryGameCanvas;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameCanvasRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run").length > 0) alias run = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.run;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep").length > 0) alias processLoopSleep = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.processLoopSleep;
    

    this(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        this.jfields_GameCanvasRunnable();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }
    

    override void run()
    {
        try {
            this.allBinaryGameCanvas.getLoopTimeHelperP().setStartTime(this.gameTickTimeDelayHelper.setStartTime());
            this.gameTickDisplayInfoSingleton.update();
            this.allBinaryGameCanvas.processGame();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
    

    override void processLoopSleep()
    {
        this.allBinaryGameCanvas.processLoopSleep();
    }
}

