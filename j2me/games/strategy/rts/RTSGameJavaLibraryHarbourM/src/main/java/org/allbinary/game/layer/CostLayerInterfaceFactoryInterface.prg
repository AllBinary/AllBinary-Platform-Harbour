// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS CostLayerInterfaceFactoryInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CostLayerInterfaceFactoryInterface_0 METHOD jm1()
   METHOD getCost_0()
ENDCLASS

CREATE CLASS CostLayerInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CostLayerInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CostLayerInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CostLayerInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CostLayerInterfaceFactoryInterface
   RETURN " LayerInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CostLayerInterfaceFactoryInterface
   RETURN Self

    
METHOD getCost_0() CLASS CostLayerInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getCost" ) )
   RETURN NIL



