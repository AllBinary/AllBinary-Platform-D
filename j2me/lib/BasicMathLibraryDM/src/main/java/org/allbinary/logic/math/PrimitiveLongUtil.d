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
module org_allbinary_logic_math_PrimitiveLongUtil;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_logic_math_MathUtil;

class PrimitiveLongUtil : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    LogUtil logUtil;
    private int powerOfTen;
    private int maxValue;
    private int maxDigits;
    private wchar[] charArray;
    private int currentTotalDigits;
    private PrimitiveLongSingleton primitiveLongSingleton;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PrimitiveLongUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.primitiveLongSingleton = PrimitiveLongSingleton.getInstance();
}
    

    static PrimitiveLongUtil createPowerOfTen(int powerOfTen)
    {
        PrimitiveLongUtil primitiveLongUtil = new PrimitiveLongUtil(powerOfTen, NullUtil.getInstance().NULL_OBJECT);
        if (powerOfTen % 10 != 0) {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, new JException("Max must be power of 10"));
        }
        return primitiveLongUtil;
    }
    

    this(int powerOfTen, JObject unused)
    {
        this.jfields_PrimitiveLongUtil();
        this.maxDigits = MathUtil.getInstance().getTotalDigits(powerOfTen);
        this.powerOfTen = powerOfTen;
        this.maxValue = (powerOfTen * 10) - 1;
        this.charArray = jnewArray!(wchar[])(this.maxDigits);
    }
    

    wchar[] getCharArray(int value)
    {
        if (value < 10) {
            this.setCurrentTotalDigits(1);
            return this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[value];
        }
        if (value > this.maxValue) {
            this.setCurrentTotalDigits(3);
            return this.primitiveLongSingleton.UNK;
        }
        int index = 0;
        int div = this.powerOfTen;
        int lastValue = 0;
        while (div >= 1) {
            int digit = (value - lastValue) / div;
            if (digit >= 0 && digit < 10) {
                if (digit == 0 && index == 0) {
                } else {
                    this.charArray[index++] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[digit];
                }
                lastValue += digit * div;
            }
            div = div / 10;
        }
        this.setCurrentTotalDigits(index);
        return this.charArray;
    }
    

    private void setCurrentTotalDigits(int currentTotalDigits)
    {
        this.currentTotalDigits = currentTotalDigits;
    }
    

    int getCurrentTotalDigits()
    {
        return this.currentTotalDigits;
    }
    

    int getMaxDigits()
    {
        return this.maxDigits;
    }
}

