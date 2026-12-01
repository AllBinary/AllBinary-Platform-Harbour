// Generated Code Do Not Modify
// package org.allbinary.system
#include "hbclass.ch"

CREATE CLASS JMemory INHERIT JObject
   METHOD initFields_JMemory()
   METHOD jinit_JMemory_0()
ENDCLASS

CREATE CLASS JMemory_jstatics
   METHOD jclinit()
   METHOD getInfo_0()
ENDCLASS

FUNCTION JMemory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JMemory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JMemory_jstatics
   RETURN Self

METHOD initFields_JMemory() CLASS JMemory
   JMemory_jcls()
   RETURN Self

METHOD jinit_JMemory_0() CLASS JMemory
   ::JObject:jinit_JObject_0()
   ::initFields_JMemory()
   RETURN Self

    
METHOD getInfo_0() CLASS JMemory_jstatics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



