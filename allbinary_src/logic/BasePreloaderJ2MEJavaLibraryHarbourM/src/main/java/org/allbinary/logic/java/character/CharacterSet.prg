// Generated Code Do Not Modify
// package org.allbinary.logic.java.character
#include "hbclass.ch"

CREATE CLASS CharacterSet INHERIT JObject
   METHOD initFields_CharacterSet()
   METHOD jinit_CharacterSet_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS CharacterSet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CharacterSet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CharacterSet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CharacterSet_jstatics
   RETURN Self

METHOD initFields_CharacterSet() CLASS CharacterSet
   CharacterSet_jcls()
   RETURN Self

    
METHOD jinit_CharacterSet_0() CLASS CharacterSet
   ::JObject:jinit_JObject_0()
   ::initFields_CharacterSet()
   RETURN Self

    
METHOD toString_0() CLASS CharacterSet
        RETURN e"Default Character Set: Empty Implementation"



