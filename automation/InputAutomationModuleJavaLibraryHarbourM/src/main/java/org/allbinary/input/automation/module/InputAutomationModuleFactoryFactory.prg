// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleFactoryFactory INHERIT JObject
   VAR f_logUtil
   VAR f_hashMap
   VAR f_defaultListModelHelper
   VAR f_helpSetListenerInterface
   MESSAGE initFields_InputAutomationModule_e74c8629fc METHOD jm1()
   MESSAGE jinit_InputAutomationModuleFactoryFactory_2 METHOD jm2(l_inputAutomationModuleConfigurations, l_helpSetListenerInterface)
   METHOD add_1(l_inputAutomationModuleConfiguration)
   METHOD getListModel_0()
   METHOD getInstance_1(l_moduleName)
ENDCLASS

CREATE CLASS InputAutomationModuleFactoryFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleFactoryFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleFactoryFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleFactoryFactory_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleFactoryFactory
   InputAutomationModuleFactoryFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_inputAutomationModuleConfigurations, l_helpSetListenerInterface) CLASS InputAutomationModuleFactoryFactory
   LOCAL l_collection, l_iterator, l_inputAutomationModuleConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_e74c8629fc()
        Self:f_helpSetListenerInterface := l_helpSetListenerInterface
        Self:f_defaultListModelHelper := DefaultListModelHelper():jinit_DefaultListModelHelper_0()
        Self:f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_collection := l_inputAutomationModuleConfigurations:getHashMap_0():values_0()
        l_iterator := l_collection:iterator_0()
        l_inputAutomationModuleConfiguration := NIL
        DO WHILE l_iterator:hasNext_0()
            l_inputAutomationModuleConfiguration := l_iterator:next_0()
            ::add_1( l_inputAutomationModuleConfiguration )
        ENDDO
        Self:f_defaultListModelHelper:initDefaultModelList_0()
        Self:f_logUtil:putF_3( ( ( ( ( e"Loaded " + JR_Str( Self:f_hashMap:size_0() ) ) + e"/" ) + JR_Str( Self:f_defaultListModelHelper:getListModel_0():getSize_0() ) ) + e" Input Automation Modules" ), Self, e"Contructor" )
   RETURN Self

    
METHOD add_1(l_inputAutomationModuleConfiguration) CLASS InputAutomationModuleFactoryFactory
   LOCAL l_inputAutomationModuleInterface, l_helpSet, l_helpSetEvent
        l_inputAutomationModuleInterface := l_inputAutomationModuleConfiguration:getInputAutomationModuleInterface_0()
        Self:f_hashMap:put_2( l_inputAutomationModuleConfiguration:getName_0(), l_inputAutomationModuleInterface )
        Self:f_defaultListModelHelper:add_1( l_inputAutomationModuleConfiguration:getName_0() )
        l_helpSet := l_inputAutomationModuleInterface:getHelpSet_0()
        IF ( ! JavaHelpSetNotifier_jcls():isNotified_1( l_helpSet ) )
            l_helpSetEvent := HelpSetEvent():jinit_HelpSetEvent_3( Self, l_helpSet, HelpSetEvent_jcls():f_HELPSET_ADDED )
            Self:f_helpSetListenerInterface:helpSetAdded_1( l_helpSetEvent )
        ENDIF
    RETURN NIL

    
METHOD getListModel_0() CLASS InputAutomationModuleFactoryFactory
        RETURN Self:f_defaultListModelHelper:getListModel_0()

    
METHOD getInstance_1(l_moduleName) CLASS InputAutomationModuleFactoryFactory
   LOCAL l_commonStrings, l_inputAutomationModuleFactoryInterface
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( ( e"Getting Module: " + l_moduleName ), Self, l_commonStrings:f_GET_INSTANCE )
        l_inputAutomationModuleFactoryInterface := Self:f_hashMap:get_1( l_moduleName )
        IF ( l_inputAutomationModuleFactoryInterface == NIL )
            Self:f_logUtil:putF_3( ( ( e"Module: " + l_moduleName ) + e" was null" ), Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        RETURN l_inputAutomationModuleFactoryInterface



