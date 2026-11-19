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
module org_allbinary_logic_math_SmallIntegerSingletonFactory;

import jall;
static import org_allbinary_AndroidUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;

class SmallIntegerSingletonFactory : JObjectBase
{
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    int NEGATIVE_MAX = 500;
    int POSITIVE_MAX = 0x2D1;
    private Integer[] INTEGER_ARRAY;
    private string[] STRING_ARRAY;
    private int MIN = 0;
    private int lastMin = 0;
    private int lastNegativeMin = 0;
    private static __gshared SmallIntegerSingletonFactory jcell_instance;
    private static ref SmallIntegerSingletonFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SmallIntegerSingletonFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SmallIntegerSingletonFactory()
{
    this.INTEGER_ARRAY = new Integer[](this.NEGATIVE_MAX + this.POSITIVE_MAX);
    this.STRING_ARRAY = new string[](this.NEGATIVE_MAX + this.POSITIVE_MAX);
}
    

    static SmallIntegerSingletonFactory getInstance()
    {
        return SmallIntegerSingletonFactory.instance;
    }
    

    int getMin()
    {
        int minAllowed = this.getMinAllowed();
        if (this.MIN <= minAllowed) {
            if (J2MEUtil.isJ2ME()) {
            } else if (AndroidUtil.isAndroid()) {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(jstr(new StringMaker().append("Android InputFactory was initialized before GameMidlet: ").appendint(this.MIN)), this, "getMin");
                this.initWithRange(0x291, 6);
            } else {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(jstr(new StringMaker().append("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ").appendint(this.MIN)), this, "getMin");
                this.initWithRange(0x2D0, 6);
            }
        }
        if (this.MIN <= minAllowed) {
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put("This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", new JException());
        }
        return this.MIN;
    }
    

    private int getMinAllowed()
    {
        if (J2MEUtil.isJ2ME()) {
            return 0;
        } else {
            if (AndroidUtil.isAndroid()) {
                return 0x101;
            } else {
                return 23;
            }
        }
        return 0;
    }
    

    void initWithRange(int value, int negativeValue)
    {
        for (int index = value - 1; index >= this.lastMin; index--) {
            this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = new Integer(index);
        }
        for (int index = negativeValue - 1; index >= this.lastNegativeMin; index--) {
            this.INTEGER_ARRAY[index] = new Integer(-index);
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
        if (this.lastMin < this.POSITIVE_MAX || this.lastNegativeMin < this.NEGATIVE_MAX) {
            for (int index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--) {
                this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = new Integer(index);
            }
            for (int index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--) {
                this.INTEGER_ARRAY[index] = new Integer(-index);
            }
            this.lastMin = this.POSITIVE_MAX;
            this.MIN = this.lastMin;
            this.lastNegativeMin = this.NEGATIVE_MAX;
        }
    }
    

    this()
    {
        this.jfields_SmallIntegerSingletonFactory();
        this.initWithRange(23, 0);
    }
    

    Integer getAt(int index)
    {
        return this.INTEGER_ARRAY[index + this.NEGATIVE_MAX];
    }
    

    Integer getAtNoThrow(int index)
    {
        if (index + this.NEGATIVE_MAX > cast(int) this.INTEGER_ARRAY.length - 1) {
            return this.INTEGER_ARRAY[-1 + this.NEGATIVE_MAX];
        }
        return this.INTEGER_ARRAY[index + this.NEGATIVE_MAX];
    }
    

    Integer createInstance(int index)
    {
        Integer integer = this.getAt(index);
        if (integer is null) {
            integer = new Integer(index);
        }
        return integer;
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

