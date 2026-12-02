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
module org_allbinary_game_input_MotionLaptopGameInputMapping;

import jall;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_game_input_PCGameInputMapping;
static import org_allbinary_game_input_MotionLaptopDefaultGameInputMapping;

class MotionLaptopGameInputMapping : org_allbinary_game_input_PCGameInputMapping.PCGameInputMapping
{
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias PCGameInputMapping = org_allbinary_game_input_PCGameInputMapping.PCGameInputMapping;
    alias MotionLaptopDefaultGameInputMapping = org_allbinary_game_input_MotionLaptopDefaultGameInputMapping.MotionLaptopDefaultGameInputMapping;
    static if (__traits(hasMember, org_allbinary_game_input_PCGameInputMapping.PCGameInputMapping, "getDefault") && __traits(getOverloads, org_allbinary_game_input_PCGameInputMapping.PCGameInputMapping, "getDefault").length > 0) alias getDefault = org_allbinary_game_input_PCGameInputMapping.PCGameInputMapping.getDefault;
    

    override InputToGameKeyMapping getDefault()
    {
        return new MotionLaptopDefaultGameInputMapping().getInputMapping();
    }
}

