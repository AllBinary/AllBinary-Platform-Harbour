// Generated Code Do Not Modify
// package org.allbinary.emulator.swt
#include "hbclass.ch"

CREATE CLASS SWTProcessorUtil INHERIT JObject
   VAR f_swtProcessor
   METHOD initFields_SWTProcessorUtil()
   METHOD jinit_SWTProcessorUtil_0()
ENDCLASS

CREATE CLASS SWTProcessorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SWTProcessorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTProcessorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTProcessorUtil_jstatics
    ::f_instance := SWTProcessorUtil():jinit_SWTProcessorUtil_0()
   RETURN Self

METHOD initFields_SWTProcessorUtil() CLASS SWTProcessorUtil
   SWTProcessorUtil_jcls()
    ::f_swtProcessor := SWTProcessor_jcls():getInstance_0()
   RETURN Self

METHOD jinit_SWTProcessorUtil_0() CLASS SWTProcessorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SWTProcessorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS SWTProcessorUtil_jstatics
        RETURN SWTProcessorUtil_jcls():f_instance



