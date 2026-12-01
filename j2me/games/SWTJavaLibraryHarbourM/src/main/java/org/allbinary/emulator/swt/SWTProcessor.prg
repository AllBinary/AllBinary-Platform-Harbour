// Generated Code Do Not Modify
// package org.allbinary.emulator.swt
#include "hbclass.ch"

CREATE CLASS SWTProcessor INHERIT JObject
   VAR f_runnable
   METHOD initFields_SWTProcessor()
   METHOD jinit_SWTProcessor_0()
   METHOD process_1(l_display)
ENDCLASS

CREATE CLASS SWTProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SWTProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTProcessor_jstatics
    ::f_instance := SWTProcessor():jinit_SWTProcessor_0()
   RETURN Self

METHOD initFields_SWTProcessor() CLASS SWTProcessor
   SWTProcessor_jcls()
    ::f_runnable := NullRunnable_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS SWTProcessor_jstatics
        RETURN SWTProcessor_jcls():f_instance

    
METHOD jinit_SWTProcessor_0() CLASS SWTProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_SWTProcessor()
   RETURN Self

    
METHOD process_1(l_display) CLASS SWTProcessor
        l_display:sleep_0()
    RETURN NIL



