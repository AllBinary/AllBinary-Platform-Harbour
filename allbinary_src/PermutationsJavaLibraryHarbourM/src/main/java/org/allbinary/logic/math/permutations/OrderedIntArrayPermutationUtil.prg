// Generated Code Do Not Modify
// package org.allbinary.logic.math.permutations
#include "hbclass.ch"

CREATE CLASS OrderedIntArrayPermutationUtil INHERIT JObject
   VAR f_TOTAL_ITERATIONS_TABLE
   VAR f_FINISHED
   MESSAGE initFields_OrderedIntArrayPermutationUtil METHOD jm1()
   MESSAGE jinit_OrderedIntArrayPermutationUtil_0 METHOD jm2()
   METHOD getNext_1(l_data)
   METHOD swap_3(l_data, l_a, l_b)
   METHOD factorial_1(l_dataLength)
   METHOD generate_2(l_data, l_visitor)
ENDCLASS

CREATE CLASS OrderedIntArrayPermutationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION OrderedIntArrayPermutationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderedIntArrayPermutationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderedIntArrayPermutationUtil_jstatics
    ::f_instance := OrderedIntArrayPermutationUtil():jinit_OrderedIntArrayPermutationUtil_0()
   RETURN Self

METHOD jm1() CLASS OrderedIntArrayPermutationUtil
   OrderedIntArrayPermutationUtil_jcls()
    ::f_TOTAL_ITERATIONS_TABLE := e"Total Iterations: "
    ::f_FINISHED := e"\nFINISHED"
   RETURN Self

    
METHOD getInstance_0() CLASS OrderedIntArrayPermutationUtil_jstatics
        RETURN OrderedIntArrayPermutationUtil_jcls():f_instance

    
METHOD jm2() CLASS OrderedIntArrayPermutationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OrderedIntArrayPermutationUtil()
   RETURN Self

    
METHOD getNext_1(l_data) CLASS OrderedIntArrayPermutationUtil
   LOCAL l_length, l_i, l_j
        l_length := Len( l_data )
        l_i := JR_I32( l_length - 1 )
        DO WHILE ( l_data[ JR_I32( l_i - 1 ) + 1 ] >= l_data[ l_i + 1 ] )
            l_i := JR_I32( l_i - 1 )
        ENDDO
        l_j := l_length
        DO WHILE ( l_data[ JR_I32( l_j - 1 ) + 1 ] <= l_data[ JR_I32( l_i - 1 ) + 1 ] )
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

    
METHOD swap_3(l_data, l_a, l_b) CLASS OrderedIntArrayPermutationUtil
   LOCAL l_temp
        l_temp := l_data[ l_a + 1 ]
        l_data[ l_a + 1 ] := l_data[ l_b + 1 ]
        l_data[ l_b + 1 ] := l_temp
    RETURN NIL

    
METHOD factorial_1(l_dataLength) CLASS OrderedIntArrayPermutationUtil
   LOCAL l_temp, l_i, jvforN67712
        l_temp := 1
        IF ( l_dataLength > 1 )
            l_i := 1
            jvforN67712 := .T.
            DO WHILE IIF( jvforN67712, ( jvforN67712 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i <= l_dataLength ) )
                l_temp := JR_I64( l_temp * l_i )
            ENDDO
        ENDIF
        RETURN l_temp

    
METHOD generate_2(l_data, l_visitor) CLASS OrderedIntArrayPermutationUtil
   LOCAL l_iterations, l_count, jvforN68003
        l_iterations := ::factorial_1( Len( l_data ) )
        System_jcls():f_out:print_1( Self:f_TOTAL_ITERATIONS_TABLE )
        System_jcls():f_out:println_1( l_iterations )
        l_count := 0
        jvforN68003 := .T.
        DO WHILE IIF( jvforN68003, ( jvforN68003 := .F., .T. ), ( l_count++, .T. ) ) .AND. ( ( l_count < JR_I64( l_iterations - 1 ) ) )
            ::getNext_1( l_data )
            l_visitor:visit_1( Self )
        ENDDO
        System_jcls():f_out:println_1( Self:f_FINISHED )
    RETURN NIL

    
METHOD main_1(l_args) CLASS OrderedIntArrayPermutationUtil_jstatics
   LOCAL l_TOTAL, l_data, l_i, jvforN68340, l_permutationVisitor, l_ORIGINAL_DATA_LABEL
        l_TOTAL := 3
        l_data := JR_NewArray( l_TOTAL, 0 )
        l_i := 0
        jvforN68340 := .T.
        DO WHILE IIF( jvforN68340, ( jvforN68340 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_TOTAL ) )
            l_data[ l_i + 1 ] := l_i
        ENDDO
        l_permutationVisitor := IntPermutationVisitor():jinit_IntPermutationVisitor_1( l_data )
        l_ORIGINAL_DATA_LABEL := e"Original Data: "
        System_jcls():f_out:print_1( l_ORIGINAL_DATA_LABEL )
        l_permutationVisitor:print_2( l_data, StringMaker():jinit_StringMaker_0() )
        OrderedIntArrayPermutationUtil_jcls():getInstance_0():generate_2( l_data, l_permutationVisitor )
    RETURN NIL



