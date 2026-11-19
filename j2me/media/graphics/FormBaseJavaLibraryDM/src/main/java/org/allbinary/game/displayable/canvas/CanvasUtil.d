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
module org_allbinary_game_displayable_canvas_CanvasUtil;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_string_CommonPhoneStrings;

class CanvasUtil : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    

    this()
    {
    }
    

    static string getKeyName(int key)
    {
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        if (key == Canvas.UP) {
            return commonPhoneStrings.UP;
        } else if (key == Canvas.DOWN) {
            return commonPhoneStrings.DOWN;
        } else if (key == Canvas.RIGHT) {
            return commonPhoneStrings.RIGHT;
        } else if (key == Canvas.LEFT) {
            return commonPhoneStrings.LEFT;
        } else if (key == Canvas.FIRE) {
            return commonPhoneStrings.FIRE;
        }
        return "UNKNOWN KEY";
    }
}

