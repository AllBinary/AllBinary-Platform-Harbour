// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfigurationInterfaceFactory INHERIT JObject
   MESSAGE initFields_UserConfigurationInterfaceFactory METHOD jm1()
   MESSAGE jinit_UserConfigurationInterfaceFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS UserConfigurationInterfaceFactory_jstatics
   VAR f_configurationName INIT e"DefaultUserConfiguration"
   METHOD jclinit()
   MESSAGE getInstance_1_Document METHOD jm1(l_document)
   MESSAGE getInstance_1_UserRole METHOD jm2(l_userRole)
   METHOD getInstance_0()
   METHOD getInstance_1(a1)
ENDCLASS

FUNCTION UserConfigurationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfigurationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfigurationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS UserConfigurationInterfaceFactory
   UserConfigurationInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS UserConfigurationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfigurationInterfaceFactory()
   RETURN Self

    
METHOD jm1(l_document) CLASS UserConfigurationInterfaceFactory_jstatics
   LOCAL l_configurationNode
        l_configurationNode := DomSearchHelper_jcls():getNode_2( UserConfigurationData_jcls():f_NAME, l_document:getChildNodes_0() )
        RETURN UserConfigurationView():jinit_UserConfigurationView_1( l_configurationNode ):getUserConfigurationInterface_0()

    
METHOD jm2(l_userRole) CLASS UserConfigurationInterfaceFactory_jstatics
   LOCAL l_abPath, l_documentString, l_document
        l_abPath := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_USERCONFIGURATIONPATH ), ( ( ( UserConfigurationInterfaceFactory_jcls():f_configurationName + l_userRole:toString_0() ) + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + UserConfigurationData_jcls():f_UNCRYPTED_EXTENSION ) )
        l_documentString := CryptFileReader():jinit_CryptFileReader_2( UserConfigurationData_jcls():f_UNCRYPTED_EXTENSION, UserConfigurationData_jcls():f_ENCRYPTED_EXTENSION ):get_1( l_abPath )
        l_document := DomDocumentHelper_jcls():create_1( l_documentString )
        RETURN UserConfigurationInterfaceFactory_jcls():getInstance_1( l_document )

    
METHOD getInstance_0() CLASS UserConfigurationInterfaceFactory_jstatics
        RETURN UserConfiguration():jinit_UserConfiguration_0()


METHOD getInstance_1(a1) CLASS UserConfigurationInterfaceFactory_jstatics
    IF JR_IsA(a1, "Document")
        RETURN ::getInstance_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "UserRole")
        RETURN ::getInstance_1_UserRole(a1)
    ENDIF
    RETURN ::getInstance_1_Document(a1)


