// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS ItemFactoryUnused INHERIT JObject
   METHOD initFields_ItemFactoryUnused()
   METHOD jinit_ItemFactoryUnused_0()
ENDCLASS

CREATE CLASS ItemFactoryUnused_jstatics
   METHOD jclinit()
   METHOD getInstance_1_HashMap(l_hashMap)
   METHOD getInstance_1_HttpServletRequest(l_request)
   METHOD getInstance_1(a1)
ENDCLASS

FUNCTION ItemFactoryUnused_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemFactoryUnused_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemFactoryUnused_jstatics
   RETURN Self

METHOD initFields_ItemFactoryUnused() CLASS ItemFactoryUnused
   ItemFactoryUnused_jcls()
   RETURN Self

    
METHOD jinit_ItemFactoryUnused_0() CLASS ItemFactoryUnused
   ::JObject:jinit_JObject_0()
   ::initFields_ItemFactoryUnused()
   RETURN Self

    
METHOD getInstance_1_HashMap(l_hashMap) CLASS ItemFactoryUnused_jstatics
        RETURN Item():jinit_Item_1( l_hashMap )

    
METHOD getInstance_1_HttpServletRequest(l_request) CLASS ItemFactoryUnused_jstatics
        RETURN Item():jinit_Item_1( RequestParams():jinit_RequestParams_1( l_request ):toHashMap_0() )


METHOD getInstance_1(a1) CLASS ItemFactoryUnused_jstatics
    IF JR_IsA(a1, "HashMap")
        RETURN ::getInstance_1_HashMap(a1)
    ENDIF
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::getInstance_1_HttpServletRequest(a1)
    ENDIF
    RETURN ::getInstance_1_HashMap(a1)


