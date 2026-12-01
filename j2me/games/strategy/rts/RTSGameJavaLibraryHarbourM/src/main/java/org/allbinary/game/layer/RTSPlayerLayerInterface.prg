// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSPlayerLayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_RTSPlayerLayerInterface_0()
   METHOD getCapital_0()
   METHOD getRTSFormInput_0()
   METHOD add_1(l_sound)
   METHOD getPlayerOwnedRTSLayers_0()
   MESSAGE implmentsArtificialIntelligenceC_16872615ec METHOD jm1()
ENDCLASS

CREATE CLASS RTSPlayerLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS RTSPlayerLayerInterface
   RETURN " GameNotificationHudCompositeInterface BuildMenuCompositeInterface PlayerGameInputCompositeInterface DestroyedEventListenerInterface TickableInterface PathFindingLayerInterface " + ::JObject:jifaces()

METHOD jinit_RTSPlayerLayerInterface_0() CLASS RTSPlayerLayerInterface
   RETURN Self

    
METHOD getCapital_0() CLASS RTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getCapital" ) )
   RETURN NIL

    
METHOD getRTSFormInput_0() CLASS RTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getRTSFormInput" ) )
   RETURN NIL

    
METHOD add_1(l_sound) CLASS RTSPlayerLayerInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD getPlayerOwnedRTSLayers_0() CLASS RTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getPlayerOwnedRTSLayers" ) )
   RETURN NIL

    
METHOD jm1() CLASS RTSPlayerLayerInterface
   Break( JR_AbstractMethod( "implmentsArtificialIntelligenceC_5f64095cfb" ) )
   RETURN NIL



