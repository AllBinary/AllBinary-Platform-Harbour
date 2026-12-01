// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS AbstractInputAutomationFactory INHERIT InputAutomationModuleFactoryInterface
   VAR f_name
   VAR f_jPanel
   VAR f_helpSet
   MESSAGE initFields_AbstractInputAutomationFactory METHOD jm1()
   MESSAGE jinit_AbstractInputAutomationFactory_3 METHOD jm2(l_name, l_jPanel, l_helpSet)
   MESSAGE jinit_AbstractInputAutomationFactory_2 METHOD jm3(l_name, l_jPanel)
   METHOD getName_0()
   METHOD getConfigurationJPanel_0()
   METHOD getHelpSet_0()
ENDCLASS

CREATE CLASS AbstractInputAutomationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbstractInputAutomationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbstractInputAutomationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbstractInputAutomationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AbstractInputAutomationFactory
   AbstractInputAutomationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_name, l_jPanel, l_helpSet) CLASS AbstractInputAutomationFactory
   ::InputAutomationModuleFactoryInterface:jinit_InputAutomationModuleFacto_b97ba429c3()
   ::initFields_AbstractInputAutomationFactory()
        Self:f_name := l_name
        Self:f_jPanel := l_jPanel
        Self:f_helpSet := l_helpSet
   RETURN Self

    
METHOD jm3(l_name, l_jPanel) CLASS AbstractInputAutomationFactory
   LOCAL l_url
   ::InputAutomationModuleFactoryInterface:jinit_InputAutomationModuleFacto_b97ba429c3()
   ::initFields_AbstractInputAutomationFactory()
        Self:f_name := l_name
        Self:f_jPanel := l_jPanel
        l_url := JR_GetClass( Self ):getResource_1( e"/help/Help.hs" )
        Self:f_helpSet := JavaHelpUtil_jcls():getInstance_0():getHelpSet_1( l_url )
   RETURN Self

    
METHOD getName_0() CLASS AbstractInputAutomationFactory
        RETURN Self:f_name

    
METHOD getConfigurationJPanel_0() CLASS AbstractInputAutomationFactory
        RETURN Self:f_jPanel

    
METHOD getHelpSet_0() CLASS AbstractInputAutomationFactory
        RETURN Self:f_helpSet



