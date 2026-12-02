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
module org_allbinary_media_audio_Sounds;

import jall;
static import javax_microedition_media_Player;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_SoundStrings;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_Sound;

class Sounds : JObjectBase
{
    alias Player = javax_microedition_media_Player.Player;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias SoundStrings = org_allbinary_media_audio_SoundStrings.SoundStrings;
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private SoundStrings soundStrings;
    private SoundsFactoryInterface soundsFactoryInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Sounds()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundStrings = SoundStrings.getInstance();
}
    

    this(SoundsFactoryInterface soundsFactoryInterface)
    {
        this.jfields_Sounds();
        this.soundsFactoryInterface = soundsFactoryInterface;
    }
    

    void init_()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        CommonLabels commonLabels = CommonLabels.getInstance();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        this.soundsFactoryInterface.init_();
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        Integer indexInteger;
        string indexString;
        StringMaker stringBuffer = new StringMaker();
        for (int i = 0; i < cast(int) soundInterfaceArray.length; i++) {
            Sound soundInterface = soundInterfaceArray[i];
            if (soundInterface !is null) {
                indexInteger = smallIntegerSingletonFactory.getAt(i);
                indexString = jstr(indexInteger);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(commonLabels.INDEX_LABEL);
                stringBuffer.append(indexString);
                stringBuffer.append(this.soundStrings.SOUND);
                stringBuffer.append(jclassName(soundInterface));
                this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.INIT);
                soundInterface.init_();
                progressCanvas.addNormalPortion(100, jstr(new StringMaker().append(this.soundStrings.INIT_SOUND).append(indexString)));
            }
        }
        this.soundsFactoryInterface.setInitialized(true);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.INIT);
    }
    

    void stopAll()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.STOP_ALL);
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Player player;
        for (int index = 0; index < cast(int) soundInterfaceArray.length; index++) {
            if (soundInterfaceArray[index] !is null) {
                player = soundInterfaceArray[index].getPlayerP();
                if (player !is null) {
                    player.stop();
                    progressCanvas.addPortion(100, this.soundStrings.STOPPING_SOUND, index);
                }
            }
        }
    }
    

    void closeAll()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.CLOSE_ALL);
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Player player;
        for (int index = 0; index < cast(int) soundInterfaceArray.length; index++) {
            if (soundInterfaceArray[index] !is null) {
                player = soundInterfaceArray[index].getPlayerP();
                if (player !is null) {
                    player.close();
                    progressCanvas.addPortion(100, this.soundStrings.CLOSING_SOUND, index);
                }
            }
        }
    }
}

