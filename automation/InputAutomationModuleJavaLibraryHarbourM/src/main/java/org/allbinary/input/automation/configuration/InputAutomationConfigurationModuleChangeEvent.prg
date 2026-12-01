// Generated Code Do Not Modify
// package org.allbinary.input.automation.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationConfigurationModu_350ac5a164 INHERIT JObject
   VAR f_inputAutomationModuleConfiguration
   MESSAGE initFields_InputAutomationConfig_ad28d18038 METHOD jm1()
   MESSAGE jinit_InputAutomationConfigurati_0670683211 METHOD jm2(l_inputAutomationModuleConfiguration)
   MESSAGE getInputAutomationModuleConfiguration_0 METHOD jm3()
   MESSAGE setInputAutomationModuleConfiguration_1 METHOD jm4(l_inputAutomationModuleConfiguration)
ENDCLASS

CREATE CLASS InputAutomationConfigurationModu_350ac5a164_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationConfigurationModu_350ac5a164_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationConfigurationModu_350ac5a164_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationConfigurationModu_350ac5a164_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationConfigurationModu_350ac5a164
   InputAutomationConfigurationModu_350ac5a164_jcls()
   RETURN Self

    
METHOD jm2(l_inputAutomationModuleConfiguration) CLASS InputAutomationConfigurationModu_350ac5a164
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationConfig_ad28d18038()
        ::setInputAutomationModuleConfiguration_1( l_inputAutomationModuleConfiguration )
   RETURN Self

    
METHOD jm3() CLASS InputAutomationConfigurationModu_350ac5a164
        RETURN Self:f_inputAutomationModuleConfiguration

    
METHOD jm4(l_inputAutomationModuleConfiguration) CLASS InputAutomationConfigurationModu_350ac5a164
        Self:f_inputAutomationModuleConfiguration := l_inputAutomationModuleConfiguration
    RETURN NIL



