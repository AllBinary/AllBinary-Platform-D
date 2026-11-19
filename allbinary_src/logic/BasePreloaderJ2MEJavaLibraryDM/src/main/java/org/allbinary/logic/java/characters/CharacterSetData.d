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
module org_allbinary_logic_java_characters_CharacterSetData;

import jall;

class CharacterSetData : JObjectBase
{
    string US_ASCII = "US-ASCII";
    string ISO_8859_1 = "ISO-8859-1";
    string UTF_8 = "UTF-8";
    string UTF_16 = "UTF-16";
    string UTF_16BE = "UTF-16BE";
    string UTF_16LE = "UTF-16LE";
    private static __gshared CharacterSetData jcell_instance;
    private static ref CharacterSetData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CharacterSetData();
}
    

    static CharacterSetData getInstance()
    {
        return CharacterSetData.instance;
    }
    

    this()
    {
    }
}

