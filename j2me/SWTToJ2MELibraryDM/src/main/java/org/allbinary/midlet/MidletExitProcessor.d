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
module org_allbinary_midlet_MidletExitProcessor;

import jall;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_canvas_Processor;

class MidletExitProcessor : org_allbinary_canvas_Processor.Processor
{
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    private MIDlet midlet;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(MIDlet midlet)
    {
        this.midlet = midlet;
    }
    

    override void process()
    {
        System.exit(0);
    }
}

