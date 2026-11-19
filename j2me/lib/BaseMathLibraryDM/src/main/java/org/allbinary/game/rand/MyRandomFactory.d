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
module org_allbinary_game_rand_MyRandomFactory;

import jall;
static import java_util_Random;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

//Do not use in client code for money related things.
class MyRandomFactory : JObjectBase
{
    alias Random = java_util_Random.Random;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private MathUtil mathUtil;
    private Random rand;
    private static __gshared MyRandomFactory jcell_instance;
    private static ref MyRandomFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MyRandomFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MyRandomFactory()
{
    this.mathUtil = MathUtil.getInstance();
}
    

    static MyRandomFactory getInstance()
    {
        return MyRandomFactory.instance;
    }
    

    this()
    {
        this.jfields_MyRandomFactory();
        this.rand = new Random(System.currentTimeMillis());
    }
    

    void setSeed(long seed)
    {
        this.rand = new Random(seed);
    }
    

    int getNextInt(int range)
    {
        int div = (Integer.MAX_VALUE / range) + 1;
        return (this.rand.nextInt() / div);
    }
    

    int getAbsoluteNextInt(int range)
    {
        return this.mathUtil.abs(this.getNextInt(range));
    }
    

    int getAbsoluteNextIntAllowZero(int range)
    {
        if (range == 0) {
            return 0;
        } else {
            return this.mathUtil.abs(this.getNextInt(range));
        }
        return 0;
    }
    

    void shuffle(int[] intArray)
    {
        this.shuffleTotal(intArray, cast(int) intArray.length * 7);
    }
    

    void shuffleTotal(int[] intArray, int shuffleTotal)
    {
        int size = cast(int) intArray.length;
        int randomIndex;
        int randomIndex2;
        int value;
        for (int index = 0; index < shuffleTotal; index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
        }
    }
    

    void shuffle2(int[] intArray, int[] intArray2)
    {
        this.shuffle2Total(intArray, intArray2, cast(int) intArray.length * 7);
    }
    

    void shuffle2Total(int[] intArray, int[] intArray2, int shuffleTotal)
    {
        int size = cast(int) intArray.length;
        int randomIndex;
        int randomIndex2;
        int value;
        int value2;
        for (int index = 0; index < shuffleTotal; index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[randomIndex];
            value2 = intArray2[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
            intArray2[randomIndex] = intArray2[randomIndex2];
            intArray2[randomIndex2] = value2;
        }
    }
    

    static void main(string[] args)
    {
        MyRandomFactory randomFactory = MyRandomFactory.getInstance();
        StringMaker stringBuilder = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        int size2 = 100;
        for (int index = 0; index < size2; index++) {
            stringBuilder.appendint(randomFactory.getAbsoluteNextInt(3)).append(commonSeps.COMMA);
        }
        System.out_println(jstr(stringBuilder));
        stringBuilder.delete_(0, stringBuilder.length());
        int[] intArray = new int[](52);
        int[] intArray2 = new int[](52);
        int size = cast(int) intArray.length;
        for (int index = 0; index < size; index++) {
            intArray[index] = index;
            intArray2[index] = index;
        }
        randomFactory.shuffle2(intArray, intArray2);
        for (int index = 0; index < size; index++) {
            stringBuilder.appendint(intArray[index]).append(commonSeps.COMMA);
        }
        System.out_println(jstr(stringBuilder));
        stringBuilder.delete_(0, stringBuilder.length());
        for (int index = 0; index < size; index++) {
            stringBuilder.appendint(intArray2[index]).append(commonSeps.COMMA);
        }
        System.out_println(jstr(stringBuilder));
        bool found;
        for (int index = 0; index < size; index++) {
            found = false;
            for (int index2 = 0; index2 < size; index2++) {
                if (intArray[index2] == index) {
                    found = true;
                }
            }
            if (!found) {
                throw jthrowable(new JRuntimeException());
            }
        }
    }
}

