// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameKeyUtil INHERIT JObject
   METHOD initFields_GameKeyUtil()
   METHOD jinit_GameKeyUtil_0()
   METHOD isDirectionKey_1(l_key)
ENDCLASS

CREATE CLASS GameKeyUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameKeyUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyUtil_jstatics
    ::f_instance := GameKeyUtil():jinit_GameKeyUtil_0()
   RETURN Self

METHOD initFields_GameKeyUtil() CLASS GameKeyUtil
   GameKeyUtil_jcls()
   RETURN Self

METHOD jinit_GameKeyUtil_0() CLASS GameKeyUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyUtil()
   RETURN Self

    
METHOD isDirectionKey_1(l_key) CLASS GameKeyUtil
        IF ( ( ( ( l_key == Canvas_jcls():f_UP ) .OR. ( l_key == Canvas_jcls():f_DOWN ) ) .OR. ( l_key == Canvas_jcls():f_LEFT ) ) .OR. ( l_key == Canvas_jcls():f_RIGHT ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS GameKeyUtil_jstatics
        RETURN GameKeyUtil_jcls():f_instance



