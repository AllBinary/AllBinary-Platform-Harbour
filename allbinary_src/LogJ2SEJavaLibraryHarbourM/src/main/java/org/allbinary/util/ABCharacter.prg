// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABCharacter INHERIT JObject
   METHOD initFields_ABCharacter()
   METHOD jinit_ABCharacter_0()
ENDCLASS

CREATE CLASS ABCharacter_jstatics
   METHOD jclinit()
   METHOD toString_1(l_ch)
ENDCLASS

FUNCTION ABCharacter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABCharacter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABCharacter_jstatics
   RETURN Self

METHOD initFields_ABCharacter() CLASS ABCharacter
   ABCharacter_jcls()
   RETURN Self

METHOD jinit_ABCharacter_0() CLASS ABCharacter
   ::JObject:jinit_JObject_0()
   ::initFields_ABCharacter()
   RETURN Self

    
METHOD toString_1(l_ch) CLASS ABCharacter_jstatics
        RETURN Character_jcls():toString_1( l_ch )



