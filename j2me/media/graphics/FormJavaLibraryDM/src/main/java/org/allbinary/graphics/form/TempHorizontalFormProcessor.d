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
module org_allbinary_graphics_form_TempHorizontalFormProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;

class TempHorizontalFormProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    private ScrollCurrentSelectionForm scrollCurrentSelectionForm;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(ScrollCurrentSelectionForm scrollCurrentSelectionForm)
    {
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
    }
    

    override void process()
    {
        this.scrollCurrentSelectionForm.processTempHorizontalForm();
        this.scrollCurrentSelectionForm.processor = Processor.getInstance();
    }
}

