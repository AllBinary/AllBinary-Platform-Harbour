// Generated Code Do Not Modify
// package org.allbinary.logic.math.permutations
#include "hbclass.ch"

CREATE CLASS OrderedObjectArrayPermutationUtil INHERIT JObject
   VAR f_TOTAL_ITERATIONS_TABLE
   VAR f_FINISHED
   MESSAGE initFields_OrderedObjectArrayPermutationUtil METHOD jm1()
   MESSAGE jinit_OrderedObjectArrayPermutationUtil_0 METHOD jm2()
   METHOD getNext_1(l_data)
   METHOD swap_3(l_data, l_a, l_b)
   METHOD factorial_1(l_dataLength)
   METHOD generate_2(l_data, l_visitor)
ENDCLASS

CREATE CLASS OrderedObjectArrayPermutationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION OrderedObjectArrayPermutationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderedObjectArrayPermutationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderedObjectArrayPermutationUtil_jstatics
    ::f_instance := OrderedObjectArrayPermutationUtil():jinit_OrderedObjectArrayPermutationUtil_0()
   RETURN Self

METHOD jm1() CLASS OrderedObjectArrayPermutationUtil
   OrderedObjectArrayPermutationUtil_jcls()
    ::f_TOTAL_ITERATIONS_TABLE := e"Total Iterations: "
    ::f_FINISHED := e"\nFINISHED"
   RETURN Self

    
METHOD getInstance_0() CLASS OrderedObjectArrayPermutationUtil_jstatics
        RETURN OrderedObjectArrayPermutationUtil_jcls():f_instance

    
METHOD jm2() CLASS OrderedObjectArrayPermutationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OrderedObjectArrayPermutationUtil()
   RETURN Self

    
METHOD getNext_1(l_data) CLASS OrderedObjectArrayPermutationUtil
   LOCAL l_length, l_i, l_tsUtil, l_j
        l_length := Len( l_data )
        l_i := JR_I32( l_length - 1 )
        l_tsUtil := TsUtil_jcls():getInstance_0()
        DO WHILE ( l_tsUtil:hashCode_1( l_data[ JR_I32( l_i - 1 ) + 1 ] ) >= l_tsUtil:hashCode_1( l_data[ l_i + 1 ] ) )
            l_i := JR_I32( l_i - 1 )
        ENDDO
        l_j := l_length
        DO WHILE ( l_tsUtil:hashCode_1( l_data[ JR_I32( l_j - 1 ) + 1 ] ) <= l_tsUtil:hashCode_1( l_data[ JR_I32( l_i - 1 ) + 1 ] ) )
            l_j := JR_I32( l_j - 1 )
        ENDDO
        ::swap_3( l_data, JR_I32( l_i - 1 ), JR_I32( l_j - 1 ) )
        l_i++
        l_j := l_length
        DO WHILE ( l_i < l_j )
            ::swap_3( l_data, JR_I32( l_i - 1 ), JR_I32( l_j - 1 ) )
            l_i++
            l_j--
        ENDDO
    RETURN NIL

    
METHOD swap_3(l_data, l_a, l_b) CLASS OrderedObjectArrayPermutationUtil
   LOCAL l_temp
        l_temp := l_data[ l_a + 1 ]
        l_data[ l_a + 1 ] := l_data[ l_b + 1 ]
        l_data[ l_b + 1 ] := l_temp
    RETURN NIL

    
METHOD factorial_1(l_dataLength) CLASS OrderedObjectArrayPermutationUtil
   LOCAL l_temp, l_i, jvforN68050
        l_temp := 1
        IF ( l_dataLength > 1 )
            l_i := 1
            jvforN68050 := .T.
            DO WHILE IIF( jvforN68050, ( jvforN68050 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i <= l_dataLength ) )
                l_temp := JR_I64( l_temp * l_i )
            ENDDO
        ENDIF
        RETURN l_temp

    
METHOD generate_2(l_data, l_visitor) CLASS OrderedObjectArrayPermutationUtil
   LOCAL l_iterations, l_count, jvforN68341
        l_iterations := ::factorial_1( Len( l_data ) )
        System_jcls():f_out:print_1( Self:f_TOTAL_ITERATIONS_TABLE )
        System_jcls():f_out:println_1( l_iterations )
        l_count := 0
        jvforN68341 := .T.
        DO WHILE IIF( jvforN68341, ( jvforN68341 := .F., .T. ), ( l_count++, .T. ) ) .AND. ( ( l_count < JR_I64( l_iterations - 1 ) ) )
            ::getNext_1( l_data )
            l_visitor:visit_1( Self )
        ENDDO
        System_jcls():f_out:println_1( Self:f_FINISHED )
    RETURN NIL

    
METHOD main_1(l_args) CLASS OrderedObjectArrayPermutationUtil_jstatics
   LOCAL l_TOTAL, l_data, l_i, jvforN68694, l_permutationVisitor, l_ORIGINAL_DATA_LABEL
        l_TOTAL := 7
        l_data := JR_NewArray( l_TOTAL, NIL )
        l_i := 0
        jvforN68694 := .T.
        DO WHILE IIF( jvforN68694, ( jvforN68694 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_TOTAL ) )
            l_data[ l_i + 1 ] := ComparableObject():jinit_ComparableObject_0()
        ENDDO
        Arrays_jcls():sort_1( l_data )
        l_permutationVisitor := ObjectPermutationVisitor():jinit_ObjectPermutationVisitor_1( l_data )
        l_ORIGINAL_DATA_LABEL := e"Original Data: "
        System_jcls():f_out:print_1( l_ORIGINAL_DATA_LABEL )
        l_permutationVisitor:visit_1( l_data )
        OrderedObjectArrayPermutationUtil_jcls():getInstance_0():generate_2( l_data, l_permutationVisitor )
    RETURN NIL



