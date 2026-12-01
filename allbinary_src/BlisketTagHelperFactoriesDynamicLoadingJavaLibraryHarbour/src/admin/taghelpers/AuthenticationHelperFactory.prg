// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationHelperFactory INHERIT JObject
   MESSAGE initFields_AuthenticationHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AuthenticationHelperFactory_0()
   METHOD getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext)
   MESSAGE getInstance_2_HashMap_HttpServletRequest METHOD jm2(l_hashMap, l_httpServletRequest)
   METHOD getInstance_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.AuthenticationHelper"
   VAR f_FACTORYNAME INIT e"AuthenticationHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AuthenticationHelperFactory
   AuthenticationHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AuthenticationHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_AuthenticationHelperFactory_0() CLASS AuthenticationHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AuthenticationHelperFactory()
   RETURN Self

    
METHOD getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext) CLASS AuthenticationHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AuthenticationHelperFactory_jcls():f_FACTORYNAME, AuthenticationHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )

    
METHOD jm2(l_hashMap, l_httpServletRequest) CLASS AuthenticationHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AuthenticationHelperFactory_jcls():f_FACTORYNAME, AuthenticationHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_httpServletRequest )


METHOD getInstance_2(a1, a2) CLASS AuthenticationHelperFactory
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::getInstance_2_HashMap_PageContext(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::getInstance_2_HashMap_HttpServletRequest(a1, a2)
    ENDIF
    RETURN ::getInstance_2_HashMap_PageContext(a1, a2)


