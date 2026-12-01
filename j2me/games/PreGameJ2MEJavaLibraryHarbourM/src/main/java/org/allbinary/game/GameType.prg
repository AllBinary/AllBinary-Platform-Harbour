// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameType INHERIT JObject
   VAR f_name
   METHOD initFields_GameType()
   METHOD jinit_GameType_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameType_jstatics
   RETURN Self

METHOD initFields_GameType() CLASS GameType
   GameType_jcls()
   RETURN Self

    
METHOD jinit_GameType_1(l_name) CLASS GameType
   ::JObject:jinit_JObject_0()
   ::initFields_GameType()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS GameType
        RETURN Self:f_name



