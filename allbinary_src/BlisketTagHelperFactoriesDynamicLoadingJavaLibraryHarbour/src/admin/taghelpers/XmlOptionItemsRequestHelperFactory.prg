// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_XmlOptionItemsRequest_cd00a54d72 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_XmlOptionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS XmlOptionItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.XmlOptionItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"XmlOptionHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS XmlOptionItemsRequestHelperFactory
   XmlOptionItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS XmlOptionItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS XmlOptionItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_XmlOptionItemsRequest_cd00a54d72()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS XmlOptionItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( XmlOptionItemsRequestHelperFactory_jcls():f_FACTORYNAME, XmlOptionItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



