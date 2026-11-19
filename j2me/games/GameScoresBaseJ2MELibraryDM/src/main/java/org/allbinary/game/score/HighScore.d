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
module org_allbinary_game_score_HighScore;

import jall;
static import java_io_ByteArrayOutputStream;
static import java_io_DataOutputStream;
static import org_allbinary_game_GameInfo;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

class HighScore : JObjectBase
{
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private int id;
    private string name;
    private GameInfo gameInfo;
    private long score;
    private string scoreString;
    

    this(int id, string name, GameInfo gameInfo, long score)
    {
        this.id = id;
        this.name = name;
        this.gameInfo = gameInfo;
        this.score = score;
        this.scoreString = Long.toString(this.score);
    }
    

    int getId()
    {
        return this.id;
    }
    

    string getName()
    {
        return this.name;
    }
    

    long getScore()
    {
        return this.score;
    }
    

    byte[] getAsBytes()
    {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(this.getName());
        outputStream.writeLong(this.getScore());
        return byteArrayOutputStream.toByteArray();
    }
    

    GameInfo getGameInfo()
    {
        return this.gameInfo;
    }
    

    string getScoreString()
    {
        return this.scoreString;
    }
    

    void setName(string name)
    {
        this.name = name;
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        return jstr(new StringMaker().append(this.name).append(commonSeps.COLON).appendlong(this.score).append(commonSeps.FORWARD_SLASH).append(this.scoreString));
    }
}

