// Generated Code Do Not Modify
// package org.allbinary.input.automation.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationConfigurationFactory INHERIT JObject
   VAR f_logUtil
   VAR f_inputAutomationConfiguration
   MESSAGE initFields_InputAutomationConfig_1d94c91f04 METHOD jm1()
   MESSAGE jinit_InputAutomationConfigurationFactory_0 METHOD jm2()
   METHOD init_1(l_abeClientInformation)
ENDCLASS

CREATE CLASS InputAutomationConfigurationFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputAutomationConfigurationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationConfigurationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationConfigurationFactory_jstatics
    ::f_instance := InputAutomationConfigurationFactory():jinit_InputAutomationConfigurationFactory_0()
   RETURN Self

METHOD jm1() CLASS InputAutomationConfigurationFactory
   InputAutomationConfigurationFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_inputAutomationConfiguration := NIL
   RETURN Self

    
METHOD getInstance_0() CLASS InputAutomationConfigurationFactory_jstatics
        RETURN InputAutomationConfigurationFactory_jcls():f_instance

    
METHOD jm2() CLASS InputAutomationConfigurationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationConfig_1d94c91f04()
   RETURN Self

    
METHOD init_1(l_abeClientInformation) CLASS InputAutomationConfigurationFactory
   LOCAL l_logUtil, l_commonStrings, l_INPUT_AUTOMATION_CONFIGURATION, l_file, l_jaxbContext, l_unmarshaller, l_root, l_inputAutomationModuleConfigurationList, l_size, l_inputAutomationModuleConfiguration, l_index, jvforN78310
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_INPUT_AUTOMATION_CONFIGURATION := e"InputAutomationConfiguration"
        l_file := InputAutomationConfiguration_jcls():getFile_0()
        IF l_file:isFile_0()
            l_logUtil:putF_3( e"LoadingConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings:f_INIT )
            l_jaxbContext := JAXBContext_jcls():newInstance_1( JR_ClassOf( "InputAutomationConfiguration" ) )
            l_unmarshaller := l_jaxbContext:createUnmarshaller_0()
            l_root := l_unmarshaller:unmarshal_2( StreamSource():jinit_StreamSource_1( FileInputStream():jinit_FileInputStream_1( l_file ) ), JR_ClassOf( "InputAutomationConfiguration" ) )
            Self:f_inputAutomationConfiguration := l_root:getValue_0()
            l_inputAutomationModuleConfigurationList := Self:f_inputAutomationConfiguration:getInputAutomationModuleConfigurationList_0()
            l_logUtil:putF_3( ( ( ( e"isInstalled: " + JR_BoolString( Self:f_inputAutomationConfiguration:isInstalled_0() ) ) + e" inputAutomationModuleConfigurationList: " ) + JR_Str( l_inputAutomationModuleConfigurationList ) ), l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings:f_INIT )
            IF ( l_inputAutomationModuleConfigurationList != NIL )
                l_size := l_inputAutomationModuleConfigurationList:size_0()
                l_inputAutomationModuleConfiguration := NIL
                l_index := 0
                jvforN78310 := .T.
                DO WHILE IIF( jvforN78310, ( jvforN78310 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_inputAutomationModuleConfiguration := l_inputAutomationModuleConfigurationList:get_1( l_index )
                    l_inputAutomationModuleConfiguration:init_1( l_abeClientInformation )
                ENDDO
            ENDIF
            l_logUtil:putF_3( e"LoadedConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings:f_INIT )
        ELSE
            l_logUtil:putF_3( e"New Configuration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings:f_INIT )
            Self:f_inputAutomationConfiguration := InputAutomationConfiguration():jinit_InputAutomationConfiguration_0()
        ENDIF
    RETURN NIL



