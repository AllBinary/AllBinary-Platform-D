/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_PlayerOwnedRTSLayers;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class PlayerOwnedRTSLayers : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList rtsLayerList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerOwnedRTSLayers()
{
    this.rtsLayerList = new BasicArrayListD();
}

this()
{
    this.jfields_PlayerOwnedRTSLayers();
}
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("All: ");
        stringBuffer.appendint(this.rtsLayerList.size());
        return jstr(stringBuffer);
    }
}

