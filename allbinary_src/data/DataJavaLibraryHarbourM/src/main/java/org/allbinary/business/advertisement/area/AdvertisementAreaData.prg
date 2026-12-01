// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.area
#include "hbclass.ch"

CREATE CLASS AdvertisementAreaData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   VAR f_CONSTRAINTS
   METHOD initFields_AdvertisementAreaData()
   METHOD jinit_AdvertisementAreaData_0()
ENDCLASS

CREATE CLASS AdvertisementAreaData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementAreaData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreaData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreaData_jstatics
    ::f_instance := AdvertisementAreaData():jinit_AdvertisementAreaData_0()
   RETURN Self

METHOD initFields_AdvertisementAreaData() CLASS AdvertisementAreaData
   AdvertisementAreaData_jcls()
    ::f_NAME := e"ADVERTISEMENT_NAME"
    ::f_DESCRIPTION := e"ADVERTISEMENT_DESCRIPTION"
    ::f_CONSTRAINTS := e"ADVERTISEMENT_CONSTRAINTS"
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementAreaData_jstatics
        RETURN AdvertisementAreaData_jcls():f_instance

    
METHOD jinit_AdvertisementAreaData_0() CLASS AdvertisementAreaData
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementAreaData()
   RETURN Self



