// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfigurationView INHERIT JObject
   VAR f_userConfigurationInterface
   METHOD initFields_UserConfigurationView()
   METHOD jifaces()
   METHOD jinit_UserConfigurationView_1_Node(l_node)
   MESSAGE jinit_UserConfigurationView_1_Us_22aa98ea15 METHOD jm1(l_userConfigurationInterface)
   METHOD getUserConfigurationInterface_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_UserConfigurationView_1(a1)
ENDCLASS

CREATE CLASS UserConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfigurationView_jstatics
   RETURN Self

METHOD initFields_UserConfigurationView() CLASS UserConfigurationView
   UserConfigurationView_jcls()
   RETURN Self

METHOD jifaces() CLASS UserConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_UserConfigurationView_1_Node(l_node) CLASS UserConfigurationView
   LOCAL l_childNodeList, l_emailConfigurationNode, l_userEmailConfigurationView, l_userEmailConfigurationInterface, l_timeCreatedNode, l_timeCreatedView, l_timeLastModifiedNode, l_timeLastModifiedView
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfigurationView()
        Self:f_userConfigurationInterface := UserConfiguration():jinit_UserConfiguration_0()
        l_childNodeList := l_node:getChildNodes_0()
        l_emailConfigurationNode := DomSearchHelper_jcls():getNode_2( UserEmailConfigurationData_jcls():f_NAME, l_childNodeList )
        l_userEmailConfigurationView := UserEmailConfigurationView():jinit_UserEmailConfigurationView_1( l_emailConfigurationNode )
        l_userEmailConfigurationInterface := l_userEmailConfigurationView:getEmailConfigurationInterface_0()
        Self:f_userConfigurationInterface:setUserEmailConfigurationInterface_1( l_userEmailConfigurationInterface )
        l_timeCreatedNode := DomSearchHelper_jcls():getNode_2( EntryData_jcls():getInstance_0():f_TIMECREATED, l_childNodeList )
        l_timeCreatedView := TimeCreatedView():jinit_TimeCreatedView_1( l_timeCreatedNode )
        Self:f_userConfigurationInterface:setTimeCreated_1( l_timeCreatedView:getTimeCreated_0() )
        l_timeLastModifiedNode := DomSearchHelper_jcls():getNode_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_childNodeList )
        l_timeLastModifiedView := TimeLastModifiedView():jinit_TimeLastModifiedView_1( l_timeLastModifiedNode )
        Self:f_userConfigurationInterface:setTimeLastModified_1( l_timeLastModifiedView:getTimeLastModified_0() )
   RETURN Self

    
METHOD jm1(l_userConfigurationInterface) CLASS UserConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfigurationView()
        Self:f_userConfigurationInterface := l_userConfigurationInterface
   RETURN Self

    
METHOD getUserConfigurationInterface_0() CLASS UserConfigurationView
        RETURN Self:f_userConfigurationInterface

    
METHOD toXmlNode_1(l_document) CLASS UserConfigurationView
   LOCAL l_node, l_userEmailConfigurationView, l_timeCreatedView, l_timeLastModifiedView
        l_node := l_document:createElement_1( UserConfigurationData_jcls():f_NAME )
        l_userEmailConfigurationView := UserEmailConfigurationView():jinit_UserEmailConfigurationView_1( Self:f_userConfigurationInterface:getUserEmailConfigurationInterface_0() )
        l_node:appendChild_1( l_userEmailConfigurationView:toXmlNode_1( l_document ) )
        l_timeCreatedView := TimeCreatedView():jinit_TimeCreatedView_1( Self:f_userConfigurationInterface:getTimeCreated_0() )
        l_node:appendChild_1( l_timeCreatedView:toXmlNode_1( l_document ) )
        l_timeLastModifiedView := TimeLastModifiedView():jinit_TimeLastModifiedView_1( Self:f_userConfigurationInterface:getTimeLastModified_0() )
        l_node:appendChild_1( l_timeLastModifiedView:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_UserConfigurationView_1(a1) CLASS UserConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_UserConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "UserConfigurationInterface")
        RETURN ::jinit_UserConfigurationView_1_Us_22aa98ea15(a1)
    ENDIF
    RETURN ::jinit_UserConfigurationView_1_Node(a1)


