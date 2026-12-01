// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.area
#include "hbclass.ch"

CREATE CLASS AdvertisementAreaConstraintsInterface INHERIT JObject
   MESSAGE jinit_AdvertisementAreaConstrain_84c34182bc METHOD jm1()
   MESSAGE getDisplayInBrowserContraints_0 METHOD jm2()
   MESSAGE getTwoDimensionContraints_0 METHOD jm3()
ENDCLASS

CREATE CLASS AdvertisementAreaConstraintsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementAreaConstraintsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreaConstraintsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreaConstraintsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementAreaConstraintsInterface
   RETURN Self

    
METHOD jm2() CLASS AdvertisementAreaConstraintsInterface
   Break( JR_AbstractMethod( "getDisplayInBrowserContraints" ) )
   RETURN NIL

    
METHOD jm3() CLASS AdvertisementAreaConstraintsInterface
   Break( JR_AbstractMethod( "getTwoDimensionContraints" ) )
   RETURN NIL



