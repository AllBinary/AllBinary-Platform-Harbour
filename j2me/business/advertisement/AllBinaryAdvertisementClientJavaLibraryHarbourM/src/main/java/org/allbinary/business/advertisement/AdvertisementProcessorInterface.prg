// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementProcessorInterface INHERIT JObject
   MESSAGE initFields_AdvertisementProcessorInterface METHOD jm1()
   MESSAGE jinit_AdvertisementProcessorInterface_0 METHOD jm2()
   METHOD process_0()
   METHOD start_0()
   METHOD stop_0()
ENDCLASS

CREATE CLASS AdvertisementProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementProcessorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementProcessorInterface
   AdvertisementProcessorInterface_jcls()
   RETURN Self

METHOD jm2() CLASS AdvertisementProcessorInterface
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementProcessorInterface()
   RETURN Self

    
METHOD process_0() CLASS AdvertisementProcessorInterface
    RETURN NIL

    
METHOD start_0() CLASS AdvertisementProcessorInterface
    RETURN NIL

    
METHOD stop_0() CLASS AdvertisementProcessorInterface
    RETURN NIL



