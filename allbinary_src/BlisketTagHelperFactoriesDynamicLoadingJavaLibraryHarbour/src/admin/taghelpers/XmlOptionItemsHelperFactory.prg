// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsHelperFactory INHERIT JObject
   MESSAGE initFields_XmlOptionItemsHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_XmlOptionItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS XmlOptionItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.XmlOptionItemsHelper"
   VAR f_FACTORYNAME INIT e"XmlOptionHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS XmlOptionItemsHelperFactory
   XmlOptionItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS XmlOptionItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_XmlOptionItemsHelperFactory_0() CLASS XmlOptionItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_XmlOptionItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS XmlOptionItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( XmlOptionItemsHelperFactory_jcls():f_FACTORYNAME, XmlOptionItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



