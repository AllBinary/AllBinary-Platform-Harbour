// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletStrings INHERIT JObject
   VAR f_COMMAND_ACTION
   METHOD initFields_MidletStrings()
   METHOD jinit_MidletStrings_0()
ENDCLASS

CREATE CLASS MidletStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MidletStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletStrings_jstatics
    ::f_instance := MidletStrings():jinit_MidletStrings_0()
   RETURN Self

METHOD initFields_MidletStrings() CLASS MidletStrings
   MidletStrings_jcls()
    ::f_COMMAND_ACTION := e"commandAction"
   RETURN Self

METHOD jinit_MidletStrings_0() CLASS MidletStrings
   ::JObject:jinit_JObject_0()
   ::initFields_MidletStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS MidletStrings_jstatics
        RETURN MidletStrings_jcls():f_instance



