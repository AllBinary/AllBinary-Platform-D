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
module org_allbinary_game_displayable_canvas_DemoGameStartupRunnable;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ABRunnable;
static import org_allbinary_game_displayable_canvas_DemoCanvas;

class DemoGameStartupRunnable : org_allbinary_thread_ABRunnable.ABRunnable
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    LogUtil logUtil;
    private DemoCanvas demoCanvas;
    enum int TYPE = 4;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DemoGameStartupRunnable()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_thread_ABRunnable.ABRunnable, "run") && __traits(getOverloads, org_allbinary_thread_ABRunnable.ABRunnable, "run").length > 0) alias run = org_allbinary_thread_ABRunnable.ABRunnable.run;
    static if (__traits(hasMember, org_allbinary_thread_ABRunnable.ABRunnable, "getType") && __traits(getOverloads, org_allbinary_thread_ABRunnable.ABRunnable, "getType").length > 0) alias getType = org_allbinary_thread_ABRunnable.ABRunnable.getType;
    

    this(DemoCanvas demoCanvas)
    {
        this.jfields_DemoGameStartupRunnable();
        this.demoCanvas = demoCanvas;
    }
    

    override void run()
    {
        try {
            this.setRunning(true);
            this.demoCanvas.stopGameDemo();
            this.demoCanvas.create();
            this.demoCanvas.start();
            this.setRunning(false);
        } catch (JException e) {
            this.setRunning(false);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
    

    override int getType()
    {
        return DemoGameStartupRunnable.TYPE;
    }
}

