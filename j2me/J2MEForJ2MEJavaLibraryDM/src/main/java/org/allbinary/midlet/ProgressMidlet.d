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
module org_allbinary_midlet_ProgressMidlet;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_thread_PrimaryThreadPool;
static import org_allbinary_thread_ThreadPool;
static import org_allbinary_midlet_AllBinaryMidlet;
static import org_allbinary_midlet_MidletExitProcessorFactory;
static import org_allbinary_midlet_ExitRunnable;

//J2MEForJ2ME
class ProgressMidlet : org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias PrimaryThreadPool = org_allbinary_thread_PrimaryThreadPool.PrimaryThreadPool;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    alias AllBinaryMidlet = org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet;
    alias MidletExitProcessorFactory = org_allbinary_midlet_MidletExitProcessorFactory.MidletExitProcessorFactory;
    alias ExitRunnable = org_allbinary_midlet_ExitRunnable.ExitRunnable;
    AbeClientInformationInterface abeClientInformation;
    

    this(ClientInformationFactory clientInformationFactory)
    {
        this.preInit();
        this.abeClientInformation = clientInformationFactory.getInstance();
    }
    

    void preInit()
    {
    }
    

    void exitProgress(bool isProgress)
    {
        Processor processor = MidletExitProcessorFactory.getInstance().getExitInstance(this);
        try {
            ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
            Runnable runnable = new ExitRunnable(this, processor, isProgress);
            primaryThreadPool.runTask(runnable);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
            try {
                processor.process();
            } catch (JException e2) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
            }
        }
    }
}

