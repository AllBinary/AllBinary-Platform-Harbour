// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfile INHERIT JObject
   VAR f_logUtil
   VAR f_name
   VAR f_vector
   VAR f_genericProfileActions
   METHOD initFields_GenericProfile()
   METHOD jinit_GenericProfile_1_Node(l_node)
   METHOD jinit_GenericProfile_1_String(l_name)
   METHOD getGenericProfileDataWorkerTypeVector_0()
   METHOD add_1(l_genericProfileDataWorkerType)
   METHOD remove_1(l_genericProfileDataWorkerType)
   METHOD toXmlNode_1(l_document)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getGenericProfileActions_0()
   METHOD setGenericProfileActions_1(l_genericProfileActions)
   METHOD jinit_GenericProfile_1(a1)
ENDCLASS

CREATE CLASS GenericProfile_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfile_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfile_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfile_jstatics
   RETURN Self

METHOD initFields_GenericProfile() CLASS GenericProfile
   GenericProfile_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GenericProfile_1_Node(l_node) CLASS GenericProfile
   LOCAL l_nodeList, l_index, jvforN71123, l_profileNode, l_genericProfileDataWorkerType
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfile()
        ::setName_1( DomNodeHelper_jcls():getTextNodeValue_1( l_node ) )
        Self:f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_nodeList := l_node:getChildNodes_0()
        Self:f_logUtil:putF_3( ( ( ( e"Name: " + ::getName_0() ) + e" Child Nodes: " ) + JR_Str( l_nodeList:getLength_0() ) ), Self, e"Contructor" )
        l_index := 0
        jvforN71123 := .T.
        DO WHILE IIF( jvforN71123, ( jvforN71123 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_profileNode := l_nodeList:item_1( l_index )
            IF ( l_profileNode:getNodeName_0():compareTo_1( GenericProfileDataWorkerData_jcls():f_NAME ) == 0 )
                l_genericProfileDataWorkerType := GenericProfileDataWorkerType_jcls():getInstance_1( l_profileNode )
                Self:f_logUtil:putF_3( ( e"Adding GenericProfileDataWorkerType: " + l_genericProfileDataWorkerType:toString_0() ), Self, e"Contructor" )
                Self:f_vector:add_1( l_genericProfileDataWorkerType )
            ENDIF
        ENDDO
   RETURN Self

    
METHOD jinit_GenericProfile_1_String(l_name) CLASS GenericProfile
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfile()
        ::setName_1( l_name )
        Self:f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getGenericProfileDataWorkerTypeVector_0() CLASS GenericProfile
        RETURN Self:f_vector

    
METHOD add_1(l_genericProfileDataWorkerType) CLASS GenericProfile
        IF ( ! Self:f_vector:contains_1( l_genericProfileDataWorkerType ) )
            Self:f_vector:add_1( l_genericProfileDataWorkerType )
        ENDIF
    RETURN NIL

    
METHOD remove_1(l_genericProfileDataWorkerType) CLASS GenericProfile
        Self:f_vector:remove_1( l_genericProfileDataWorkerType )
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericProfile
   LOCAL l_node, l_size, l_index, jvforN71987, l_genericProfileDataWorkerType
        l_node := ModDomHelper_jcls():createTextNode_3( l_document, GenericProfileData_jcls():f_NAME, Self:f_name )
        l_size := Self:f_vector:size_0()
        l_index := 0
        jvforN71987 := .T.
        DO WHILE IIF( jvforN71987, ( jvforN71987 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_genericProfileDataWorkerType := Self:f_vector:get_1( l_index )
            l_node:appendChild_1( l_genericProfileDataWorkerType:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node

    
METHOD getName_0() CLASS GenericProfile
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS GenericProfile
        Self:f_name := l_name
    RETURN NIL

    
METHOD getGenericProfileActions_0() CLASS GenericProfile
        RETURN Self:f_genericProfileActions

    
METHOD setGenericProfileActions_1(l_genericProfileActions) CLASS GenericProfile
        Self:f_genericProfileActions := l_genericProfileActions
    RETURN NIL


METHOD jinit_GenericProfile_1(a1) CLASS GenericProfile
    IF JR_IsStr(a1)
        RETURN ::jinit_GenericProfile_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_GenericProfile_1_Node(a1)
    ENDIF
    RETURN ::jinit_GenericProfile_1_String(a1)


