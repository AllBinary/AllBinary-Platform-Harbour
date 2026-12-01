// Generated Code Do Not Modify
// package org.allbinary.logic.java.proxy
#include "hbclass.ch"

CREATE CLASS InterfaceCastProxy INHERIT JObject
   VAR f_anyType
   METHOD initFields_InterfaceCastProxy()
   METHOD jifaces()
   METHOD jinit_InterfaceCastProxy_1(l_anyType)
   METHOD invoke_3(l_proxyObject, l_proxyMethod, l_proxyArgs)
ENDCLASS

CREATE CLASS InterfaceCastProxy_jstatics
   METHOD jclinit()
   METHOD newInstance_1(l_anyType)
ENDCLASS

FUNCTION InterfaceCastProxy_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InterfaceCastProxy_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InterfaceCastProxy_jstatics
   RETURN Self

METHOD initFields_InterfaceCastProxy() CLASS InterfaceCastProxy
   InterfaceCastProxy_jcls()
   RETURN Self

METHOD jifaces() CLASS InterfaceCastProxy
   RETURN " InvocationHandler " + ::JObject:jifaces()

    
METHOD jinit_InterfaceCastProxy_1(l_anyType) CLASS InterfaceCastProxy
   ::JObject:jinit_JObject_0()
   ::initFields_InterfaceCastProxy()
        Self:f_anyType := l_anyType
   RETURN Self

    
METHOD newInstance_1(l_anyType) CLASS InterfaceCastProxy_jstatics
        RETURN Proxy_jcls():newProxyInstance_3( JR_GetClass( l_anyType ):getClassLoader_0(), JR_GetClass( l_anyType ):getInterfaces_0(), InterfaceCastProxy():jinit_InterfaceCastProxy_1( l_anyType ) )

    
METHOD invoke_3(l_proxyObject, l_proxyMethod, l_proxyArgs) CLASS InterfaceCastProxy
   LOCAL l_methodName, l_realMethod
        l_methodName := l_proxyMethod:getName_0()
        l_realMethod := JR_GetClass( Self:f_anyType ):getMethod_2( l_methodName, l_proxyMethod:getParameterTypes_0() )
        IF ( ! l_realMethod:isAccessible_0() )
            l_realMethod:setAccessible_1( .T. )
        ENDIF
        RETURN l_proxyMethod:invoke_2( Self:f_anyType, l_proxyArgs )



