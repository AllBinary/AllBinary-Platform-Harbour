// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventsConfigurationView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_userEmailEventsConfigurationInterface
   MESSAGE initFields_UserEmailEventsConfigurationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventsConfigurati_d728f99ff4 METHOD jm2(l_node)
   MESSAGE jinit_UserEmailEventsConfigurati_c09c943cdb METHOD jm3(l_userEmailEventsConfigurationInterface)
   MESSAGE getUserEmailEventsConfigurationInterface_0 METHOD jm4()
   METHOD toXmlNode_1(l_document)
   MESSAGE jinit_UserEmailEventsConfigurationView_1 METHOD jm5(a1)
ENDCLASS

CREATE CLASS UserEmailEventsConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventsConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventsConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventsConfigurationView_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventsConfigurationView
   UserEmailEventsConfigurationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventsConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_node) CLASS UserEmailEventsConfigurationView
   LOCAL l_childNodeList, l_emailEventConfigurationNodeVector, l_size, l_index, jvforN69891, l_userEmailConfigurationNode, l_userEmailEventConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfigurationView()
        Self:f_userEmailEventsConfigurationInterface := UserEmailEventsConfiguration():jinit_UserEmailEventsConfiguration_0()
        l_childNodeList := l_node:getChildNodes_0()
        l_emailEventConfigurationNodeVector := DomSearchHelper_jcls():getAllNodesNoThrow_2( UserEmailEventConfigurationData_jcls():f_NAME, l_childNodeList )
        l_size := l_emailEventConfigurationNodeVector:size_0()
        l_index := 0
        jvforN69891 := .T.
        DO WHILE IIF( jvforN69891, ( jvforN69891 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userEmailConfigurationNode := l_emailEventConfigurationNodeVector:get_1( l_index )
            l_userEmailEventConfigurationView := UserEmailEventConfigurationView():jinit_UserEmailEventConfigurationView_1( l_userEmailConfigurationNode )
            Self:f_userEmailEventsConfigurationInterface:addUserEmailEventConfiguration_1( l_userEmailEventConfigurationView:getUserEmailEventConfigurationInterface_0() )
        ENDDO
   RETURN Self

    
METHOD jm3(l_userEmailEventsConfigurationInterface) CLASS UserEmailEventsConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfigurationView()
        Self:f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
   RETURN Self

    
METHOD jm4() CLASS UserEmailEventsConfigurationView
        RETURN Self:f_userEmailEventsConfigurationInterface

    
METHOD toXmlNode_1(l_document) CLASS UserEmailEventsConfigurationView
   LOCAL l_userEmailConfigurationMapping, l_node, l_emailEventHashMap, l_set, l_eventNameArray, l_size, l_index, jvforN70738, l_eventName, l_userEmailEventsConfigurationInterface, l_userEmailEventConfigurationView
        l_userEmailConfigurationMapping := UserEmailEventsConfigurationMapping():jinit_UserEmailEventsConfigurationMapping_1( Self:f_userEmailEventsConfigurationInterface )
        l_node := l_document:createElement_1( UserEmailEventsConfigurationData_jcls():f_NAME )
        l_emailEventHashMap := ::getUserEmailEventsConfigurationInterface_0():getEventConfigurationHashMap_0()
        l_set := l_emailEventHashMap:keySet_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( ( e"Number Of Email Events Specified in file: " + JR_Str( l_set:size_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        l_eventNameArray := l_set:toArray_0()
        l_size := Len( l_eventNameArray )
        l_index := 0
        jvforN70738 := .T.
        DO WHILE IIF( jvforN70738, ( jvforN70738 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_eventName := l_eventNameArray[ l_index + 1 ]
            l_userEmailEventsConfigurationInterface := l_emailEventHashMap:get_1( l_eventName )
            l_userEmailEventConfigurationView := UserEmailEventConfigurationView():jinit_UserEmailEventConfigurationView_1( l_userEmailEventsConfigurationInterface )
            l_node:appendChild_1( l_userEmailEventConfigurationView:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node


METHOD jm5(a1) CLASS UserEmailEventsConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_UserEmailEventsConfigurati_d728f99ff4(a1)
    ENDIF
    IF JR_IsA(a1, "UserEmailEventsConfigurationInterface")
        RETURN ::jinit_UserEmailEventsConfigurati_c09c943cdb(a1)
    ENDIF
    RETURN ::jinit_UserEmailEventsConfigurati_d728f99ff4(a1)


