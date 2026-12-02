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
module org_allbinary_game_score_RecordStoreHighScores;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_DataInputStream;
static import java_io_EOFException;
static import java_io_IOException;
static import javax_microedition_rms_RecordComparator;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import javax_microedition_rms_RecordStoreException;
static import javax_microedition_rms_RecordStoreNotFoundException;
static import org_allbinary_TsUtil;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_game_configuration_persistance_NullRecordStore;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_persistance_PlatformRecordIdUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScore;
static import org_allbinary_game_score_ScoreComparator;

class RecordStoreHighScores : org_allbinary_game_score_HighScores.HighScores
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias JEOFException = java_io_EOFException.JEOFException;
    alias JIOException = java_io_IOException.JIOException;
    alias RecordComparator = javax_microedition_rms_RecordComparator.RecordComparator;
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias RecordStoreException = javax_microedition_rms_RecordStoreException.RecordStoreException;
    alias RecordStoreNotFoundException = javax_microedition_rms_RecordStoreNotFoundException.RecordStoreNotFoundException;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias NullRecordStore = org_allbinary_game_configuration_persistance_NullRecordStore.NullRecordStore;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias PlatformRecordIdUtil = org_allbinary_persistance_PlatformRecordIdUtil.PlatformRecordIdUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    alias ScoreComparator = org_allbinary_game_score_ScoreComparator.ScoreComparator;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private PlatformRecordIdUtil platformRecordIdUtil;
    private TsUtil tsUtil;
    private string RECORD_ID = "_HS";
    private int MAXHIGHSCORES = 100;
    private GameInfo gameInfo;
    private AbeClientInformationInterface abeClientInformation;
    private RecordComparator recordComparatorInterface;
    private static __gshared ABHashtable jcell_hashTable;
    private static ref ABHashtable hashTable() { jclinit(); return jcell_hashTable; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_hashTable = StdUtil.getInstance().createHashtable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RecordStoreHighScores()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
    this.tsUtil = TsUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScores.HighScores, "addHighScore") && __traits(getOverloads, org_allbinary_game_score_HighScores.HighScores, "addHighScore").length > 0) alias addHighScore = org_allbinary_game_score_HighScores.HighScores.addHighScore;
    static if (__traits(hasMember, org_allbinary_game_score_HighScores.HighScores, "isBestScore") && __traits(getOverloads, org_allbinary_game_score_HighScores.HighScores, "isBestScore").length > 0) alias isBestScore = org_allbinary_game_score_HighScores.HighScores.isBestScore;
    static if (__traits(hasMember, org_allbinary_game_score_HighScores.HighScores, "toString") && __traits(getOverloads, org_allbinary_game_score_HighScores.HighScores, "toString").length > 0) alias toString = org_allbinary_game_score_HighScores.HighScores.toString;
    

    this(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, string name, string heading, string columnTwoHeading, RecordComparator recordComparatorInterface)
    {
        super(name, heading, columnTwoHeading);
        this.jfields_RecordStoreHighScores();
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        this.recordComparatorInterface = recordComparatorInterface;
        this.load();
    }
    

    static HighScores getInstance(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, string highScoreName, string heading, string columnTwoHeading, RecordComparator recordComparatorInterface)
    {
        JObject highScoresCanBeNull = RecordStoreHighScores.hashTable.get(highScoreName);
        if (highScoresCanBeNull is null) {
            HighScores highScores = new RecordStoreHighScores(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface);
            RecordStoreHighScores.hashTable.put(highScores.getName(), highScores);
            return highScores;
        }
        return jcast!(HighScores)(highScoresCanBeNull);
    }
    

    private string getRecordId(AbeClientInformationInterface abeClientInformation)
    {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, jstr(new StringMaker().append(CommonSeps.getInstance().UNDERSCORE).append(this.getName()).append(this.RECORD_ID)));
    }
    

    override void addHighScore(HighScore newHighScore)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            this.logUtil.putF(jstr(new StringMaker().append("Adding HighScore: ").appendlong(newHighScore.getScore())), this, this.commonStrings.ADD);
            if (this.isTooManyHighScores()) {
                this.logUtil.putF("Removing Lowest Score", this, this.commonStrings.ADD);
                this.removeLowestHighScore();
            }
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            byte[] highScoreBytes = newHighScore.getAsBytes();
            int recordId = recordStore.addRecord(highScoreBytes, 0, cast(int) highScoreBytes.length);
            this.load();
        } catch (RecordStoreException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        } catch (JIOException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        } finally { (){
            try {
                if (recordStore !is null) {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.ADD);
                    recordStore.closeRecordStore();
                }
            } catch (RecordStoreException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } }();
        }
    }
    

    private void removeLowestHighScore()
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            ScoreComparator scoreComparator = (jcast!(ScoreComparator)(this.recordComparatorInterface));
            HighScore bestHighScore = new HighScore(-1, "none", GameInfo.NONE, scoreComparator.getBestScore());
            byte[] recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            while (recordEnum.hasNextElement()) {
                int id = recordEnum.nextRecordId();
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes !is null) {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    string name = inputStream.readUTF();
                    long nextScore = inputStream.readLong();
                    HighScore nextCurrentHighScore = new HighScore(id, name, GameInfo.NONE, nextScore);
                    if (this.recordComparatorInterface.compare(nextCurrentHighScore.getAsBytes(), bestHighScore.getAsBytes()) == RecordComparator.FOLLOWS) {
                        bestHighScore = nextCurrentHighScore;
                    }
                }
            }
            if (bestHighScore.getId() != -1) {
                this.logUtil.putF(jstr(new StringMaker().append("Removing Lowest HighScore: ").appendlong(bestHighScore.getScore())), this, this.commonStrings.LOAD);
                recordStore.deleteRecord(bestHighScore.getId());
            }
        } catch (RecordStoreException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
        } finally { (){
            try {
                if (recordStore !is null) {
                    PreLogUtil.put("Closing RecordStore", this, "removeLowestHighScore");
                    recordStore.closeRecordStore();
                }
            } catch (RecordStoreException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
            } }();
        }
    }
    

    private void load()
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            recordStore = RecordStore.openRecordStore(this.getRecordId(this.abeClientInformation), true);
            this.setList(new BasicArrayListD());
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            byte[] recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            while (recordEnum.hasNextElement()) {
                int id = recordEnum.nextRecordId();
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes !is null) {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    try {
                        string name = inputStream.readUTF();
                        long score = inputStream.readLong();
                        HighScore newHighScore = new HighScore(id, name, GameInfo.NONE, score);
                        BasicArrayList list = this.getList();
                        int size = list.size();
                        int lastIndex = size;
                        for (int index = 0; index < size; index++) {
                            HighScore highScore = jcast!(HighScore)(list.objectArray[index]);
                            if (this.recordComparatorInterface.compare(newHighScore.getAsBytes(), highScore.getAsBytes()) == RecordComparator.PRECEDES) {
                                lastIndex = index;
                                break;
                            }
                        }
                        list.addAt(lastIndex, newHighScore);
                    } catch (JEOFException e) {
                        this.logUtil.put("EOF", this, this.commonStrings.LOAD, e);
                        throw jthrowable(e);
                    }
                }
            }
        } catch (RecordStoreNotFoundException e) {
            this.logUtil.put("No High Scores", this, this.commonStrings.LOAD, e);
        } catch (RecordStoreException e) {
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        } catch (JIOException e) {
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
        } finally { (){
            try {
                if (recordStore !is null) {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore();
                }
            } catch (RecordStoreException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
            } }();
        }
    }
    

    private bool isTooManyHighScores()
    {
        if (this.getList() !is null && this.getList().size() < this.MAXHIGHSCORES) {
            return false;
        } else {
            this.logUtil.putF(jstr(new StringMaker().append("HighScores RecordStore Max Reached: ").appendint(this.MAXHIGHSCORES)), this, "isTooManyHighScores");
            return true;
        }
        return false;
    }
    

    override bool isBestScore(HighScore newHighScore)
    {
        try {
            if (!this.isTooManyHighScores()) {
                this.logUtil.putF("Slot Available for a High Score", this, "isBestScore");
                return true;
            } else {
                BasicArrayList list = this.getList();
                int size = list.size();
                for (int index = 0; index < size; index++) {
                    HighScore highScore = jcast!(HighScore)(list.objectArray[index]);
                    if (this.recordComparatorInterface.compare(newHighScore.getAsBytes(), highScore.getAsBytes()) == RecordComparator.FOLLOWS) {
                        this.logUtil.putF("Obtained a High Score", this, "isBestScore");
                        return true;
                    }
                }
            }
            this.logUtil.putF("Not a High Score", this, "isBestScore");
            return false;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            throw jthrowable(e);
        }
        return false;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        BasicArrayList list = this.getList();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            HighScore highScore = jcast!(HighScore)(list.objectArray[index]);
            stringBuffer.append(highScore.getScoreString());
            stringBuffer.append(CommonSeps.getInstance().COMMA_SEP);
        }
        return jstr(stringBuffer);
    }
}

