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
module org_allbinary_game_input_J2MEKeyFactory;

import jall;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_Input;

class J2MEKeyFactory : JObjectBase
{
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    private GameKeyFactory gameKeyFactory;
    private static __gshared J2MEKeyFactory jcell_instance;
    private static ref J2MEKeyFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new J2MEKeyFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_J2MEKeyFactory()
{
    this.gameKeyFactory = GameKeyFactory.getInstance();
}
    

    static J2MEKeyFactory getInstance()
    {
        return J2MEKeyFactory.instance;
    }
    

    this()
    {
        this.jfields_J2MEKeyFactory();
    }
    

    void init_()
    {
        GameKey[] gameKeyArray = jtyped(cast(GameKey[])[this.gameKeyFactory.DOWN, this.gameKeyFactory.FIRE, this.gameKeyFactory.GAME_A, this.gameKeyFactory.GAME_B, this.gameKeyFactory.GAME_C, this.gameKeyFactory.GAME_D, this.gameKeyFactory.KEY_NUM0, this.gameKeyFactory.KEY_NUM1, this.gameKeyFactory.KEY_NUM2, this.gameKeyFactory.KEY_NUM3, this.gameKeyFactory.KEY_NUM4, this.gameKeyFactory.KEY_NUM5, this.gameKeyFactory.KEY_NUM6, this.gameKeyFactory.KEY_NUM7, this.gameKeyFactory.KEY_NUM8, this.gameKeyFactory.KEY_NUM9, this.gameKeyFactory.KEY_POUND, this.gameKeyFactory.KEY_STAR, this.gameKeyFactory.LEFT, this.gameKeyFactory.LEVEL_DOWN, this.gameKeyFactory.LEVEL_UP, this.gameKeyFactory.NONE, this.gameKeyFactory.RIGHT, this.gameKeyFactory.UP]);
        InputFactory inputFactory = InputFactory.getInstance();
        for (int index = cast(int) gameKeyArray.length; --index >= 0; ) {
            inputFactory.add(gameKeyArray[index].getId(), gameKeyArray[index]);
        }
    }
    

    bool isSubmission(Input input)
    {
        if (input is this.gameKeyFactory.FIRE) {
            return true;
        }
        return false;
    }
    

    bool isDelete(Input input)
    {
        if (input is this.gameKeyFactory.GAME_D) {
            return true;
        }
        return false;
    }
    

    bool isBackSpace(Input input)
    {
        return false;
    }
    

    bool isUp(Input input)
    {
        if (input is this.gameKeyFactory.UP) {
            return true;
        }
        return false;
    }
    

    bool isDown(Input input)
    {
        if (input is this.gameKeyFactory.DOWN) {
            return true;
        }
        return false;
    }
    

    bool isLeft(Input input)
    {
        if (input is this.gameKeyFactory.LEFT) {
            return true;
        }
        return false;
    }
    

    bool isRight(Input input)
    {
        if (input is this.gameKeyFactory.RIGHT) {
            return true;
        }
        return false;
    }
    

    bool isEnter(Input input)
    {
        if (input is this.gameKeyFactory.FIRE) {
            return true;
        }
        return false;
    }
}

