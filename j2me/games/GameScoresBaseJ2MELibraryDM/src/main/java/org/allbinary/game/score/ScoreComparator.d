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
module org_allbinary_game_score_ScoreComparator;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_DataInputStream;
static import java_io_EOFException;
static import java_io_IOException;
static import javax_microedition_rms_RecordComparator;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class ScoreComparator : JObjectBase, javax_microedition_rms_RecordComparator.RecordComparator
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias JEOFException = java_io_EOFException.JEOFException;
    alias JIOException = java_io_IOException.JIOException;
    alias RecordComparator = javax_microedition_rms_RecordComparator.RecordComparator;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private bool isHighestBest;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScoreComparator()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(bool isHighestBest)
    {
        this.jfields_ScoreComparator();
        this.isHighestBest = isHighestBest;
    }
    

    long getBestScore()
    {
        return (this.isHighestBest ? Long.MAX_VALUE : 0);
    }
    

    int compare(byte[] recordOne, byte[] recordTwo)
    {
        ByteArrayInputStream byteArrayInputStreamOne = new ByteArrayInputStream(recordOne);
        DataInputStream inputStreamOne = new DataInputStream(byteArrayInputStreamOne);
        ByteArrayInputStream byteArrayInputStreamTwo = new ByteArrayInputStream(recordTwo);
        DataInputStream inputStreamTwo = new DataInputStream(byteArrayInputStreamTwo);
        long scoreOne = 0L;
        long scoreTwo = 0L;
        try {
            inputStreamOne.readUTF();
            inputStreamTwo.readUTF();
            scoreOne = inputStreamOne.readLong();
            scoreTwo = inputStreamTwo.readLong();
        } catch (JEOFException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        } catch (JIOException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "compare", e);
        }
        if (this.isHighestBest) {
            return this.getHighTooLow(scoreOne, scoreTwo);
        } else {
            return this.getLowTooHigh(scoreOne, scoreTwo);
        }
        return 0;
    }
    

    int getHighTooLow(long scoreOne, long scoreTwo)
    {
        if (scoreOne > scoreTwo) {
            return RecordComparator.PRECEDES;
        } else if (scoreOne < scoreTwo) {
            return RecordComparator.FOLLOWS;
        } else {
            return RecordComparator.EQUIVALENT;
        }
        return 0;
    }
    

    int getLowTooHigh(long scoreOne, long scoreTwo)
    {
        if (scoreOne < scoreTwo) {
            return RecordComparator.PRECEDES;
        } else if (scoreOne > scoreTwo) {
            return RecordComparator.FOLLOWS;
        } else {
            return RecordComparator.EQUIVALENT;
        }
        return 0;
    }
}

