// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileActions INHERIT JObject
   VAR f_logUtil
   VAR f_commonFileStrings
   VAR f_name
   VAR f_genericProfileActionsJPanel
   VAR f_actionsDefaultListModelHelper
   VAR f_hashMap
   METHOD initFields_GenericProfileActions()
   METHOD jifaces()
   METHOD jinit_GenericProfileActions_2(l_genericProfileActionsJPanel, l_name)
   MESSAGE jinit_GenericProfileActions_3_Ge_851d368766 METHOD jm1(l_genericProfileActionsJPanel, l_abPath, l_name)
   MESSAGE jinit_GenericProfileActions_3_Ge_1c3a277f86 METHOD jm2(l_genericProfileActionsJPanel, l_fileInputStream, l_name)
   METHOD init_1(l_genericProfileActionsJPanel)
   METHOD save_0()
   METHOD getFile_1(l_name)
   METHOD load_0()
   METHOD fileInit_1(l_fileInputStream)
   METHOD initActions_1(l_nodeList)
   METHOD getDefaultListModelHelper_0()
   METHOD getAction_1(l_string)
   METHOD add_1(l_name)
   METHOD remove_1(l_name)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD getGenericProfileActionsJPanel_0()
   METHOD setGenericProfileActionsJPanel_1(l_genericProfileActionsJPanel)
   METHOD getHashMap_0()
   METHOD setHashMap_1(l_hashMap)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD jinit_GenericProfileActions_3(a1, a2, a3)
ENDCLASS

CREATE CLASS GenericProfileActions_jstatics
   VAR f_DEFAULT_PROFILE_ACTIONS_PATH
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActions_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActions_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActions_jstatics
    ::f_DEFAULT_PROFILE_ACTIONS_PATH := ( GenericProfiles_jcls():f_DEFAULT_PROFILES_PATH + e"actions/" )
   RETURN Self

METHOD initFields_GenericProfileActions() CLASS GenericProfileActions
   GenericProfileActions_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonFileStrings := CommonDataFileStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActions
   RETURN " DomNodeInterface DomDocumentMappingInterface " + ::JObject:jifaces()

    
METHOD jinit_GenericProfileActions_2(l_genericProfileActionsJPanel, l_name) CLASS GenericProfileActions
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions()
        ::setName_1( l_name )
        ::init_1( l_genericProfileActionsJPanel )
        ::load_0()
   RETURN Self

    
METHOD jm1(l_genericProfileActionsJPanel, l_abPath, l_name) CLASS GenericProfileActions
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions()
        ::setName_1( l_name )
        ::init_1( l_genericProfileActionsJPanel )
        ::load_0()
   RETURN Self

    
METHOD jm2(l_genericProfileActionsJPanel, l_fileInputStream, l_name) CLASS GenericProfileActions
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActions()
        ::setName_1( l_name )
        ::init_1( l_genericProfileActionsJPanel )
        ::fileInit_1( l_fileInputStream )
   RETURN Self

    
METHOD init_1(l_genericProfileActionsJPanel) CLASS GenericProfileActions
        ::setGenericProfileActionsJPanel_1( l_genericProfileActionsJPanel )
        Self:f_actionsDefaultListModelHelper := DefaultListModelHelper():jinit_DefaultListModelHelper_0()
        ::setHashMap_1( HashMap():jinit_HashMap_0() )
    RETURN NIL

    
METHOD save_0() CLASS GenericProfileActions
   LOCAL l_idFile, l_idOutData
        l_idFile := FileOutputStream():jinit_FileOutputStream_1( ( ( GenericProfileActions_jcls():f_DEFAULT_PROFILE_ACTIONS_PATH + ::getName_0() ) + Self:f_commonFileStrings:f__XML ) )
        l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
        l_idOutData:writeBytes_1( XmlDocumentHelper_jcls():toString_1( ::toXmlDoc_0() ) )
    RETURN NIL

    
METHOD getFile_1(l_name) CLASS GenericProfileActions
   LOCAL l_fileName
        l_fileName := ( ( GenericProfileActions_jcls():f_DEFAULT_PROFILE_ACTIONS_PATH + l_name ) + Self:f_commonFileStrings:f__XML )
        RETURN JFile():jinit_JFile_1( l_fileName )

    
METHOD load_0() CLASS GenericProfileActions
   LOCAL l_file, l_idFile
        l_file := ::getFile_1( ::getName_0() )
        IF l_file:isFile_0()
            l_idFile := FileInputStream():jinit_FileInputStream_1( l_file )
            ::fileInit_1( l_idFile )
        ELSE
            Self:f_logUtil:putF_3( ( e"No Profile: " + JR_Str( l_file:getAbsolutePath_0() ) ), Self, e"Contructor" )
        ENDIF
    RETURN NIL

    
METHOD fileInit_1(l_fileInputStream) CLASS GenericProfileActions
   LOCAL l_bytes, l_length, l_data, l_endIndex, l_document, l_nameNodeList, l_index, jvforN74149, l_node, l_nodeList
        l_bytes := JR_NewArray( 100000, 0 )
        l_length := l_fileInputStream:read_1( l_bytes )
        l_data := String_jcls():newString_1( l_bytes )
        l_endIndex := l_data:lastIndexOf_1( JR_CharString( 62 ) )
        l_document := DomDocumentHelper_jcls():create_1( l_data:substring_2( 0, JR_I32( l_endIndex + 1 ) ) )
        l_nameNodeList := l_document:getElementsByTagName_1( GenericProfileActionsData_jcls():f_NAME )
        Self:f_logUtil:putF_3( ( e"Number Of Profiles Specified: " + JR_Str( l_nameNodeList:getLength_0() ) ), Self, e"Contructor" )
        l_index := 0
        jvforN74149 := .T.
        DO WHILE IIF( jvforN74149, ( jvforN74149 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nameNodeList:getLength_0() ) )
            l_node := l_nameNodeList:item_1( l_index )
            l_nodeList := l_node:getChildNodes_0()
            IF ( l_nodeList != NIL )
                ::initActions_1( l_nodeList )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( GenericProfileActionData_jcls():f_NAME + e" Name Node Node Children" ) ) ) )
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( ( ( e"Loaded: " + JR_Str( ::getHashMap_0():size_0() ) ) + e" Configuration Profile Action(s)" ), Self, e"Contructor" )
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
    RETURN NIL

    
METHOD initActions_1(l_nodeList) CLASS GenericProfileActions
   LOCAL l_index, jvforN74582, l_actionNode, l_genericConfigurationProfileAction
        l_index := 0
        jvforN74582 := .T.
        DO WHILE IIF( jvforN74582, ( jvforN74582 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_actionNode := l_nodeList:item_1( l_index )
            IF ( l_actionNode != NIL )
                l_genericConfigurationProfileAction := GenericProfileAction():jinit_GenericProfileAction_2( ::getGenericProfileActionsJPanel_0():getGenericProfileActionJPanel_0(), l_actionNode )
                ::getHashMap_0():put_2( l_genericConfigurationProfileAction:getName_0(), l_genericConfigurationProfileAction )
                ::getDefaultListModelHelper_0():add_1( l_genericConfigurationProfileAction:getName_0() )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( GenericProfileActionData_jcls():f_NAME + e" Node Null" ) ) ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getDefaultListModelHelper_0() CLASS GenericProfileActions
        RETURN Self:f_actionsDefaultListModelHelper

    
METHOD getAction_1(l_string) CLASS GenericProfileActions
        RETURN ::getHashMap_0():get_1( l_string )

    
METHOD add_1(l_name) CLASS GenericProfileActions
   LOCAL l_genericProfileAction
        l_genericProfileAction := GenericProfileAction():jinit_GenericProfileAction_1( l_name )
        ::getHashMap_0():put_2( l_genericProfileAction:getName_0(), l_genericProfileAction )
        ::getDefaultListModelHelper_0():add_1( l_genericProfileAction:getName_0() )
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
        ::save_0()
    RETURN NIL

    
METHOD remove_1(l_name) CLASS GenericProfileActions
        ::getHashMap_0():remove_1( l_name )
        ::getDefaultListModelHelper_0():remove_1( l_name )
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
        ::save_0()
    RETURN NIL

    
METHOD toHashMap_0() CLASS GenericProfileActions
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS GenericProfileActions
   LOCAL l_node, l_set, l_actionNameArray, l_size, l_index, jvforN75922, l_nextActionName, l_nextGenericProfileAction
        l_node := l_document:createElement_1( GenericProfileActionsData_jcls():f_NAME )
        l_set := ::getHashMap_0():keySet_0()
        l_actionNameArray := l_set:toArray_0()
        l_size := Len( l_actionNameArray )
        l_index := 0
        jvforN75922 := .T.
        DO WHILE IIF( jvforN75922, ( jvforN75922 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextActionName := l_actionNameArray[ l_index + 1 ]
            l_nextGenericProfileAction := ::getAction_1( l_nextActionName )
            l_node:appendChild_1( l_nextGenericProfileAction:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS GenericProfileActions
   LOCAL l_document, l_node
        l_document := DomDocumentHelper_jcls():create_0()
        l_node := ::toXmlNode_1( l_document )
        l_document:appendChild_1( l_node )
        RETURN l_document

    
METHOD getGenericProfileActionsJPanel_0() CLASS GenericProfileActions
        RETURN Self:f_genericProfileActionsJPanel

    
METHOD setGenericProfileActionsJPanel_1(l_genericProfileActionsJPanel) CLASS GenericProfileActions
        Self:f_genericProfileActionsJPanel := l_genericProfileActionsJPanel
    RETURN NIL

    
METHOD getHashMap_0() CLASS GenericProfileActions
        RETURN Self:f_hashMap

    
METHOD setHashMap_1(l_hashMap) CLASS GenericProfileActions
        Self:f_hashMap := l_hashMap
    RETURN NIL

    
METHOD getName_0() CLASS GenericProfileActions
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS GenericProfileActions
        Self:f_name := l_name
    RETURN NIL


METHOD jinit_GenericProfileActions_3(a1, a2, a3) CLASS GenericProfileActions
    IF JR_IsA(a1, "GenericProfileActionsJPanel") .AND. JR_IsA(a2, "AbPath") .AND. JR_IsStr(a3)
        RETURN ::jinit_GenericProfileActions_3_Ge_851d368766(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "GenericProfileActionsJPanel") .AND. JR_IsA(a2, "FileInputStream") .AND. JR_IsStr(a3)
        RETURN ::jinit_GenericProfileActions_3_Ge_1c3a277f86(a1, a2, a3)
    ENDIF
    RETURN ::jinit_GenericProfileActions_3_Ge_851d368766(a1, a2, a3)


