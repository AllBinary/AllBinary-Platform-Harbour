// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS PlayerType INHERIT JObject
   VAR f_id INIT 0
   VAR f_name
   METHOD initFields_PlayerType()
   METHOD jinit_PlayerType_2(l_name, l_value)
   METHOD getId_0()
   METHOD getName_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS PlayerType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerType_jstatics
   RETURN Self

METHOD initFields_PlayerType() CLASS PlayerType
   PlayerType_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_PlayerType_2(l_name, l_value) CLASS PlayerType
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerType()
        Self:f_name := l_name
        Self:f_id := l_value
   RETURN Self

    
METHOD getId_0() CLASS PlayerType
        RETURN Self:f_id

    
METHOD getName_0() CLASS PlayerType
        RETURN Self:f_name

    
METHOD toString_0() CLASS PlayerType
        RETURN ::getName_0()



