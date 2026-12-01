// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8 INHERIT JObject
   MESSAGE jinit_LayerPlacementInterfaceBas_9fca2f81a4 METHOD jm1()
   METHOD getInstance_0()
   MESSAGE getOnDemandResources_0 METHOD jm2()
ENDCLASS

CREATE CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerPlacementInterfaceBasicArra_0e1516b0f8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPlacementInterfaceBasicArra_0e1516b0f8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8_jstatics
   RETURN Self

METHOD jm1() CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8
   RETURN Self

    
METHOD getInstance_0() CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD jm2() CLASS LayerPlacementInterfaceBasicArra_0e1516b0f8
   Break( JR_AbstractMethod( "getOnDemandResources" ) )
   RETURN NIL



