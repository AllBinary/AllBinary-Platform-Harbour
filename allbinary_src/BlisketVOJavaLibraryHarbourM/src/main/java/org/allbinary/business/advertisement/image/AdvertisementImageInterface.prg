// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.image
#include "hbclass.ch"

CREATE CLASS AdvertisementImageInterface INHERIT JObject
   METHOD jinit_AdvertisementImageInterface_0()
   METHOD getFileName_0()
   METHOD getUrl_0()
   METHOD getTwoDimensionalConstraint_0()
ENDCLASS

CREATE CLASS AdvertisementImageInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementImageInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementImageInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementImageInterface_jstatics
   RETURN Self

METHOD jinit_AdvertisementImageInterface_0() CLASS AdvertisementImageInterface
   RETURN Self

    
METHOD getFileName_0() CLASS AdvertisementImageInterface
   Break( JR_AbstractMethod( "getFileName" ) )
   RETURN NIL

    
METHOD getUrl_0() CLASS AdvertisementImageInterface
   Break( JR_AbstractMethod( "getUrl" ) )
   RETURN NIL

    
METHOD getTwoDimensionalConstraint_0() CLASS AdvertisementImageInterface
   Break( JR_AbstractMethod( "getTwoDimensionalConstraint" ) )
   RETURN NIL



