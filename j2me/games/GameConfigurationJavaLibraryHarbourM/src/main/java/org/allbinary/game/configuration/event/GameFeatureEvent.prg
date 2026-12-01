// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameFeatureEvent INHERIT AllBinaryEventObject
   VAR f_whatChanged
   METHOD initFields_GameFeatureEvent()
   METHOD jinit_GameFeatureEvent_2(l_anyType, l_whatChanged)
   METHOD getWhatChanged_0()
   METHOD getGameOption_0()
ENDCLASS

CREATE CLASS GameFeatureEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeatureEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureEvent_jstatics
   RETURN Self

METHOD initFields_GameFeatureEvent() CLASS GameFeatureEvent
   GameFeatureEvent_jcls()
   RETURN Self

    
METHOD jinit_GameFeatureEvent_2(l_anyType, l_whatChanged) CLASS GameFeatureEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_GameFeatureEvent()
        Self:f_whatChanged := l_whatChanged
   RETURN Self

    
METHOD getWhatChanged_0() CLASS GameFeatureEvent
        RETURN Self:f_whatChanged

    
METHOD getGameOption_0() CLASS GameFeatureEvent
        RETURN ::getSource_0()



