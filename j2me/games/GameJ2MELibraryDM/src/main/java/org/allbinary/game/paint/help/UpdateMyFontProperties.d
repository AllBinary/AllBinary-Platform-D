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
module org_allbinary_game_paint_help_UpdateMyFontProperties;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;

class UpdateMyFontProperties : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string[] actionStringArray;
    int[] keymappingBeginWidthArray;
    int[] actionStringDeltaXArray;
    int[][] inputDeltaXArray;
    string[][] sepArray;
    int[][] sepWidthArray;
    int charHeight;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpdateMyFontProperties()
{
    this.actionStringArray = StringUtil.getInstance().getArrayInstance();
    this.keymappingBeginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.actionStringDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.inputDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
    this.sepArray = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
    this.sepWidthArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
}

this()
{
    this.jfields_UpdateMyFontProperties();
}
}

