// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PermissionItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_PermissionItemsReques_5867fe51ad METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PermissionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PermissionItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PermissionItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"PermissionItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PermissionItemsRequestHelperFactory
   PermissionItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PermissionItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PermissionItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PermissionItemsReques_5867fe51ad()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PermissionItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PermissionItemsRequestHelperFactory_jcls():f_FACTORYNAME, PermissionItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



