// Generated Code Do Not Modify
// package org.allbinary.input.automation.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationConfigurationUtil INHERIT JObject
   MESSAGE initFields_InputAutomationConfigurationUtil METHOD jm1()
   MESSAGE jinit_InputAutomationConfigurationUtil_0 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationConfigurationUtil_jstatics
   METHOD jclinit()
   METHOD getChangeEvent_1(l_inputAutomationModuleInterface)
ENDCLASS

FUNCTION InputAutomationConfigurationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationConfigurationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationConfigurationUtil_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationConfigurationUtil
   InputAutomationConfigurationUtil_jcls()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationConfigurationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationConfigurationUtil()
   RETURN Self

    
METHOD getChangeEvent_1(l_inputAutomationModuleInterface) CLASS InputAutomationConfigurationUtil_jstatics
   LOCAL l_inputAutomationModuleConfiguration, l_inputAutomationConfigurationMo_ed39008031
        l_inputAutomationModuleConfiguration := InputAutomationModuleConfiguration():jinit_InputAutomationModuleConfiguration_1( l_inputAutomationModuleInterface )
        l_inputAutomationConfigurationMo_ed39008031 := InputAutomationConfigurationModu_350ac5a164():jinit_InputAutomationConfigurati_0670683211( l_inputAutomationModuleConfiguration )
        RETURN l_inputAutomationConfigurationMo_ed39008031



