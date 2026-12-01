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
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Memory: Free: " )
        l_stringBuffer:appendlong_1( Runtime_jcls():getRuntime_0():freeMemory_0() )
        l_stringBuffer:append_1( e" Max: " )
        l_stringBuffer:appendlong_1( Runtime_jcls():getRuntime_0():maxMemory_0() )
        l_stringBuffer:append_1( e" Total: " )
        l_stringBuffer:appendlong_1( Runtime_jcls():getRuntime_0():totalMemory_0() )
        RETURN l_stringBuffer:toString_0()



