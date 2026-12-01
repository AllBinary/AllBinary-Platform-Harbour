// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS CountedPickedUpLayerInterfaceFac_2755ff841b INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CountedPickedUpLayerInterf_92d4b44307 METHOD jm1()
   METHOD getId_0()
   METHOD getTotal_0()
ENDCLASS

CREATE CLASS CountedPickedUpLayerInterfaceFac_2755ff841b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CountedPickedUpLayerInterfaceFac_2755ff841b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CountedPickedUpLayerInterfaceFac_2755ff841b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CountedPickedUpLayerInterfaceFac_2755ff841b_jstatics
   RETURN Self

METHOD jifaces() CLASS CountedPickedUpLayerInterfaceFac_2755ff841b
   RETURN " PickedUpLayerInterfaceFactoryInterface LayerInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CountedPickedUpLayerInterfaceFac_2755ff841b
   RETURN Self

    
METHOD getId_0() CLASS CountedPickedUpLayerInterfaceFac_2755ff841b
   Break( JR_AbstractMethod( "getId" ) )
   RETURN NIL

    
METHOD getTotal_0() CLASS CountedPickedUpLayerInterfaceFac_2755ff841b
   Break( JR_AbstractMethod( "getTotal" ) )
   RETURN NIL



