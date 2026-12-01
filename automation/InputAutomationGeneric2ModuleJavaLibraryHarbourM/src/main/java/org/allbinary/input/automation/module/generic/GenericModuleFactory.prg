// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS GenericModuleFactory INHERIT AbstractInputAutomationFactory
   METHOD initFields_GenericModuleFactory()
   METHOD jinit_GenericModuleFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS GenericModuleFactory_jstatics
   VAR f_NAME
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleFactory_jstatics
    ::f_NAME := ( e"Generic" + InputAutomationModuleData_jcls():f_MODULE_NAME_END )
   RETURN Self

METHOD initFields_GenericModuleFactory() CLASS GenericModuleFactory
   GenericModuleFactory_jcls()
   RETURN Self

    
METHOD jinit_GenericModuleFactory_0() CLASS GenericModuleFactory
        ::AbstractInputAutomationFactory:jinit_AbstractInputAutomationFactory_2( GenericModuleFactory_jcls():f_NAME, GenericModuleConfigurationJPanel():jinit_GenericModuleConfigurationJPanel_0() )
        ::initFields_GenericModuleFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GenericModuleFactory
   LOCAL l_genericProfile, l_inputAutomationActionInterface
        l_genericProfile := (::getConfigurationJPanel_0()):getSelectedGenericProfile_0()
        l_inputAutomationActionInterface := GenericInputAutomationAction():jinit_GenericInputAutomationAction_0()
        RETURN GenericInputAutomationWorker():jinit_GenericInputAutomationWorker_4( l_inputAutomationActionInterface, l_genericProfile, NoMotionRectangleConstraints():jinit_NoMotionRectangleConstraints_0(), NoImageComparatorConstraints():jinit_NoImageComparatorConstraints_0() )



