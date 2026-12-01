// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontsData INHERIT JObject
   VAR f_TYPE
   VAR f_RETAIL
   VAR f_SUBSCRIPTION
   VAR f_AUCTION
   VAR f_NEWS
   VAR f_BLOG
   VAR f_FORUM
   METHOD initFields_StoreFrontsData()
   METHOD jinit_StoreFrontsData_0()
ENDCLASS

CREATE CLASS StoreFrontsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsData_jstatics
    ::f_instance := StoreFrontsData():jinit_StoreFrontsData_0()
   RETURN Self

METHOD initFields_StoreFrontsData() CLASS StoreFrontsData
   StoreFrontsData_jcls()
    ::f_TYPE := e"STOREFRONTS_TYPE"
    ::f_RETAIL := e"STOREFRONTS_RETAIL"
    ::f_SUBSCRIPTION := e"STOREFRONTS_SUBSCRIPTION"
    ::f_AUCTION := e"STOREFRONTS_AUCTION"
    ::f_NEWS := e"STOREFRONTS_NEWS"
    ::f_BLOG := e"STOREFRONTS_BLOG"
    ::f_FORUM := e"STOREFRONTS_FORUM"
   RETURN Self

METHOD jinit_StoreFrontsData_0() CLASS StoreFrontsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontsData()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontsData_jstatics
        RETURN StoreFrontsData_jcls():f_instance



