// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UserHelperFactory INHERIT JObject
   METHOD initFields_UserHelperFactory()
   METHOD jifaces()
   METHOD jinit_UserHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS UserHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.UserHelper"
   VAR f_FACTORYNAME INIT e"UserHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION UserHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserHelperFactory_jstatics
   RETURN Self

METHOD initFields_UserHelperFactory() CLASS UserHelperFactory
   UserHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS UserHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_UserHelperFactory_0() CLASS UserHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS UserHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( UserHelperFactory_jcls():f_FACTORYNAME, UserHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



