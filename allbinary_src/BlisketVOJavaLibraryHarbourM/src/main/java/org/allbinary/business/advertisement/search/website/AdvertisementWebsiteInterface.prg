// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search.website
#include "hbclass.ch"

CREATE CLASS AdvertisementWebsiteInterface INHERIT JObject
   MESSAGE jinit_AdvertisementWebsiteInterface_0 METHOD jm1()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AdvertisementWebsiteInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementWebsiteInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementWebsiteInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementWebsiteInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementWebsiteInterface
   RETURN Self

    
METHOD toString_0() CLASS AdvertisementWebsiteInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



