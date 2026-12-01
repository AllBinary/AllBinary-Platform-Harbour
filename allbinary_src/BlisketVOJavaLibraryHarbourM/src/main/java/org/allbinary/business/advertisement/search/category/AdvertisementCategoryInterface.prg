// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search.category
#include "hbclass.ch"

CREATE CLASS AdvertisementCategoryInterface INHERIT JObject
   MESSAGE jinit_AdvertisementCategoryInterface_0 METHOD jm1()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AdvertisementCategoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCategoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCategoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCategoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementCategoryInterface
   RETURN Self

    
METHOD toString_0() CLASS AdvertisementCategoryInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



