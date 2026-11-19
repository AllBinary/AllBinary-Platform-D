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
module org_allbinary_logic_math_SmallLongFactory;

import jall;

class SmallLongFactory : JObjectBase
{
    int NEGATIVE_MAX = 500;
    int POSITIVE_MAX = 0x2D1;
    private Long[] INTEGER_ARRAY;
    private string[] STRING_ARRAY;
    int MIN = 0;
    int lastMin = 0;
    int lastNegativeMin = 0;
    private static __gshared SmallLongFactory jcell_instance;
    private static ref SmallLongFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SmallLongFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SmallLongFactory()
{
    this.INTEGER_ARRAY = new Long[](this.NEGATIVE_MAX + this.POSITIVE_MAX);
    this.STRING_ARRAY = new string[](this.NEGATIVE_MAX + this.POSITIVE_MAX);
}
    

    static SmallLongFactory getInstance()
    {
        return SmallLongFactory.instance;
    }
    

    void initWithRange(int value, int negativeValue)
    {
        for (int index = value - 1; index >= this.lastMin; index--) {
            this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = new Long(index);
        }
        for (int index = negativeValue - 1; index >= this.lastNegativeMin; index--) {
            this.INTEGER_ARRAY[index] = new Long(-index);
        }
        if (this.lastMin < value) {
            this.lastMin = value;
            this.MIN = value;
        }
        if (this.lastNegativeMin < negativeValue) {
            this.lastNegativeMin = negativeValue;
        }
    }
    

    void init_()
    {
        if (this.INTEGER_ARRAY[0] is null) {
            if (this.lastMin < this.POSITIVE_MAX || this.lastNegativeMin < this.NEGATIVE_MAX) {
                for (int index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--) {
                    this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = new Long(index);
                }
                for (int index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--) {
                    this.INTEGER_ARRAY[index] = new Long(-index);
                }
                this.lastMin = this.POSITIVE_MAX;
                this.lastNegativeMin = this.NEGATIVE_MAX;
            }
        }
    }
    

    this()
    {
        this.jfields_SmallLongFactory();
    }
    

    Long getInstanceNoThrow(long index)
    {
        if (index + cast(long) (this.NEGATIVE_MAX) > cast(long) (cast(int) this.INTEGER_ARRAY.length - 1)) {
            return this.INTEGER_ARRAY[-1 + this.NEGATIVE_MAX];
        }
        return this.INTEGER_ARRAY[(cast(int) (index)) + this.NEGATIVE_MAX];
    }
    

    string getString(int index)
    {
        int i = index + this.NEGATIVE_MAX;
        if (this.STRING_ARRAY[i] is null) {
            this.STRING_ARRAY[i] = jstr(this.INTEGER_ARRAY[i]);
        }
        return this.STRING_ARRAY[i];
    }
}

