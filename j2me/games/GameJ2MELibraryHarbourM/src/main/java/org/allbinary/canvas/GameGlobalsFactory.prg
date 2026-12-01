// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS GameGlobalsFactory INHERIT JObject
   VAR f_newCanvas INIT .F.
   VAR f_newDisplaybleTime INIT 0
   VAR f_point
   METHOD initFields_GameGlobalsFactory()
   METHOD jinit_GameGlobalsFactory_0()
ENDCLASS

CREATE CLASS GameGlobalsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameGlobalsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameGlobalsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameGlobalsFactory_jstatics
    ::f_instance := GameGlobalsFactory():jinit_GameGlobalsFactory_0()
   RETURN Self

METHOD initFields_GameGlobalsFactory() CLASS GameGlobalsFactory
   GameGlobalsFactory_jcls()
    ::f_newCanvas := .T.
    ::f_newDisplaybleTime := Integer_jcls():f_MIN_VALUE
    ::f_point := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
   RETURN Self

METHOD jinit_GameGlobalsFactory_0() CLASS GameGlobalsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameGlobalsFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameGlobalsFactory_jstatics
        RETURN GameGlobalsFactory_jcls():f_instance



