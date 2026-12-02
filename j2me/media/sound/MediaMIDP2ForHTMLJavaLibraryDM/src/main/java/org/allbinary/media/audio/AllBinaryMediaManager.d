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
module org_allbinary_media_audio_AllBinaryMediaManager;

import jall;
static import javax_microedition_media_Manager;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_Player;
static import org_allbinary_TsUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_audio_Sounds;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_NoPlayer;

//MediaMIDP2ForHTMLJavaLibrary
class AllBinaryMediaManager : JObjectBase
{
    alias Manager = javax_microedition_media_Manager.Manager;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias Player = javax_microedition_media_Player.Player;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Sounds = org_allbinary_media_audio_Sounds.Sounds;
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    enum string THIS = "AllBinaryMediaManagerHTML5";
    

    this()
    {
    }
    

    static bool isMuted()
    {
        return false;
    }
    

    static void setMuted(bool aMuted)
    {
    }
    

    static bool update()
    {
        return true;
    }
    

    static void init_(SoundsFactoryInterface soundsFactoryInterface)
    {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, jbox(AllBinaryMediaManager.THIS), commonString.INIT);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager");
        new Sounds(soundsFactoryInterface).init_();
    }
    

    static void shutdown(SoundsFactoryInterface soundsFactoryInterface)
    {
        new Sounds(soundsFactoryInterface).stopAll();
        new Sounds(soundsFactoryInterface).closeAll();
        TsUtil.getInstance().gc();
    }
    

    static Player createPlayer(string resource)
    {
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND)) {
            if (TsUtil.getInstance().compareTo(resource, Manager.TONE_DEVICE_LOCATOR) == 0) {
                return Manager.createPlayer(resource);
            } else {
                return Manager.createPlayer(jstring_substring(resource, 0, jlength(resource) - 4));
            }
        } else {
            return NoPlayer.NO_PLAYER;
        }
        return null;
    }
    

    static void playTone(int frequency, int time, int volume)
    {
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND)) {
            Manager.playTone(frequency, time, volume);
        }
    }
}

