// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfiles INHERIT JObject
   VAR f_logUtil
   VAR f_hashMap
   VAR f_profilesDefaultListModelHelper
   VAR f_fileName
   METHOD initFields_GenericProfiles()
   METHOD jifaces()
   METHOD jinit_GenericProfiles_1(l_fileName)
   METHOD initProfiles_1(l_node)
   METHOD getDefaultListModelHelper_0()
   METHOD get_1(l_name)
   METHOD add_1(l_name)
   METHOD remove_1(l_name)
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD save_0()
ENDCLASS

CREATE CLASS GenericProfiles_jstatics
   VAR f_DEFAULT_PROFILES_PATH INIT e"./modules/configs/profiles/"
   VAR f_DEFAULT_PROFILE_ACTIONS_PATH
   VAR f_DEFAULT_FILE
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfiles_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfiles_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfiles_jstatics
    ::f_DEFAULT_PROFILE_ACTIONS_PATH := ( GenericProfiles_jcls():f_DEFAULT_PROFILES_PATH + e"actions/" )
    ::f_DEFAULT_FILE := ( GenericProfiles_jcls():f_DEFAULT_PROFILES_PATH + e"profiles.xml" )
   RETURN Self

METHOD initFields_GenericProfiles() CLASS GenericProfiles
   GenericProfiles_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericProfiles
   RETURN " DomNodeInterface DomDocumentMappingInterface " + ::JObject:jifaces()

    
METHOD jinit_GenericProfiles_1(l_fileName) CLASS GenericProfiles
   LOCAL l_bytes, l_idFile, l_length, l_data, l_endIndex, l_document, l_nodeList
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfiles()
        Self:f_fileName := l_fileName
        Self:f_profilesDefaultListModelHelper := DefaultListModelHelper():jinit_DefaultListModelHelper_0()
        Self:f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        IF JFile():jinit_JFile_1( l_fileName ):isFile_0()
            l_bytes := JR_NewArray( 100000, 0 )
            l_idFile := FileInputStream():jinit_FileInputStream_1( l_fileName )
            l_length := l_idFile:read_1( l_bytes )
            l_data := String_jcls():newString_1( l_bytes )
            l_endIndex := l_data:lastIndexOf_1( JR_CharString( 62 ) )
            l_document := DomDocumentHelper_jcls():create_1( l_data:substring_2( 0, JR_I32( l_endIndex + 1 ) ) )
            l_nodeList := l_document:getElementsByTagName_1( GenericProfilesData_jcls():f_NAME )
            Self:f_logUtil:putF_3( ( e"Number Of Profiles Specified: " + JR_Str( l_nodeList:getLength_0() ) ), Self, e"Contructor" )
            IF ( l_nodeList != NIL )
                ::initProfiles_1( l_nodeList:item_1( 0 ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( GenericProfileActionData_jcls():f_NAME + e" Name Node Node Children" ) ) ) )
            ENDIF
            Self:f_logUtil:putF_3( ( ( e"Loaded: " + JR_Str( Self:f_hashMap:size_0() ) ) + e" Configuration Profile Actions" ), Self, e"Contructor" )
        ELSE
            Self:f_logUtil:putF_3( ( e"No Generic Profile: " + l_fileName ), Self, e"Contructor" )
        ENDIF
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
   RETURN Self

    
METHOD initProfiles_1(l_node) CLASS GenericProfiles
   LOCAL l_nodeList, l_index, jvforN71767, l_profileNameNode, l_genericProfile
        l_nodeList := l_node:getChildNodes_0()
        l_index := 0
        jvforN71767 := .T.
        DO WHILE IIF( jvforN71767, ( jvforN71767 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_profileNameNode := l_nodeList:item_1( l_index )
            IF ( l_profileNameNode:getNodeName_0():compareTo_1( GenericProfileData_jcls():f_NAME ) == 0 )
                l_genericProfile := GenericProfile():jinit_GenericProfile_1( l_profileNameNode )
                Self:f_hashMap:put_2( l_genericProfile:getName_0(), l_genericProfile )
                ::getDefaultListModelHelper_0():add_1( l_genericProfile:getName_0() )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getDefaultListModelHelper_0() CLASS GenericProfiles
        RETURN Self:f_profilesDefaultListModelHelper

    
METHOD get_1(l_name) CLASS GenericProfiles
   LOCAL l_genericProfile, l_commonStrings
        l_genericProfile := Self:f_hashMap:get_1( l_name )
        IF ( l_genericProfile == NIL )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( ( ( ( e"No Generic Profile Named: " + l_name ) + e" availability was: " ) + JR_Str( Self:f_hashMap ) ), Self, l_commonStrings:f_GET )
        ENDIF
        RETURN l_genericProfile

    
METHOD add_1(l_name) CLASS GenericProfiles
        Self:f_hashMap:put_2( l_name, GenericProfile():jinit_GenericProfile_1( l_name ) )
        ::getDefaultListModelHelper_0():add_1( l_name )
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
        ::save_0()
    RETURN NIL

    
METHOD remove_1(l_name) CLASS GenericProfiles
        Self:f_hashMap:remove_1( l_name )
        ::getDefaultListModelHelper_0():remove_1( l_name )
        ::getDefaultListModelHelper_0():initDefaultModelList_0()
        ::save_0()
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericProfiles
   LOCAL l_node, l_set, l_nameArray, l_size, l_index, jvforN73076, l_genericProfile
        l_node := l_document:createElement_1( GenericProfilesData_jcls():f_NAME )
        l_set := Self:f_hashMap:keySet_0()
        l_nameArray := l_set:toArray_0()
        l_size := Len( l_nameArray )
        l_index := 0
        jvforN73076 := .T.
        DO WHILE IIF( jvforN73076, ( jvforN73076 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_genericProfile := Self:f_hashMap:get_1( l_nameArray[ l_index + 1 ] )
            l_node:appendChild_1( l_genericProfile:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS GenericProfiles
   LOCAL l_document, l_node
        l_document := DomDocumentHelper_jcls():create_0()
        l_node := ::toXmlNode_1( l_document )
        l_document:appendChild_1( l_node )
        RETURN l_document

    
METHOD save_0() CLASS GenericProfiles
   LOCAL l_idFile, l_idOutData, l_documentString
        l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
        l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
        l_documentString := XmlDocumentHelper_jcls():toString_1( ::toXmlDoc_0() )
        l_idOutData:writeBytes_1( l_documentString )
    RETURN NIL



