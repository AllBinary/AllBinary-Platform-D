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
static import java_io_BufferedInputStream;
static import java_io_ByteArrayInputStream;
static import java_io_IOException;
static import java_io_InputStream;
static import javax_microedition_media_Manager;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_Player;
static import org_allbinary_TsUtil;
static import org_allbinary_audio_AudioContentTypeDataFactory;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_audio_Sounds;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_NoPlayer;
static import org_allbinary_media_audio_PCClipWavPlayer;

//J2SEMediaMIDPMinimalJavaLibrary
class AllBinaryMediaManager : JObjectBase
{
    alias BufferedInputStream = java_io_BufferedInputStream.BufferedInputStream;
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias JIOException = java_io_IOException.JIOException;
    alias InputStream = java_io_InputStream.InputStream;
    alias Manager = javax_microedition_media_Manager.Manager;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias Player = javax_microedition_media_Player.Player;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias AudioContentTypeDataFactory = org_allbinary_audio_AudioContentTypeDataFactory.AudioContentTypeDataFactory;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Sounds = org_allbinary_media_audio_Sounds.Sounds;
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    alias PCClipWavPlayer = org_allbinary_media_audio_PCClipWavPlayer.PCClipWavPlayer;
    enum string THIS = "AllBinaryMediaManagerPC";
    enum string CREATE_PLAYER = "createPlayer";
    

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
        if (jstring_startsWith(resource, Manager.TONE_DEVICE_LOCATOR)) {
            return AllBinaryMediaManager.createPlayerFromInputStream(new ByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance().MIME_AUDIO_TONE.getName());
        } else if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND)) {
            try {
                InputStream inputStream = ResourceUtil.getInstance().getResourceAsStream(resource);
                BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
                return new PCClipWavPlayer(bufferedInputStream);
            } catch (JException e) {
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonString = CommonStrings.getInstance();
                logUtil.put(commonString.EXCEPTION, jbox(AllBinaryMediaManager.THIS), CREATE_PLAYER, e);
                return NoPlayer.NO_PLAYER;
            }
        } else {
            return NoPlayer.NO_PLAYER;
        }
        return null;
    }
    

    static Player createPlayerFromInputStream(InputStream stream, string type)
    {
        throw jthrowable(new MediaException("No Impl"));
    }
    

    static void playTone(int frequency, int time, int volume)
    {
        throw jthrowable(new MediaException("No Impl"));
    }
    

    static bool isInitialized()
    {
        return true;
    }
}

