// Generated Code Do Not Modify
// package bundle.input.automation.module.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationConfigurationModu_bacc22a9aa INHERIT JObject
   MESSAGE jinit_InputAutomationConfigurati_ebe6ec9f00 METHOD jm1()
   METHOD onAdd_1(l_inputAutomationConfigurationChangeEvent)
   METHOD onRemove_1(l_inputAutomationConfigurationChangeEvent)
ENDCLASS

CREATE CLASS InputAutomationConfigurationModu_bacc22a9aa_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationConfigurationModu_bacc22a9aa_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationConfigurationModu_bacc22a9aa_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationConfigurationModu_bacc22a9aa_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationConfigurationModu_bacc22a9aa
   RETURN Self

    
METHOD onAdd_1(l_inputAutomationConfigurationChangeEvent) CLASS InputAutomationConfigurationModu_bacc22a9aa
   Break( JR_AbstractMethod( "onAdd" ) )
   RETURN NIL

    
METHOD onRemove_1(l_inputAutomationConfigurationChangeEvent) CLASS InputAutomationConfigurationModu_bacc22a9aa
   Break( JR_AbstractMethod( "onRemove" ) )
   RETURN NIL



