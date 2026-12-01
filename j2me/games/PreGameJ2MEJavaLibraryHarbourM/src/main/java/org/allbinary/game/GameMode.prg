// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameMode INHERIT JObject
   VAR f_name
   METHOD initFields_GameMode()
   METHOD jinit_GameMode_1(l_name)
   METHOD setName_1(l_name)
   METHOD getName_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameMode_jstatics
   VAR f_NONE
   VAR f_SERVER
   VAR f_CLIENT
   METHOD jclinit()
ENDCLASS

FUNCTION GameMode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMode_jstatics
    ::f_NONE := GameMode():jinit_GameMode_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
    ::f_SERVER := GameMode():jinit_GameMode_1( e"Server" )
    ::f_CLIENT := GameMode():jinit_GameMode_1( e"Client" )
   RETURN Self

METHOD initFields_GameMode() CLASS GameMode
   GameMode_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_GameMode_1(l_name) CLASS GameMode
   ::JObject:jinit_JObject_0()
   ::initFields_GameMode()
        ::setName_1( l_name )
   RETURN Self

    
METHOD setName_1(l_name) CLASS GameMode
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS GameMode
        RETURN Self:f_name

    
METHOD toString_0() CLASS GameMode
        RETURN ::getName_0()



