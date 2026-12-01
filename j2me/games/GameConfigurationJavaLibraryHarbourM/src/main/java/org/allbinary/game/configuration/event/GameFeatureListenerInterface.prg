// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameFeatureListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_GameFeatureListenerInterface_0 METHOD jm1()
   METHOD onGameFeatureChange_1(l_gameFeatureEvent)
ENDCLASS

CREATE CLASS GameFeatureListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeatureListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameFeatureListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS GameFeatureListenerInterface
   RETURN Self

    
METHOD onGameFeatureChange_1(l_gameFeatureEvent) CLASS GameFeatureListenerInterface
   Break( JR_AbstractMethod( "onGameFeatureChange" ) )
   RETURN NIL



