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
static import java_io_InputStream;
static import javax_microedition_media_Player;
static import org_allbinary_TsUtil;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_audio_Sounds;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_NoPlayer;

//NotDeviceSpecificNoMediaMIDP1Library
class AllBinaryMediaManager : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias Player = javax_microedition_media_Player.Player;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Sounds = org_allbinary_media_audio_Sounds.Sounds;
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    enum string THIS = "AllBinaryMediaManagerNoMediaMIDP1";
    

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
    

    static Player createPlayerFromInputStream(InputStream stream, string type)
    {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, jbox(AllBinaryMediaManager.THIS), "creatPlayer(InputStream)");
        return jcast!(Player)(NoPlayer.NO_PLAYER);
    }
    

    static Player createPlayer(string locator)
    {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, jbox(AllBinaryMediaManager.THIS), "creatPlayer(locator)");
        return jcast!(Player)(NoPlayer.NO_PLAYER);
    }
    

    static void playTone(int frequency, int time, int volume)
    {
    }
    

    static string[] getSupportedContentTypes(string protocol)
    {
        return StringUtil.getInstance().getArrayInstance();
    }
    

    static string[] getSupportedProtocols(string content_type)
    {
        return StringUtil.getInstance().getArrayInstance();
    }
}

