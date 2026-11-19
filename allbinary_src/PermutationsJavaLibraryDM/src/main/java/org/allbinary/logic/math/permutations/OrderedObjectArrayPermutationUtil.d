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
module org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil;

import jall;
static import java_util_Arrays;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_logic_math_permutations_ComparableObject;
static import org_allbinary_logic_math_permutations_ObjectPermutationVisitor;

class OrderedObjectArrayPermutationUtil : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias ComparableObject = org_allbinary_logic_math_permutations_ComparableObject.ComparableObject;
    alias ObjectPermutationVisitor = org_allbinary_logic_math_permutations_ObjectPermutationVisitor.ObjectPermutationVisitor;
    private string TOTAL_ITERATIONS_TABLE = "Total Iterations: ";
    private string FINISHED = "\nFINISHED";
    private static __gshared OrderedObjectArrayPermutationUtil jcell_instance;
    private static ref OrderedObjectArrayPermutationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OrderedObjectArrayPermutationUtil();
}
    

    static OrderedObjectArrayPermutationUtil getInstance()
    {
        return OrderedObjectArrayPermutationUtil.instance;
    }
    

    this()
    {
    }
    

    void getNext(JObject[] data)
    {
        int length = cast(int) data.length;
        int i = length - 1;
        TsUtil tsUtil = TsUtil.getInstance();
        while (tsUtil.hashCode(data[i - 1]) >= tsUtil.hashCode(data[i])) {
            i = i - 1;
        }
        int j = length;
        while (tsUtil.hashCode(data[j - 1]) <= tsUtil.hashCode(data[i - 1])) {
            j = j - 1;
        }
        this.swap(data, i - 1, j - 1);
        i++;
        j = length;
        while (i < j) {
            this.swap(data, i - 1, j - 1);
            i++;
            j--;
        }
    }
    

    void swap(JObject[] data, int a, int b)
    {
        JObject temp = data[a];
        data[a] = data[b];
        data[b] = temp;
    }
    

    long factorial(int dataLength)
    {
        long temp = 1L;
        if (dataLength > 1) {
            for (int i = 1; i <= dataLength; i++) {
                temp *= cast(long) (i);
            }
        }
        return temp;
    }
    

    void generate(JObject[] data, Visitor visitor)
    {
        long iterations = this.factorial(cast(int) data.length);
        System.out_print(this.TOTAL_ITERATIONS_TABLE);
        System.out_println(jstr(iterations));
        for (long count = 0L; count < iterations - 1L; count++) {
            this.getNext(data);
            visitor.visit(this);
        }
        System.out_println(this.FINISHED);
    }
    

    static void main(string[] args)
    {
        int TOTAL = 7;
        JObject[] data = new JObject[](TOTAL);
        for (int i = 0; i < TOTAL; i++) {
            data[i] = new ComparableObject();
        }
        Arrays.sort(data);
        ObjectPermutationVisitor permutationVisitor = new ObjectPermutationVisitor(data);
        string ORIGINAL_DATA_LABEL = "Original Data: ";
        System.out_print(ORIGINAL_DATA_LABEL);
        permutationVisitor.visit(jbox(data));
        OrderedObjectArrayPermutationUtil.getInstance().generate(data, permutationVisitor);
    }
}

