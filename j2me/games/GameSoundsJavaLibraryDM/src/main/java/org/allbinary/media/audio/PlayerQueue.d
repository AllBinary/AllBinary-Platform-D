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
module org_allbinary_media_audio_PlayerQueue;

import jall;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_NoSound;

class PlayerQueue : JObjectBase
{
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias NoSound = org_allbinary_media_audio_NoSound.NoSound;
    private CommonStrings commonStrings;
    private BasicArrayList list;
    private int max;
    enum string TOTAL = "Sounds In Queue: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerQueue()
{
    this.commonStrings = CommonStrings.getInstance();
    this.list = new BasicArrayListD();
}
    

    this(int max)
    {
        this.jfields_PlayerQueue();
        this.max = max;
    }
    

    void add(Sound sound)
    {
        try {
            if (!this.list.contains(sound)) {
                this.list.add(sound);
            }
        } catch (JException e) {
            PreLogUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD);
        }
    }
    

    bool process()
    {
        Sound sound = NoSound.getInstance();
        try {
            bool played = false;
            if (this.list.size() > 0) {
                sound = jcast!(Sound)(this.list.removeAt(0));
                if (sound !is null) {
                    sound.getPlayerP().start();
                }
                while (this.list.size() > this.max) {
                    this.list.removeAt(0);
                }
                played = true;
            }
            return played;
        } catch (JException e) {
            string resource = StringUtil.getInstance().EMPTY_STRING;
            if (sound !is null) {
                resource = sound.getResource();
            }
            PreLogUtil.put(jstr(new StringMaker().append(this.commonStrings.EXCEPTION_LABEL).append(resource)), this, this.commonStrings.PROCESS);
            return false;
        }
        return false;
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(PlayerQueue.TOTAL).appendint(this.list.size()));
    }
}

