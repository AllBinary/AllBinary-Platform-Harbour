// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS BasicArrayListS INHERIT BasicArrayList
   METHOD initFields_BasicArrayListS()
   METHOD jinit_BasicArrayListS_1(l_size)
ENDCLASS

CREATE CLASS BasicArrayListS_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListS_jstatics
   RETURN Self

METHOD initFields_BasicArrayListS() CLASS BasicArrayListS
   BasicArrayListS_jcls()
   RETURN Self

    
METHOD jinit_BasicArrayListS_1(l_size) CLASS BasicArrayListS
        ::BasicArrayList:jinit_BasicArrayList_1( NullUtil_jcls():getInstance_0():f_NULL_OBJECT_ARRAY )
        ::initFields_BasicArrayListS()
        IF ( l_size < 0 )
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_1( StringMaker():jinit_StringMaker_0():append_1( e"Init Size Exception: " ):appendint_1( l_size ):toString_0() ) ) )
        ENDIF
        Self:f_objectArray := JR_NewArray( l_size, NIL )
   RETURN Self



