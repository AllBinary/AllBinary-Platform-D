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
module org_allbinary_logic_system_os_OperatingSystemInterface;

import jall;
static import org_allbinary_logic_java_character_CharacterSet;

interface OperatingSystemInterface : JObject
{
    alias CharacterSet = org_allbinary_logic_java_character_CharacterSet.CharacterSet;
    string getName();
    string getVersion();
    string getArch();
    CharacterSet getCharacterSet();
    bool isOverScan();
    int getOverScanXPercent();
    int getOverScanYPercent();
    bool isScalable();
    bool isAutoHide();
    string toString();
}

