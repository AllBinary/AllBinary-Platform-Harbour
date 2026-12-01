// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.configuration
#include "hbclass.ch"

CREATE CLASS AdminConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_contextConfigurationInterface
   METHOD initFields_AdminConfiguration()
   METHOD jifaces()
   METHOD jinit_AdminConfiguration_0()
   METHOD jinit_AdminConfiguration_1_HttpS_ab78c572ce(l_request)
   METHOD jinit_AdminConfiguration_1_HashMap(l_storeHashMap)
   METHOD getFormData_1(l_storeHashMap)
   METHOD write_0()
   METHOD getContextConfigurationInterface_0()
   METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface)
   METHOD jinit_AdminConfiguration_1(a1)
ENDCLASS

CREATE CLASS AdminConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfiguration_jstatics
   RETURN Self

METHOD initFields_AdminConfiguration() CLASS AdminConfiguration
   AdminConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AdminConfiguration
   RETURN " AdminConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_AdminConfiguration_0() CLASS AdminConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfiguration()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_contextConfigurationInterface := ContextConfigurationInterfaceFactory_jcls():getInstance_0():getInstance_1( AdminConfigurationData_jcls():f_CONTEXTNAME )
   RETURN Self

    
METHOD jinit_AdminConfiguration_1_HttpS_ab78c572ce(l_request) CLASS AdminConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfiguration()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::getFormData_1( RequestParams():jinit_RequestParams_1( l_request ):toHashMap_0() )
   RETURN Self

    
METHOD jinit_AdminConfiguration_1_HashMap(l_storeHashMap) CLASS AdminConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfiguration()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::getFormData_1( l_storeHashMap )
   RETURN Self

    
METHOD getFormData_1(l_storeHashMap) CLASS AdminConfiguration
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getFormData" )
        ::setContextConfigurationInterface_1( ContextConfiguration():jinit_ContextConfiguration_1( l_storeHashMap ) )
    RETURN NIL

    
METHOD write_0() CLASS AdminConfiguration
   LOCAL l_contextConfigurationDomDocumentMapping, l_cryptFileWriter
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping():jinit_ContextConfigurationDomDoc_02e0afbc94( ::getContextConfigurationInterface_0() )
        l_cryptFileWriter := CryptFileWriter():jinit_CryptFileWriter_2( ContextConfigurationData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, ContextConfigurationData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION )
        l_cryptFileWriter:write_2( ContextConfigurationPathUtil_jcls():getAbPath_1( AdminConfigurationData_jcls():f_CONTEXTNAME ), l_contextConfigurationDomDocumentMapping:toXmlDoc_0() )
    RETURN NIL

    
METHOD getContextConfigurationInterface_0() CLASS AdminConfiguration
        RETURN Self:f_contextConfigurationInterface

    
METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface) CLASS AdminConfiguration
        Self:f_contextConfigurationInterface := l_contextConfigurationInterface
    RETURN NIL


METHOD jinit_AdminConfiguration_1(a1) CLASS AdminConfiguration
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_AdminConfiguration_1_HttpS_ab78c572ce(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_AdminConfiguration_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_AdminConfiguration_1_HttpS_ab78c572ce(a1)


