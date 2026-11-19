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
module org_allbinary_game_input_LocalPlayerInputIdFactory;

import jall;
static import org_allbinary_game_input_analog_AnalogLocationInputFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;

class LocalPlayerInputIdFactory : JObjectBase
{
    alias AnalogLocationInputFactory = org_allbinary_game_input_analog_AnalogLocationInputFactory.AnalogLocationInputFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    LogUtil logUtil;
    int MAX_NUMBER_OF_PLAYERS = 6;
    private int MAX_FAST_DEVICEID = 65;
    private int[] deviceIdToplayerId;
    private int[] playerIdToDeviceId;
    private bool[] playersInPlay;
    private int totalDevicesMapped = 0;
    private static __gshared LocalPlayerInputIdFactory jcell_instance;
    private static ref LocalPlayerInputIdFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LocalPlayerInputIdFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LocalPlayerInputIdFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.deviceIdToplayerId = new int[](this.MAX_FAST_DEVICEID);
    this.playerIdToDeviceId = new int[](this.MAX_NUMBER_OF_PLAYERS);
    this.playersInPlay = new bool[](this.MAX_NUMBER_OF_PLAYERS);
}
    

    this()
    {
        this.jfields_LocalPlayerInputIdFactory();
        for (int index = cast(int) this.deviceIdToplayerId.length - 1; index >= 0; index--) {
            this.deviceIdToplayerId[index] = -1;
        }
    }
    

    static LocalPlayerInputIdFactory getInstance()
    {
        return LocalPlayerInputIdFactory.instance;
    }
    

    int getDeviceId(int playerInputId)
    {
        return this.playerIdToDeviceId[playerInputId];
    }
    

    int getPlayerForDevice(int deviceId)
    {
        int index;
        if (deviceId < this.MAX_FAST_DEVICEID) {
            int playerInputId = this.deviceIdToplayerId[deviceId];
            if (playerInputId != -1) {
                return playerInputId;
            }
        } else {
            for (index = this.totalDevicesMapped - 1; index >= 0; index--) {
                if (this.playerIdToDeviceId[index] == deviceId) {
                    return index;
                }
            }
        }
        index = this.totalDevicesMapped;
        if (deviceId < this.MAX_FAST_DEVICEID) {
            this.deviceIdToplayerId[deviceId] = index;
        } else {
            this.logUtil.putF(jstr(new StringMaker().append("Added DeviceId: ").appendint(deviceId).append(" beyond fast Id list")), this, "getPlayerForDevice");
        }
        this.playerIdToDeviceId[index] = deviceId;
        AnalogLocationInputFactory.getInstance().addPlayer(this.totalDevicesMapped);
        this.totalDevicesMapped++;
        this.logUtil.putF(jstr(new StringMaker().append("Added DeviceId: ").appendint(deviceId).append(" at: ").appendint(index).append(" Total: ").appendint(this.totalDevicesMapped)), this, "getPlayerForDevice");
        return index;
    }
    

    int getTotalDevicesInPlay()
    {
        int total = 0;
        for (int index = this.totalDevicesMapped - 1; index >= 0; index--) {
            if (this.playersInPlay[index] == true) {
                total++;
            }
        }
        return total;
    }
    

    bool isPlayerInPlay(int playerInputId)
    {
        return this.playersInPlay[playerInputId];
    }
    

    void setPlayerInPlay(int playerInputId)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Setting PlayerInPlay with playerInputId: ").appendint(playerInputId)), this, "setPlayerInPlay");
        this.playersInPlay[playerInputId] = true;
    }
    

    void setPlayerOutOfPlay(int playerInputId)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Setting PlayerOutOfPlay with playerInputId: ").appendint(playerInputId)), this, "setPlayerOutOfPlay");
        this.playersInPlay[playerInputId] = false;
    }
    

    bool[] getPlayersInPlay()
    {
        return this.playersInPlay;
    }
}

