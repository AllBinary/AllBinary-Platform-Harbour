// Generated Code Do Not Modify
// package org.allbinary.logic.math.permutations
#include "hbclass.ch"

CREATE CLASS IntPermutationVisitor INHERIT Visitor
   VAR f_data
   VAR f_stringBuilder
   METHOD initFields_IntPermutationVisitor()
   METHOD jinit_IntPermutationVisitor_1(l_data)
   METHOD visit_1(l_anyType)
   METHOD print_1(l_data)
   METHOD print_2(l_data, l_stringBuilder)
ENDCLASS

CREATE CLASS IntPermutationVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IntPermutationVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntPermutationVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntPermutationVisitor_jstatics
   RETURN Self

METHOD initFields_IntPermutationVisitor() CLASS IntPermutationVisitor
   IntPermutationVisitor_jcls()
    ::f_stringBuilder := StringMaker():jinit_StringMaker_0()
   RETURN Self

    
METHOD jinit_IntPermutationVisitor_1(l_data) CLASS IntPermutationVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_IntPermutationVisitor()
        Self:f_data := l_data
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS IntPermutationVisitor
        Self:f_stringBuilder:delete_2( 0, ::f_stringBuilder:length_0() )
        ::print_2( Self:f_data, ::f_stringBuilder )
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT

    
METHOD print_1(l_data) CLASS IntPermutationVisitor
   LOCAL l_stringBuilder
        l_stringBuilder := StringMaker():jinit_StringMaker_0()
        ::print_2( l_data, l_stringBuilder )
    RETURN NIL

    
METHOD print_2(l_data, l_stringBuilder) CLASS IntPermutationVisitor
   LOCAL l_commonSeps, l_size, l_i, jvforN67429
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_size := Len( l_data )
        l_i := 0
        jvforN67429 := .T.
        DO WHILE IIF( jvforN67429, ( jvforN67429 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_stringBuilder:appendint_1( l_data[ l_i + 1 ] )
            l_stringBuilder:append_1( l_commonSeps:f_SPACE )
        ENDDO
        System_jcls():f_out:println_1( l_stringBuilder:toString_0() )
    RETURN NIL



