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
module org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil;

import jall;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_permutations_IntPermutationVisitor;

class OrderedIntArrayPermutationUtil : JObjectBase
{
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias IntPermutationVisitor = org_allbinary_logic_math_permutations_IntPermutationVisitor.IntPermutationVisitor;
    private string TOTAL_ITERATIONS_TABLE = "Total Iterations: ";
    private string FINISHED = "\nFINISHED";
    private static __gshared OrderedIntArrayPermutationUtil jcell_instance;
    private static ref OrderedIntArrayPermutationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OrderedIntArrayPermutationUtil();
}
    

    static OrderedIntArrayPermutationUtil getInstance()
    {
        return OrderedIntArrayPermutationUtil.instance;
    }
    

    this()
    {
    }
    

    void getNext(int[] data)
    {
        int length = cast(int) data.length;
        int i = length - 1;
        while (data[i - 1] >= data[i]) {
            i = i - 1;
        }
        int j = length;
        while (data[j - 1] <= data[i - 1]) {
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
    

    void swap(int[] data, int a, int b)
    {
        int temp = data[a];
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
    

    void generate(int[] data, Visitor visitor)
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
        int TOTAL = 3;
        int[] data = new int[](TOTAL);
        for (int i = 0; i < TOTAL; i++) {
            data[i] = i;
        }
        IntPermutationVisitor permutationVisitor = new IntPermutationVisitor(data);
        string ORIGINAL_DATA_LABEL = "Original Data: ";
        System.out_print(ORIGINAL_DATA_LABEL);
        permutationVisitor.print(data, new StringMaker());
        OrderedIntArrayPermutationUtil.getInstance().generate(data, permutationVisitor);
    }
}

