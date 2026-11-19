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
module org_allbinary_game_score_HighScores;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_score_HighScoresInterface;
static import org_allbinary_game_score_HighScore;

class HighScores : JObjectBase, org_allbinary_game_score_HighScoresInterface.HighScoresInterface
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias HighScoresInterface = org_allbinary_game_score_HighScoresInterface.HighScoresInterface;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    private BasicArrayList orderedHighScoresList;
    private string name;
    private string heading;
    private string columnOneHeading = "Name";
    private string columnTwoHeading;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScores()
{
    this.orderedHighScoresList = new BasicArrayListD();
}
    

    this(string name, string heading, string columnTwoHeading)
    {
        this.jfields_HighScores();
        this.name = name;
        this.heading = heading;
        this.columnTwoHeading = columnTwoHeading;
    }
    

    void setList(BasicArrayList orderedHighScoresList)
    {
        this.orderedHighScoresList = orderedHighScoresList;
    }
    

    BasicArrayList getList()
    {
        return this.orderedHighScoresList;
    }
    

    string getName()
    {
        return this.name;
    }
    

    int getTotal()
    {
        return this.getList().size();
    }
    

    void addHighScore(HighScore newHighScore)
    {
        this.orderedHighScoresList.add(newHighScore);
    }
    

    string getHeading()
    {
        return this.heading;
    }
    

    string getColumnOneHeading()
    {
        return this.columnOneHeading;
    }
    

    string getColumnTwoHeading()
    {
        return this.columnTwoHeading;
    }
    

    bool isBestScore(HighScore newHighScore)
    {
        return false;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("HighScores: ");
        stringBuffer.append(this.heading);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(CommonLabels.getInstance().TOTAL_LABEL);
        stringBuffer.appendint(this.orderedHighScoresList.size());
        return jstr(stringBuffer);
    }
}

