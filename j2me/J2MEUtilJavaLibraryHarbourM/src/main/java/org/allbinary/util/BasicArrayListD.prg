// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS BasicArrayListD INHERIT BasicArrayListS
   METHOD initFields_BasicArrayListD()
   METHOD jinit_BasicArrayListD_0()
ENDCLASS

CREATE CLASS BasicArrayListD_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListD_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListD_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListD_jstatics
   RETURN Self

METHOD initFields_BasicArrayListD() CLASS BasicArrayListD
   BasicArrayListD_jcls()
   RETURN Self

    
METHOD jinit_BasicArrayListD_0() CLASS BasicArrayListD
        ::BasicArrayListS:jinit_BasicArrayListS_1( 7 )
        ::initFields_BasicArrayListD()
   RETURN Self



