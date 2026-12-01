// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game.test
#include "hbclass.ch"

CREATE CLASS TestModuleFactory INHERIT AbstractInputAutomationFactory
   VAR f_blankModuleConfigurationJPanel
   METHOD initFields_TestModuleFactory()
   METHOD jinit_TestModuleFactory_0()
   METHOD getName_0()
   METHOD getConfigurationJPanel_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS TestModuleFactory_jstatics
   VAR f_NAME
   METHOD jclinit()
ENDCLASS

FUNCTION TestModuleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestModuleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestModuleFactory_jstatics
    ::f_NAME := ( e"Test New Game" + InputAutomationModuleData_jcls():f_MODULE_NAME_END )
   RETURN Self

METHOD initFields_TestModuleFactory() CLASS TestModuleFactory
   TestModuleFactory_jcls()
   RETURN Self

    
METHOD jinit_TestModuleFactory_0() CLASS TestModuleFactory
        ::AbstractInputAutomationFactory:jinit_AbstractInputAutomationFactory_2( TestModuleFactory_jcls():f_NAME, BlankModuleConfigurationJPanel():jinit_BlankModuleConfigurationJPanel_0() )
        ::initFields_TestModuleFactory()
   RETURN Self

    
METHOD getName_0() CLASS TestModuleFactory
        RETURN TestModuleFactory_jcls():f_NAME

    
METHOD getConfigurationJPanel_0() CLASS TestModuleFactory
        RETURN Self:f_blankModuleConfigurationJPanel

    
METHOD getInstance_0() CLASS TestModuleFactory
        RETURN NIL



