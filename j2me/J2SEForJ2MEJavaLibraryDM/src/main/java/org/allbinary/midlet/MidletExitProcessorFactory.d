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
module org_allbinary_midlet_MidletExitProcessorFactory;

import jall;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_AppletUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_canvas_Processor;
static import org_allbinary_midlet_MidletExitProcessor;

class MidletExitProcessorFactory : JObjectBase
{
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias AppletUtil = org_allbinary_AppletUtil.AppletUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias MidletExitProcessor = org_allbinary_midlet_MidletExitProcessor.MidletExitProcessor;
    private static __gshared MidletExitProcessorFactory jcell_instance;
    private static ref MidletExitProcessorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MidletExitProcessorFactory();
}
    

    static MidletExitProcessorFactory getInstance()
    {
        return MidletExitProcessorFactory.instance;
    }
    

    Processor getExitInstance(MIDlet midlet)
    {
        if (AppletUtil.isAppletLoader(midlet) || J2MEUtil.isJ2ME()) {
            return Processor.getInstance();
        } else {
            return new MidletExitProcessor(midlet);
        }
        return null;
    }
}

