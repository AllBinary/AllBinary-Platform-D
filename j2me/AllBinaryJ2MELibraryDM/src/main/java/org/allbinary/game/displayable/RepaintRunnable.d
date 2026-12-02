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
module org_allbinary_game_displayable_RepaintRunnable;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ARunnable;

class RepaintRunnable : org_allbinary_thread_ARunnable.ARunnable
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ARunnable = org_allbinary_thread_ARunnable.ARunnable;
    private Canvas canvas;
    static if (__traits(hasMember, org_allbinary_thread_ARunnable.ARunnable, "run") && __traits(getOverloads, org_allbinary_thread_ARunnable.ARunnable, "run").length > 0) alias run = org_allbinary_thread_ARunnable.ARunnable.run;
    

    this(Canvas canvas)
    {
        this.canvas = canvas;
    }
    

    override void run()
    {
        try {
            this.canvas.repaint();
            DisplayInfoSingleton.getInstance().process();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }
}

