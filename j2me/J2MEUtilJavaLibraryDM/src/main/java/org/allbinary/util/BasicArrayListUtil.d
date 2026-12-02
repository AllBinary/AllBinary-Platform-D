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
module org_allbinary_util_BasicArrayListUtil;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_ImmutableBasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class BasicArrayListUtil : JObjectBase
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ImmutableBasicArrayList = org_allbinary_util_ImmutableBasicArrayList.ImmutableBasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList[][] NULL_ARRAY_OF_ARRAY;
    private MyRandomFactory myRandomFactory;
    private BasicArrayList immutableInstance;
    private static __gshared BasicArrayListUtil jcell_instance;
    private static ref BasicArrayListUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicArrayListUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicArrayListUtil()
{
    this.NULL_ARRAY_OF_ARRAY = new BasicArrayList[][](0, 0);
    this.myRandomFactory = MyRandomFactory.getInstance();
    this.immutableInstance = new ImmutableBasicArrayList("Immutable", 0);
}

this()
{
    this.jfields_BasicArrayListUtil();
}
    

    static BasicArrayListUtil getInstance()
    {
        return BasicArrayListUtil.instance;
    }
    

    JObject getRandom(BasicArrayList list)
    {
        int i_random = this.getRandomIndex(list);
        return jboxAny(list.objectArray[i_random]);
    }
    

    int getRandomIndex(BasicArrayList list)
    {
        return this.myRandomFactory.getAbsoluteNextInt(list.size());
    }
    

    void reverse(BasicArrayList list)
    {
        int lastMinusOneIndex = list.size() - 2;
        JObject temp;
        int size = lastMinusOneIndex / 2;
        int secondSwapIndex;
        for (int index = 0; index <= size; index++) {
            secondSwapIndex = lastMinusOneIndex - index;
            temp = list.removeAt(index);
            list.addAt(index, list.removeAt(secondSwapIndex));
            list.addAt(secondSwapIndex + 1, temp);
        }
    }
    

    string log(BasicArrayList list)
    {
        string S_LABEL = " s: ";
        int size = list.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(CommonLabels.getInstance().TOTAL_LABEL);
        stringBuffer.appendint(size);
        for (int index = size - 1; index >= 0; index--) {
            BasicArrayList usedList = jcast!(BasicArrayList)(list.objectArray[index]);
            stringBuffer.append(S_LABEL);
            stringBuffer.appendint(usedList.size());
        }
        return jstr(stringBuffer);
    }
    

    BasicArrayList getImmutableInstance()
    {
        return this.immutableInstance;
    }
    

    static void main(string[] args)
    {
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        BasicArrayList list = new BasicArrayListD();
        list.add(jbox(commonPhoneStrings.ONE));
        list.add(jbox(commonPhoneStrings.TWO));
        list.add(jbox(commonPhoneStrings.THREE));
        list.add(jbox(commonPhoneStrings.FOUR));
        list.add(jbox(commonPhoneStrings.FIVE));
        list.add(jbox(commonPhoneStrings.SIX));
        list.add(jbox(commonPhoneStrings.SEVEN));
        list.add(jbox(commonPhoneStrings.EIGHT));
        list.add(jbox(commonPhoneStrings.NINE));
        BasicArrayListUtil.getInstance().reverse(list);
        System.out_println(jstr(list));
    }
}

