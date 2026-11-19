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
module org_allbinary_game_input_InputProcessorFactory;

import jall;
static import org_allbinary_game_input_InputProcessor;

class InputProcessorFactory : JObjectBase
{
    alias InputProcessor = org_allbinary_game_input_InputProcessor.InputProcessor;
    private InputProcessor inputProcessor;
    private static __gshared InputProcessorFactory jcell_instance;
    private static ref InputProcessorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new InputProcessorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputProcessorFactory()
{
    this.inputProcessor = new InputProcessor();
}

this()
{
    this.jfields_InputProcessorFactory();
}
    

    static InputProcessorFactory getInstance()
    {
        return InputProcessorFactory.instance;
    }
    

    InputProcessor getInputProcessor()
    {
        return this.inputProcessor;
    }
}

