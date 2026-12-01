// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationInterfaceFactory INHERIT JObject
   MESSAGE initFields_ContextConfigurationI_f54c157b69 METHOD jm1()
   MESSAGE jinit_ContextConfigurationInterfaceFactory_0 METHOD jm2()
   METHOD getInstance_1_Document(l_document)
   METHOD getInstance_1_String(l_contextName)
   METHOD getInstance_1(a1)
ENDCLASS

CREATE CLASS ContextConfigurationInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ContextConfigurationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationInterfaceFactory_jstatics
    ::f_instance := ContextConfigurationInterfaceFactory():jinit_ContextConfigurationInterfaceFactory_0()
   RETURN Self

METHOD jm1() CLASS ContextConfigurationInterfaceFactory
   ContextConfigurationInterfaceFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ContextConfigurationInterfaceFactory_jstatics
        RETURN ContextConfigurationInterfaceFactory_jcls():f_instance

    
METHOD jm2() CLASS ContextConfigurationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationI_f54c157b69()
   RETURN Self

    
METHOD getInstance_1_Document(l_document) CLASS ContextConfigurationInterfaceFactory
   LOCAL l_contextConfigurationData, l_contextConfigurationNode
        l_contextConfigurationData := ContextConfigurationData_jcls():getInstance_0()
        l_contextConfigurationNode := DomSearchHelper_jcls():getNode_2( l_contextConfigurationData:f_NAME, l_document:getChildNodes_0() )
        RETURN ContextConfigurationView():jinit_ContextConfigurationView_1( l_contextConfigurationNode ):getContextConfigurationInterface_0()

    
METHOD getInstance_1_String(l_contextName) CLASS ContextConfigurationInterfaceFactory
   LOCAL l_abPath, l_contextConfigurationData, l_documentString, l_document
        l_abPath := ContextConfigurationPathUtil_jcls():getAbPath_1( l_contextName )
        l_contextConfigurationData := ContextConfigurationData_jcls():getInstance_0()
        l_documentString := CryptFileReader():jinit_CryptFileReader_2( l_contextConfigurationData:f_UNCRYPTED_EXTENSION, l_contextConfigurationData:f_ENCRYPTED_EXTENSION ):get_1( l_abPath )
        l_document := DomDocumentHelper_jcls():create_1( l_documentString )
        RETURN ::getInstance_1( l_document )


METHOD getInstance_1(a1) CLASS ContextConfigurationInterfaceFactory
    IF JR_IsStr(a1)
        RETURN ::getInstance_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Document")
        RETURN ::getInstance_1_Document(a1)
    ENDIF
    RETURN ::getInstance_1_String(a1)


