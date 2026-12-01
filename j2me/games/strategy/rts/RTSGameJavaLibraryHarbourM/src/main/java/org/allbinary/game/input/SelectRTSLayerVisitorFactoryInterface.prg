// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectRTSLayerVisitorFactoryInterface INHERIT JObject
   MESSAGE jinit_SelectRTSLayerVisitorFacto_f9fb3bee88 METHOD jm1()
   METHOD create_1(l_selectedRTSLayersPlayerGameInput)
ENDCLASS

CREATE CLASS SelectRTSLayerVisitorFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectRTSLayerVisitorFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectRTSLayerVisitorFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectRTSLayerVisitorFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS SelectRTSLayerVisitorFactoryInterface
   RETURN Self

    
METHOD create_1(l_selectedRTSLayersPlayerGameInput) CLASS SelectRTSLayerVisitorFactoryInterface
   Break( JR_AbstractMethod( "create" ) )
   RETURN NIL



