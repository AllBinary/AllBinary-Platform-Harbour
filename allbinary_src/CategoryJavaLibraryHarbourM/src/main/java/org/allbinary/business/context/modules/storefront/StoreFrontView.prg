// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontView INHERIT JObject
   VAR f_logUtil
   VAR f_storeFrontInterface
   METHOD initFields_StoreFrontView()
   METHOD jifaces()
   METHOD jinit_StoreFrontView_1(l_storeFrontInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreFrontView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontView_jstatics
   RETURN Self

METHOD initFields_StoreFrontView() CLASS StoreFrontView
   StoreFrontView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StoreFrontView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreFrontView_1(l_storeFrontInterface) CLASS StoreFrontView
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( ( e"Constructing: StoreFrontView for: " + l_storeFrontInterface:getName_0() ), Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        Self:f_storeFrontInterface := l_storeFrontInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreFrontView
   LOCAL l_hashMap, l_storeFrontData, l_node
        l_hashMap := Self:f_storeFrontInterface:toHashMap_0()
        l_storeFrontData := StoreFrontData_jcls():getInstance_0()
        l_hashMap:put_2( l_storeFrontData:f_CURRENTHOMEHOSTNAME, Self:f_storeFrontInterface:getCurrentHomeHostName_0() )
        l_hashMap:put_2( l_storeFrontData:f_CURRENTHOMEHOSTNAMEPATH, Self:f_storeFrontInterface:getCurrentHomeHostNamePath_0() )
        l_hashMap:put_2( l_storeFrontData:f_CURRENTHOSTNAME, Self:f_storeFrontInterface:getCurrentHostName_0() )
        l_hashMap:put_2( l_storeFrontData:f_CURRENTHOSTNAMEPATH, Self:f_storeFrontInterface:getCurrentHostNamePath_0() )
        l_hashMap:put_2( BasketData_jcls():f_NAME, Self:f_storeFrontInterface:getBasketName_0() )
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, l_storeFrontData:f_NAME, l_hashMap )
        RETURN l_node



