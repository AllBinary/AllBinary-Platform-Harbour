// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleConfigurations INHERIT JObject
   VAR f_logUtil
   VAR f_hashMap
   MESSAGE initFields_InputAutomationModule_3942861b99 METHOD jm1()
   MESSAGE jinit_InputAutomationModuleConfi_e2ef2ad88b METHOD jm2(l_abeClientInformation, l_file)
   MESSAGE jinit_InputAutomationModuleConfi_23950194aa METHOD jm3(l_abeClientInformation, l_document)
   MESSAGE jinit_InputAutomationModuleConfigurations_1 METHOD jm4(l_inputAutomationModuleConfigurationList)
   MESSAGE jinit_InputAutomationModuleConfigurations_0 METHOD jm5()
   METHOD add_1(l_inputAutomationModuleConfiguration)
   METHOD remove_1(l_inputAutomationModuleConfiguration)
   METHOD getHashMap_0()
   METHOD setHashMap_1(l_hashMap)
   MESSAGE jinit_InputAutomationModuleConfigurations_2 METHOD jm6(a1, a2)
ENDCLASS

CREATE CLASS InputAutomationModuleConfigurations_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleConfigurations_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleConfigurations_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleConfigurations_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleConfigurations
   InputAutomationModuleConfigurations_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_abeClientInformation, l_file) CLASS InputAutomationModuleConfigurations
   LOCAL l_bytes, l_idFile, l_length, l_data, l_endIndex, l_document, l_nodeList, l_nameNodeList, l_index, jvforN78290, l_node
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_3942861b99()
        ::setHashMap_1( HashMap():jinit_HashMap_0() )
        l_bytes := JR_NewArray( 100000, 0 )
        l_idFile := FileInputStream():jinit_FileInputStream_1( l_file )
        l_length := l_idFile:read_1( l_bytes )
        l_data := String_jcls():newString_1( l_bytes )
        l_endIndex := l_data:lastIndexOf_1( JR_CharString( 62 ) )
        l_document := DomDocumentHelper_jcls():create_1( l_data:substring_2( 0, JR_I32( l_endIndex + 1 ) ) )
        l_nodeList := l_document:getElementsByTagName_1( NewInputAutomationModulesData_jcls():f_NAME )
        IF ( l_nodeList:getLength_0() > 0 )
            l_nameNodeList := l_document:getElementsByTagName_1( InputAutomationModuleData_jcls():f_NAME )
            Self:f_logUtil:putF_3( ( e"Number Of Module(s) Specified: " + JR_Str( l_nameNodeList:getLength_0() ) ), Self, e"Contructor" )
            l_index := 0
            jvforN78290 := .T.
            DO WHILE IIF( jvforN78290, ( jvforN78290 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nameNodeList:getLength_0() ) )
                l_node := l_nameNodeList:item_1( l_index )
                ::add_1( InputAutomationModuleConfiguration():jinit_InputAutomationModuleConfiguration_2( l_abeClientInformation, l_node ) )
            ENDDO
        ENDIF
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_document) CLASS InputAutomationModuleConfigurations
   LOCAL l_nameNodeList, l_index, jvforN78727, l_node
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_3942861b99()
        ::setHashMap_1( HashMap():jinit_HashMap_0() )
        l_nameNodeList := l_document:getElementsByTagName_1( InputAutomationModuleData_jcls():f_NAME )
        Self:f_logUtil:putF_3( ( e"Number Of Module(s) Specified: " + JR_Str( l_nameNodeList:getLength_0() ) ), Self, e"Contructor" )
        l_index := 0
        jvforN78727 := .T.
        DO WHILE IIF( jvforN78727, ( jvforN78727 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nameNodeList:getLength_0() ) )
            l_node := l_nameNodeList:item_1( l_index )
            ::add_1( InputAutomationModuleConfiguration():jinit_InputAutomationModuleConfiguration_2( l_abeClientInformation, l_node ) )
        ENDDO
   RETURN Self

    
METHOD jm4(l_inputAutomationModuleConfigurationList) CLASS InputAutomationModuleConfigurations
   LOCAL l_size, l_inputAutomationModuleConfiguration, l_index, jvforN79100
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_3942861b99()
        ::setHashMap_1( HashMap():jinit_HashMap_0() )
        l_size := l_inputAutomationModuleConfigurationList:size_0()
        l_inputAutomationModuleConfiguration := NIL
        l_index := 0
        jvforN79100 := .T.
        DO WHILE IIF( jvforN79100, ( jvforN79100 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_inputAutomationModuleConfiguration := l_inputAutomationModuleConfigurationList:get_1( l_index )
            ::add_1( l_inputAutomationModuleConfiguration )
        ENDDO
   RETURN Self

    
METHOD jm5() CLASS InputAutomationModuleConfigurations
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_3942861b99()
        ::setHashMap_1( HashMap():jinit_HashMap_0() )
   RETURN Self

    
METHOD add_1(l_inputAutomationModuleConfiguration) CLASS InputAutomationModuleConfigurations
        ::getHashMap_0():put_2( l_inputAutomationModuleConfiguration:getClassName_0(), l_inputAutomationModuleConfiguration )
    RETURN NIL

    
METHOD remove_1(l_inputAutomationModuleConfiguration) CLASS InputAutomationModuleConfigurations
        ::getHashMap_0():remove_1( l_inputAutomationModuleConfiguration:getClassName_0() )
    RETURN NIL

    
METHOD getHashMap_0() CLASS InputAutomationModuleConfigurations
        RETURN Self:f_hashMap

    
METHOD setHashMap_1(l_hashMap) CLASS InputAutomationModuleConfigurations
        Self:f_hashMap := l_hashMap
    RETURN NIL


METHOD jm6(a1, a2) CLASS InputAutomationModuleConfigurations
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "JFile")
        RETURN ::jinit_InputAutomationModuleConfi_e2ef2ad88b(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "Document")
        RETURN ::jinit_InputAutomationModuleConfi_23950194aa(a1, a2)
    ENDIF
    RETURN ::jinit_InputAutomationModuleConfi_e2ef2ad88b(a1, a2)


