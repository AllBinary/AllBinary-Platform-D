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
module org_allbinary_game_input_GameInputProcessorUtil;

import jall;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;

class GameInputProcessorUtil : JObjectBase
{
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    

    static void init_(GameInputProcessor[] inputProcessorArray)
    {
        GameInputProcessor noInputProcessor = GameInputProcessor.getInstance();
        int total = InputFactory.getInstance().MAX;
        for (int index = 0; index < total; index++) {
            GameInputProcessor inputProcessorCanBeNull = inputProcessorArray[index];
            if (inputProcessorCanBeNull is null) {
                inputProcessorArray[index] = noInputProcessor;
            }
        }
    }
}

