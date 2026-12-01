// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedRTSPlayerLayerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AdvancedRTSPlayerLayerInterface_0 METHOD jm1()
   MESSAGE getAdvancedPlayerOwnedRTSLayers_0 METHOD jm2()
   METHOD isLocalPlayer_0()
   METHOD getGameType_0()
   METHOD getDecalBasicColor_0()
ENDCLASS

CREATE CLASS AdvancedRTSPlayerLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvancedRTSPlayerLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSPlayerLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSPlayerLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AdvancedRTSPlayerLayerInterface
   RETURN " RTSPlayerLayerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AdvancedRTSPlayerLayerInterface
   RETURN Self

    
METHOD jm2() CLASS AdvancedRTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getAdvancedPlayerOwnedRTSLayers" ) )
   RETURN NIL

    
METHOD isLocalPlayer_0() CLASS AdvancedRTSPlayerLayerInterface
   Break( JR_AbstractMethod( "isLocalPlayer" ) )
   RETURN NIL

    
METHOD getGameType_0() CLASS AdvancedRTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getGameType" ) )
   RETURN NIL

    
METHOD getDecalBasicColor_0() CLASS AdvancedRTSPlayerLayerInterface
   Break( JR_AbstractMethod( "getDecalBasicColor" ) )
   RETURN NIL



