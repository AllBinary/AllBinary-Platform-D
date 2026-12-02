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
module org_allbinary_game_input_MotionJ2MEGameInputMapping;

import jall;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_game_input_J2MEGameInputMapping;
static import org_allbinary_game_input_MotionJ2MEDefaultGameInputMapping;

class MotionJ2MEGameInputMapping : org_allbinary_game_input_J2MEGameInputMapping.J2MEGameInputMapping
{
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias J2MEGameInputMapping = org_allbinary_game_input_J2MEGameInputMapping.J2MEGameInputMapping;
    alias MotionJ2MEDefaultGameInputMapping = org_allbinary_game_input_MotionJ2MEDefaultGameInputMapping.MotionJ2MEDefaultGameInputMapping;
    static if (__traits(hasMember, org_allbinary_game_input_J2MEGameInputMapping.J2MEGameInputMapping, "getDefault") && __traits(getOverloads, org_allbinary_game_input_J2MEGameInputMapping.J2MEGameInputMapping, "getDefault").length > 0) alias getDefault = org_allbinary_game_input_J2MEGameInputMapping.J2MEGameInputMapping.getDefault;
    

    override InputToGameKeyMapping getDefault()
    {
        return new MotionJ2MEDefaultGameInputMapping().getInputMapping();
    }
}

