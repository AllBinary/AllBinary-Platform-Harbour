// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PermissionItemsHelperFactory INHERIT JObject
   MESSAGE initFields_PermissionItemsHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PermissionItemsHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PermissionItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PermissionItemsHelper"
   VAR f_FACTORYNAME INIT e"PermissionItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PermissionItemsHelperFactory
   PermissionItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PermissionItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PermissionItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PermissionItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PermissionItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PermissionItemsHelperFactory_jcls():f_FACTORYNAME, PermissionItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



