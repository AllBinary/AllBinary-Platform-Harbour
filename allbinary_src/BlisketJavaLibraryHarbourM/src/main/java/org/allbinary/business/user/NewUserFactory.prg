// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS NewUserFactory INHERIT JObject
   METHOD initFields_NewUserFactory()
   METHOD jinit_NewUserFactory_0()
ENDCLASS

CREATE CLASS NewUserFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getInstance_1(l_transformInfoInterface)
   METHOD getInstance_2(l_httpServletRequest, l_propertiesHashMap)
ENDCLASS

FUNCTION NewUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewUserFactory_jstatics
   RETURN Self

METHOD initFields_NewUserFactory() CLASS NewUserFactory
   NewUserFactory_jcls()
   RETURN Self

    
METHOD jinit_NewUserFactory_0() CLASS NewUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NewUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NewUserFactory_jstatics
        RETURN User():jinit_User_0()

    
METHOD getInstance_1(l_transformInfoInterface) CLASS NewUserFactory_jstatics
   LOCAL l_httpTransformInfoInterface, l_httpServletRequest, l_hashMap, l_role
        l_httpTransformInfoInterface := l_transformInfoInterface
        l_httpServletRequest := l_httpTransformInfoInterface:getPageContext_0():getRequest_0()
        l_hashMap := RequestParams():jinit_RequestParams_1( l_httpServletRequest ):toHashMap_0()
        l_role := l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( UserRoleData_jcls():f_NAME:toString_0() )
        l_hashMap:put_2( UserRoleData_jcls():f_NAME:toString_0(), l_role )
        RETURN CreateUserFactory_jcls():getInstance_1( l_hashMap )

    
METHOD getInstance_2(l_httpServletRequest, l_propertiesHashMap) CLASS NewUserFactory_jstatics
   LOCAL l_requestHashMap, l_roleString
        IF ( l_propertiesHashMap != NIL )
            l_requestHashMap := RequestParams():jinit_RequestParams_1( l_httpServletRequest ):toHashMap_0()
            l_roleString := l_propertiesHashMap:get_1( UserRoleData_jcls():f_NAME:toString_0() )
            l_requestHashMap:put_2( UserRoleData_jcls():f_NAME:toString_0(), l_roleString )
            RETURN CreateUserFactory_jcls():getInstance_1( l_requestHashMap )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Null HashMap" ) ) )
        ENDIF
    RETURN NIL



