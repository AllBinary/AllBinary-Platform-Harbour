// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search.category
#include "hbclass.ch"

CREATE CLASS BasicAdvertisementCategory INHERIT JObject
   VAR f_categoryId
   MESSAGE initFields_BasicAdvertisementCategory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BasicAdvertisementCategory_1(l_categoryId)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicAdvertisementCategory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAdvertisementCategory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAdvertisementCategory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAdvertisementCategory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicAdvertisementCategory
   BasicAdvertisementCategory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicAdvertisementCategory
   RETURN " AdvertisementCategoryInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicAdvertisementCategory_1(l_categoryId) CLASS BasicAdvertisementCategory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicAdvertisementCategory()
        Self:f_categoryId := l_categoryId
   RETURN Self

    
METHOD toString_0() CLASS BasicAdvertisementCategory
        RETURN Self:f_categoryId



