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
module org_allbinary_game_displayable_canvas_RunnableCanvasSingleThreadStartRunnable;

import jall;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_GameRunnable;

class RunnableCanvasSingleThreadStartRunnable : org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable
{
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    LogUtil logUtil;
    private RunnableCanvas runnableCanvas;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RunnableCanvasSingleThreadStartRunnable()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "run").length > 0) alias run = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.run;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable, "processLoopSleep").length > 0) alias processLoopSleep = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable.processLoopSleep;
    

    this(RunnableCanvas demoCanvas)
    {
        this.jfields_RunnableCanvasSingleThreadStartRunnable();
        this.runnableCanvas = demoCanvas;
    }
    

    override void run()
    {
        try {
            this.runnableCanvas.run();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
    

    override void processLoopSleep()
    {
        this.runnableCanvas.processLoopSleep();
    }
}

