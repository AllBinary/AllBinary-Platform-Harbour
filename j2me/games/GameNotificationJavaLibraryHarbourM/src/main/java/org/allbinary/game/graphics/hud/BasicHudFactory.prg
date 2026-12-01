// Generated Code Do Not Modify
// package org.allbinary.game.graphics.hud
#include "hbclass.ch"

CREATE CLASS BasicHudFactory INHERIT JObject
   VAR f_DIRECTION_EXCEPTION
   VAR f_VERTICAL INIT 0
   VAR f_HORIZONTAL INIT 0
   VAR f_BOTTOMLEFT INIT 0
   VAR f_BOTTOMRIGHT INIT 0
   VAR f_TOPLEFT INIT 0
   VAR f_TOPRIGHT INIT 0
   VAR f_BOTTOMCENTER INIT 0
   VAR f_TOPCENTER INIT 0
   VAR f_ABSOLUTE INIT 0
   METHOD initFields_BasicHudFactory()
   METHOD jinit_BasicHudFactory_0()
ENDCLASS

CREATE CLASS BasicHudFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicHudFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicHudFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicHudFactory_jstatics
    ::f_instance := BasicHudFactory():jinit_BasicHudFactory_0()
   RETURN Self

METHOD initFields_BasicHudFactory() CLASS BasicHudFactory
   BasicHudFactory_jcls()
    ::f_DIRECTION_EXCEPTION := e"Only Horizontal Direction is Allowed Currently"
    ::f_VERTICAL := 0
    ::f_HORIZONTAL := 1
    ::f_BOTTOMLEFT := 0
    ::f_BOTTOMRIGHT := 1
    ::f_TOPLEFT := 2
    ::f_TOPRIGHT := 3
    ::f_BOTTOMCENTER := 4
    ::f_TOPCENTER := 5
    ::f_ABSOLUTE := 6
   RETURN Self

    
METHOD getInstance_0() CLASS BasicHudFactory_jstatics
        RETURN BasicHudFactory_jcls():f_instance

    
METHOD jinit_BasicHudFactory_0() CLASS BasicHudFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicHudFactory()
   RETURN Self



