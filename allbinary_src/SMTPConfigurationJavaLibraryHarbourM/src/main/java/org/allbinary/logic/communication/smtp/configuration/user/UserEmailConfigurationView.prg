// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user
#include "hbclass.ch"

CREATE CLASS UserEmailConfigurationView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_userEmailConfigurationInterface
   MESSAGE initFields_UserEmailConfigurationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailConfigurationView_1_Node METHOD jm2(l_node)
   MESSAGE jinit_UserEmailConfigurationView_ee874ea03b METHOD jm3(l_userEmailConfigurationInterface)
   METHOD getEmailConfigurationInterface_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_UserEmailConfigurationView_1(a1)
ENDCLASS

CREATE CLASS UserEmailConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailConfigurationView_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailConfigurationView
   UserEmailConfigurationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_node) CLASS UserEmailConfigurationView
   LOCAL l_childNodeList, l_userEmailEventsConfigurationNode, l_userEmailEventsConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfigurationView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_userEmailConfigurationInterface := UserEmailConfiguration():jinit_UserEmailConfiguration_0()
        l_childNodeList := l_node:getChildNodes_0()
        l_userEmailEventsConfigurationNode := DomSearchHelper_jcls():getNodeNoThrow_2( UserEmailEventsConfigurationData_jcls():f_NAME, l_childNodeList )
        l_userEmailEventsConfigurationView := UserEmailEventsConfigurationView():jinit_UserEmailEventsConfigurationView_1( l_userEmailEventsConfigurationNode )
        Self:f_userEmailConfigurationInterface:setUserEmailEventsConfigurationInterface_1( l_userEmailEventsConfigurationView:getUserEmailEventsConfigurationInterface_0() )
   RETURN Self

    
METHOD jm3(l_userEmailConfigurationInterface) CLASS UserEmailConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfigurationView()
        Self:f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
   RETURN Self

    
METHOD getEmailConfigurationInterface_0() CLASS UserEmailConfigurationView
        RETURN Self:f_userEmailConfigurationInterface

    
METHOD toXmlNode_1(l_document) CLASS UserEmailConfigurationView
   LOCAL l_emailConfigurationMapping, l_hashMap, l_node, l_userEmailConfigurationInterface, l_userEmailEventsConfigurationInterface, l_userEmailEventsConfigurationView
        l_emailConfigurationMapping := UserEmailConfigurationMapping():jinit_UserEmailConfigurationMapping_1( Self:f_userEmailConfigurationInterface )
        l_hashMap := l_emailConfigurationMapping:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, UserEmailConfigurationData_jcls():f_NAME, l_hashMap )
        l_userEmailConfigurationInterface := ::getEmailConfigurationInterface_0()
        l_userEmailEventsConfigurationInterface := l_userEmailConfigurationInterface:getUserEmailEventsConfigurationInterface_0()
        l_userEmailEventsConfigurationView := UserEmailEventsConfigurationView():jinit_UserEmailEventsConfigurationView_1( l_userEmailEventsConfigurationInterface )
        l_node:appendChild_1( l_userEmailEventsConfigurationView:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_UserEmailConfigurationView_1(a1) CLASS UserEmailConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_UserEmailConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "UserEmailConfigurationInterface")
        RETURN ::jinit_UserEmailConfigurationView_ee874ea03b(a1)
    ENDIF
    RETURN ::jinit_UserEmailConfigurationView_1_Node(a1)


