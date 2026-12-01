// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS Processor INHERIT JObject
   METHOD initFields_Processor()
   METHOD jinit_Processor_0()
   METHOD process_0()
   METHOD processt_1(l_timeDelta)
ENDCLASS

CREATE CLASS Processor_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Processor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Processor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Processor_jstatics
    ::f_SINGLETON := Processor():jinit_Processor_0()
   RETURN Self

METHOD initFields_Processor() CLASS Processor
   Processor_jcls()
   RETURN Self

METHOD jinit_Processor_0() CLASS Processor
   ::JObject:jinit_JObject_0()
   ::initFields_Processor()
   RETURN Self

    
METHOD getInstance_0() CLASS Processor_jstatics
        RETURN Processor_jcls():f_SINGLETON

    
METHOD process_0() CLASS Processor
    RETURN NIL

    
METHOD processt_1(l_timeDelta) CLASS Processor
    RETURN NIL



