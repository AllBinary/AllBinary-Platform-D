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
module org_allbinary_game_input_event_GameKeyEvent;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GameKeyEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private int sourceId;
    private bool repeated;
    private int key;
    private int gameActionKey;
    private int originalKey;
    private static __gshared GameKeyEvent jcell_NONE;
    static ref GameKeyEvent NONE() { jclinit(); return jcell_NONE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GameKeyEvent(NullUtil.getInstance().NULL_OBJECT, -1, -1, -1, -1, false);
}
    

    static GameKeyEvent createEvent(JObject anyType, int sourceId, int key)
    {
        return new GameKeyEvent(anyType, sourceId, 0, 0, key, false);
    }
    

    this(JObject anyType, int sourceId, int originalKey, int gameActionKey, int key, bool repeated)
    {
        super(anyType);
        this.sourceId = sourceId;
        this.setOriginalKey(originalKey);
        this.key = key;
        this.setGameActionKey(gameActionKey);
        this.setRepeatEvents(repeated);
    }
    

    void init_(JObject anyType)
    {
        this.setSource(anyType);
    }
    

    private void setRepeatEvents(bool repeated)
    {
        this.repeated = repeated;
    }
    

    bool hasRepeatEvents()
    {
        return this.repeated;
    }
    

    int getKey()
    {
        return this.key;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("\nKey: ");
        stringBuffer.appendint(this.getKey());
        return jstr(stringBuffer);
    }
    

    int getOriginalKey()
    {
        return this.originalKey;
    }
    

    void setOriginalKey(int originalKey)
    {
        this.originalKey = originalKey;
    }
    

    int getGameActionKey()
    {
        return this.gameActionKey;
    }
    

    void setGameActionKey(int gameActionKey)
    {
        this.gameActionKey = gameActionKey;
    }
    

    int getSourceId()
    {
        return this.sourceId;
    }
}

