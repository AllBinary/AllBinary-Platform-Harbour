// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletStateFactory INHERIT JObject
   VAR f_NONE
   VAR f_START_DEMO
   VAR f_START_GAME
   VAR f_START_INPUT_MAPPING
   MESSAGE initFields_DemoGameMidletStateFactory METHOD jm1()
   METHOD jinit_DemoGameMidletStateFactory_0()
ENDCLASS

CREATE CLASS DemoGameMidletStateFactory_jstatics
   VAR f_STATE
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DemoGameMidletStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletStateFactory_jstatics
    ::f_STATE := DemoGameMidletStateFactory():jinit_DemoGameMidletStateFactory_0()
   RETURN Self

METHOD jm1() CLASS DemoGameMidletStateFactory
   DemoGameMidletStateFactory_jcls()
    ::f_NONE := DemoGameMidletState():jinit_DemoGameMidletState_0()
    ::f_START_DEMO := DemoGameMidletState():jinit_DemoGameMidletState_0()
    ::f_START_GAME := DemoGameMidletState():jinit_DemoGameMidletState_0()
    ::f_START_INPUT_MAPPING := DemoGameMidletState():jinit_DemoGameMidletState_0()
   RETURN Self

    
METHOD jinit_DemoGameMidletStateFactory_0() CLASS DemoGameMidletStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DemoGameMidletStateFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS DemoGameMidletStateFactory_jstatics
        RETURN DemoGameMidletStateFactory_jcls():f_STATE



