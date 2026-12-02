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
module org_allbinary_logic_math_PrimitiveLongSingleton;

import jall;
static import org_allbinary_logic_string_StringMaker;

class PrimitiveLongSingleton : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    wchar[] UNK;
    byte[] NUMBER_ARRAY;
    wchar[] NUMBER_CHAR_ARRAY;
    wchar[][] NUMBER_CHAR_ARRAYS;
    wchar[] ZERO;
    private static __gshared PrimitiveLongSingleton jcell_instance;
    private static ref PrimitiveLongSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PrimitiveLongSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PrimitiveLongSingleton()
{
    this.UNK = jtyped(cast(wchar[])[cast(wchar) 'U', cast(wchar) 'n', cast(wchar) 'k']);
    this.NUMBER_ARRAY = jtyped(cast(byte[])[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]);
    this.NUMBER_CHAR_ARRAY = jtyped(cast(wchar[])[cast(wchar) '0', cast(wchar) '1', cast(wchar) '2', cast(wchar) '3', cast(wchar) '4', cast(wchar) '5', cast(wchar) '6', cast(wchar) '7', cast(wchar) '8', cast(wchar) '9']);
    this.NUMBER_CHAR_ARRAYS = jtyped(cast(wchar[][])[jtyped(cast(wchar[])[cast(wchar) '0']), jtyped(cast(wchar[])[cast(wchar) '1']), jtyped(cast(wchar[])[cast(wchar) '2']), jtyped(cast(wchar[])[cast(wchar) '3']), jtyped(cast(wchar[])[cast(wchar) '4']), jtyped(cast(wchar[])[cast(wchar) '5']), jtyped(cast(wchar[])[cast(wchar) '6']), jtyped(cast(wchar[])[cast(wchar) '7']), jtyped(cast(wchar[])[cast(wchar) '8']), jtyped(cast(wchar[])[cast(wchar) '9'])]);
    this.ZERO = jtyped(cast(wchar[])[this.NUMBER_CHAR_ARRAY[0]]);
}

this()
{
    this.jfields_PrimitiveLongSingleton();
}
    

    static PrimitiveLongSingleton getInstance()
    {
        return PrimitiveLongSingleton.instance;
    }
    

    byte getNumberFromChar(wchar numberAsChar)
    {
        int size = cast(int) this.NUMBER_CHAR_ARRAY.length;
        for (int index = 0; index < size; index++) {
            if (this.NUMBER_CHAR_ARRAY[index] == numberAsChar) {
                return this.NUMBER_ARRAY[index];
            }
        }
        throw jthrowable(new JException(jstr(new StringMaker().append("numberAsChar was not in array: ").appendchar(numberAsChar))));
    }
}

