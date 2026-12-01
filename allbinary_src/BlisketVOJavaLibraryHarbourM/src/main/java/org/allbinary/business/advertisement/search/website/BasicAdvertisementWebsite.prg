// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search.website
#include "hbclass.ch"

CREATE CLASS BasicAdvertisementWebsite INHERIT JObject
   VAR f_websiteId
   METHOD initFields_BasicAdvertisementWebsite()
   METHOD jifaces()
   METHOD jinit_BasicAdvertisementWebsite_1(l_websiteId)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicAdvertisementWebsite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAdvertisementWebsite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAdvertisementWebsite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAdvertisementWebsite_jstatics
   RETURN Self

METHOD initFields_BasicAdvertisementWebsite() CLASS BasicAdvertisementWebsite
   BasicAdvertisementWebsite_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicAdvertisementWebsite
   RETURN " AdvertisementWebsiteInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicAdvertisementWebsite_1(l_websiteId) CLASS BasicAdvertisementWebsite
   ::JObject:jinit_JObject_0()
   ::initFields_BasicAdvertisementWebsite()
        Self:f_websiteId := l_websiteId
   RETURN Self

    
METHOD toString_0() CLASS BasicAdvertisementWebsite
        RETURN Self:f_websiteId



