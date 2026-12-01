// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheType INHERIT JObject
   VAR f_vendor
   VAR f_type
   METHOD initFields_CacheType()
   METHOD jinit_CacheType_2(l_vendor, l_type)
   METHOD getVendor_0()
   METHOD getType_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS CacheType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CacheType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheType_jstatics
   RETURN Self

METHOD initFields_CacheType() CLASS CacheType
   CacheType_jcls()
   RETURN Self

    
METHOD jinit_CacheType_2(l_vendor, l_type) CLASS CacheType
   ::JObject:jinit_JObject_0()
   ::initFields_CacheType()
        Self:f_vendor := l_vendor
        Self:f_type := l_type
   RETURN Self

    
METHOD getVendor_0() CLASS CacheType
        RETURN Self:f_vendor

    
METHOD getType_0() CLASS CacheType
        RETURN Self:f_type

    
METHOD toString_0() CLASS CacheType
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"CacheType: Vendor: " )
        l_stringBuffer:append_1( ::getVendor_0() )
        l_stringBuffer:append_1( e" Type: " )
        l_stringBuffer:append_1( ::getType_0() )
        RETURN l_stringBuffer:toString_0()



