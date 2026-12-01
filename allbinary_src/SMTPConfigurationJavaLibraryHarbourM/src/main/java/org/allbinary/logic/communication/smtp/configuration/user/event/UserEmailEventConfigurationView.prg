// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventConfigurationView INHERIT JObject
   VAR f_userEmailEventConfigurationInterface
   MESSAGE initFields_UserEmailEventConfigurationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventConfigurationView_1_Node METHOD jm2(l_node)
   MESSAGE jinit_UserEmailEventConfiguratio_21645b41d1 METHOD jm3(l_userEmailEventConfigurationInterface)
   METHOD toXmlNode_1(l_document)
   MESSAGE getUserEmailEventConfigurationInterface_0 METHOD jm4()
   MESSAGE setUserEmailEventConfigurationInterface_1 METHOD jm5(l_userEmailEventConfigurationInterface)
   MESSAGE jinit_UserEmailEventConfigurationView_1 METHOD jm6(a1)
ENDCLASS

CREATE CLASS UserEmailEventConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventConfigurationView_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventConfigurationView
   UserEmailEventConfigurationView_jcls()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_node) CLASS UserEmailEventConfigurationView
   LOCAL l_childNodeList, l_hashMap, l_name, l_eventListenerClassPath
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfigurationView()
        l_childNodeList := l_node:getChildNodes_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_name := DomNodeHelper_jcls():getTextNodeValue_2( UserEmailEventConfigurationData_jcls():f_NAME, l_childNodeList )
        l_hashMap:put_2( UserEmailEventConfigurationData_jcls():f_NAME, l_name )
        l_eventListenerClassPath := DomNodeHelper_jcls():getTextNodeValue_2( UserEmailEventConfigurationData_jcls():f_LISTENER_CLASSPATH, l_childNodeList )
        l_hashMap:put_2( UserEmailEventConfigurationData_jcls():f_LISTENER_CLASSPATH, l_eventListenerClassPath )
        ::setUserEmailEventConfigurationInterface_1( UserEmailEventConfiguration():jinit_UserEmailEventConfiguration_1( l_hashMap ) )
   RETURN Self

    
METHOD jm3(l_userEmailEventConfigurationInterface) CLASS UserEmailEventConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfigurationView()
        ::setUserEmailEventConfigurationInterface_1( l_userEmailEventConfigurationInterface )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS UserEmailEventConfigurationView
   LOCAL l_userEmailEventConfigurationMapping, l_hashMap, l_node
        l_userEmailEventConfigurationMapping := UserEmailEventConfigurationMapping():jinit_UserEmailEventConfigurationMapping_1( ::getUserEmailEventConfigurationInterface_0() )
        l_hashMap := l_userEmailEventConfigurationMapping:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, UserEmailEventConfigurationData_jcls():f_NAME, l_hashMap )
        RETURN l_node

    
METHOD jm4() CLASS UserEmailEventConfigurationView
        RETURN Self:f_userEmailEventConfigurationInterface

    
METHOD jm5(l_userEmailEventConfigurationInterface) CLASS UserEmailEventConfigurationView
        Self:f_userEmailEventConfigurationInterface := l_userEmailEventConfigurationInterface
    RETURN NIL


METHOD jm6(a1) CLASS UserEmailEventConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_UserEmailEventConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "UserEmailEventConfigurationInterface")
        RETURN ::jinit_UserEmailEventConfiguratio_21645b41d1(a1)
    ENDIF
    RETURN ::jinit_UserEmailEventConfigurationView_1_Node(a1)


