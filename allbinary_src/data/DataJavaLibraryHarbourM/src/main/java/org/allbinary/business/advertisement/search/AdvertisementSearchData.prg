// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search
#include "hbclass.ch"

CREATE CLASS AdvertisementSearchData INHERIT JObject
   VAR f_TITLE
   VAR f_PRICE
   VAR f_RELEVANCY
   VAR f_POPULARITY
   METHOD initFields_AdvertisementSearchData()
   METHOD jinit_AdvertisementSearchData_0()
ENDCLASS

CREATE CLASS AdvertisementSearchData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementSearchData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementSearchData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementSearchData_jstatics
    ::f_instance := AdvertisementSearchData():jinit_AdvertisementSearchData_0()
   RETURN Self

METHOD initFields_AdvertisementSearchData() CLASS AdvertisementSearchData
   AdvertisementSearchData_jcls()
    ::f_TITLE := e"AFFILIATE_TITLE"
    ::f_PRICE := e"AFFILIATE_PRICE"
    ::f_RELEVANCY := e"AFFILIATE_RELEVANCY"
    ::f_POPULARITY := e"AFFILIATE_POPULARITY"
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementSearchData_jstatics
        RETURN AdvertisementSearchData_jcls():f_instance

    
METHOD jinit_AdvertisementSearchData_0() CLASS AdvertisementSearchData
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementSearchData()
   RETURN Self



