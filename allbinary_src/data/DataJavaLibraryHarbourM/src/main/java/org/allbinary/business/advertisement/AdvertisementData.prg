// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   METHOD initFields_AdvertisementData()
   METHOD jinit_AdvertisementData_0()
ENDCLASS

CREATE CLASS AdvertisementData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementData_jstatics
    ::f_instance := AdvertisementData():jinit_AdvertisementData_0()
   RETURN Self

METHOD initFields_AdvertisementData() CLASS AdvertisementData
   AdvertisementData_jcls()
    ::f_NAME := e"ADVERTISEMENT_NAME"
    ::f_DESCRIPTION := e"ADVERTISEMENT_DESCRIPTION"
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementData_jstatics
        RETURN AdvertisementData_jcls():f_instance

    
METHOD jinit_AdvertisementData_0() CLASS AdvertisementData
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementData()
   RETURN Self



