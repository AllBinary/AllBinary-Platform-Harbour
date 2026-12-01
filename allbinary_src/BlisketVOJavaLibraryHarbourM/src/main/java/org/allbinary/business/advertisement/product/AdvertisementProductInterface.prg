// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.product
#include "hbclass.ch"

CREATE CLASS AdvertisementProductInterface INHERIT JObject
   MESSAGE jinit_AdvertisementProductInterface_0 METHOD jm1()
   METHOD getType_0()
   METHOD getLink_0()
   METHOD getNumber_0()
   METHOD getTwoDimensionalConstraint_0()
ENDCLASS

CREATE CLASS AdvertisementProductInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementProductInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementProductInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementProductInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementProductInterface
   RETURN Self

    
METHOD getType_0() CLASS AdvertisementProductInterface
   Break( JR_AbstractMethod( "getType" ) )
   RETURN NIL

    
METHOD getLink_0() CLASS AdvertisementProductInterface
   Break( JR_AbstractMethod( "getLink" ) )
   RETURN NIL

    
METHOD getNumber_0() CLASS AdvertisementProductInterface
   Break( JR_AbstractMethod( "getNumber" ) )
   RETURN NIL

    
METHOD getTwoDimensionalConstraint_0() CLASS AdvertisementProductInterface
   Break( JR_AbstractMethod( "getTwoDimensionalConstraint" ) )
   RETURN NIL



