// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ImmutableBasicArrayList INHERIT BasicArrayListS
   VAR f_name
   METHOD initFields_ImmutableBasicArrayList()
   METHOD jinit_ImmutableBasicArrayList_2(l_name, l_size)
   METHOD add_1(l_e)
   METHOD addAt_2(l_index, l_element)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ImmutableBasicArrayList_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImmutableBasicArrayList_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImmutableBasicArrayList_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImmutableBasicArrayList_jstatics
   RETURN Self

METHOD initFields_ImmutableBasicArrayList() CLASS ImmutableBasicArrayList
   ImmutableBasicArrayList_jcls()
   RETURN Self

    
METHOD jinit_ImmutableBasicArrayList_2(l_name, l_size) CLASS ImmutableBasicArrayList
        ::BasicArrayListS:jinit_BasicArrayListS_1( l_size )
        ::initFields_ImmutableBasicArrayList()
        Self:f_name := l_name
   RETURN Self

    
METHOD add_1(l_e) CLASS ImmutableBasicArrayList
        ForcedLogUtil_jcls():log_2( Self:f_name, Self )
        RETURN .T.

    
METHOD addAt_2(l_index, l_element) CLASS ImmutableBasicArrayList
        ForcedLogUtil_jcls():log_2( Self:f_name, Self )
    RETURN NIL

    
METHOD toString_0() CLASS ImmutableBasicArrayList
        RETURN Self:f_name



