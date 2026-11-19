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
module org_allbinary_game_input_GameKeyFactory;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_InputFactory;

class GameKeyFactory : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    GameKey NONE;
    GameKey UP;
    GameKey DOWN;
    GameKey LEFT;
    GameKey RIGHT;
    GameKey KEY_POUND;
    GameKey KEY_STAR;
    GameKey KEY_NUM0;
    GameKey KEY_NUM1;
    GameKey KEY_NUM2;
    GameKey KEY_NUM3;
    GameKey KEY_NUM4;
    GameKey KEY_NUM5;
    GameKey KEY_NUM6;
    GameKey KEY_NUM7;
    GameKey KEY_NUM8;
    GameKey KEY_NUM9;
    GameKey GAME_A;
    GameKey GAME_B;
    GameKey GAME_C;
    GameKey GAME_D;
    GameKey FIRE;
    GameKey LEVEL_DOWN;
    GameKey LEVEL_UP;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyFactory()
{
    this.NONE = new GameKey(InputFactory.getInstance().MAX - 1, "None");
    this.UP = new GameKey(Canvas.UP, CommonPhoneStrings.getInstance().UP);
    this.DOWN = new GameKey(Canvas.DOWN, CommonPhoneStrings.getInstance().DOWN);
    this.LEFT = new GameKey(Canvas.LEFT, CommonPhoneStrings.getInstance().LEFT);
    this.RIGHT = new GameKey(Canvas.RIGHT, CommonPhoneStrings.getInstance().RIGHT);
    this.KEY_POUND = new GameKey(Canvas.KEY_POUND, "POUND");
    this.KEY_STAR = new GameKey(Canvas.KEY_STAR, "STAR");
    this.KEY_NUM0 = new GameKey(Canvas.KEY_NUM0, CommonPhoneStrings.getInstance().ZERO);
    this.KEY_NUM1 = new GameKey(Canvas.KEY_NUM1, CommonPhoneStrings.getInstance().ONE);
    this.KEY_NUM2 = new GameKey(Canvas.KEY_NUM2, CommonPhoneStrings.getInstance().TWO);
    this.KEY_NUM3 = new GameKey(Canvas.KEY_NUM3, CommonPhoneStrings.getInstance().THREE);
    this.KEY_NUM4 = new GameKey(Canvas.KEY_NUM4, CommonPhoneStrings.getInstance().FOUR);
    this.KEY_NUM5 = new GameKey(Canvas.KEY_NUM5, CommonPhoneStrings.getInstance().FIVE);
    this.KEY_NUM6 = new GameKey(Canvas.KEY_NUM6, CommonPhoneStrings.getInstance().SIX);
    this.KEY_NUM7 = new GameKey(Canvas.KEY_NUM7, CommonPhoneStrings.getInstance().SEVEN);
    this.KEY_NUM8 = new GameKey(Canvas.KEY_NUM8, CommonPhoneStrings.getInstance().EIGHT);
    this.KEY_NUM9 = new GameKey(Canvas.KEY_NUM9, CommonPhoneStrings.getInstance().NINE);
    this.GAME_A = new GameKey(Canvas.GAME_A, "Game A");
    this.GAME_B = new GameKey(Canvas.GAME_B, "Game B");
    this.GAME_C = new GameKey(Canvas.GAME_C, "Game C");
    this.GAME_D = new GameKey(Canvas.GAME_D, "Game D");
    this.FIRE = new GameKey(Canvas.FIRE, CommonPhoneStrings.getInstance().FIRE);
    this.LEVEL_DOWN = new GameKey(Canvas.KEY_NUM9 + 1, "Cheat Level Up");
    this.LEVEL_UP = new GameKey(Canvas.KEY_NUM9 + 2, "Cheat Level Down");
}

this()
{
    this.jfields_GameKeyFactory();
}
    

    static GameKeyFactory getInstance()
    {
        if (GameKeyFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            GameKeyFactory.instance = new GameKeyFactory();
        }
        return jcast!(GameKeyFactory)(GameKeyFactory.instance);
    }
}

