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
module org_allbinary_midlet_ExitRunnable;

import jall;
static import javax_microedition_lcdui_NullCanvas;
static import org_allbinary_canvas_Processor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_midlet_AllBinaryMidlet;

class ExitRunnable : JObjectBase, Runnable
{
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryMidlet = org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private AllBinaryMidlet midlet;
    private Processor processor;
    private bool isProgress;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ExitRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(AllBinaryMidlet midlet, Processor processor, bool isProgress)
    {
        this.jfields_ExitRunnable();
        this.midlet = midlet;
        this.isProgress = isProgress;
        this.processor = processor;
    }
    

    void run()
    {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.midlet.destroyAppInRunnable(false, this.isProgress);
            this.midlet.setDisplay(NullCanvas.NULL_CANVAS);
            this.midlet.notifyDestroyed();
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            this.processor.process();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            try {
                this.processor.process();
            } catch (JException e2) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
        }
    }
}

