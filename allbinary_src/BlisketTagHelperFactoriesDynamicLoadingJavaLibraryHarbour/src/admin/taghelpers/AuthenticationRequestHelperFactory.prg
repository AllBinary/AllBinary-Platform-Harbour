// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationRequestHelperFactory INHERIT JObject
   MESSAGE initFields_AuthenticationRequest_0806960236 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AuthenticationRequestHelperFactory_0 METHOD jm2()
   MESSAGE getInstance_2_HashMap_PageContext METHOD jm3(l_hashMap, l_pageContext)
   MESSAGE getInstance_2_HashMap_HttpServletRequest METHOD jm4(l_hashMap, l_httpServletRequest)
   METHOD getInstance_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.AuthenticationRequestHelper"
   VAR f_FACTORYNAME INIT e"AuthenticationRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AuthenticationRequestHelperFactory
   AuthenticationRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AuthenticationRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS AuthenticationRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AuthenticationRequest_0806960236()
   RETURN Self

    
METHOD jm3(l_hashMap, l_pageContext) CLASS AuthenticationRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AuthenticationRequestHelperFactory_jcls():f_FACTORYNAME, AuthenticationRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )

    
METHOD jm4(l_hashMap, l_httpServletRequest) CLASS AuthenticationRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AuthenticationRequestHelperFactory_jcls():f_FACTORYNAME, AuthenticationRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_httpServletRequest )


METHOD getInstance_2(a1, a2) CLASS AuthenticationRequestHelperFactory
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::getInstance_2_HashMap_PageContext(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::getInstance_2_HashMap_HttpServletRequest(a1, a2)
    ENDIF
    RETURN ::getInstance_2_HashMap_PageContext(a1, a2)


