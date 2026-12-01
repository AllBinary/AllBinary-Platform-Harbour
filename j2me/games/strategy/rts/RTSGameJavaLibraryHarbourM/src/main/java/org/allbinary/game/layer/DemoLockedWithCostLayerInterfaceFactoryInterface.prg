// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS DemoLockedWithCostLayerInterface_e7a811a81c INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_DemoLockedWithCostLayerInt_518315c8f2 METHOD jm1()
   METHOD isDemoLocked_0()
ENDCLASS

CREATE CLASS DemoLockedWithCostLayerInterface_e7a811a81c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoLockedWithCostLayerInterface_e7a811a81c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoLockedWithCostLayerInterface_e7a811a81c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoLockedWithCostLayerInterface_e7a811a81c_jstatics
   RETURN Self

METHOD jifaces() CLASS DemoLockedWithCostLayerInterface_e7a811a81c
   RETURN " CostLayerInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS DemoLockedWithCostLayerInterface_e7a811a81c
   RETURN Self

    
METHOD isDemoLocked_0() CLASS DemoLockedWithCostLayerInterface_e7a811a81c
   Break( JR_AbstractMethod( "isDemoLocked" ) )
   RETURN NIL



