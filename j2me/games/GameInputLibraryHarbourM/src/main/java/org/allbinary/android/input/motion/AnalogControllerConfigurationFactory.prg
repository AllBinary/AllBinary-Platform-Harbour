// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS AnalogControllerConfigurationFactory INHERIT JObject
   VAR f_SCALE_FACTOR INIT 0
   VAR f_SCALE_VALUE INIT 0
   VAR f_available INIT .F.
   VAR f_analogControllerConfigurationEvent
   MESSAGE initFields_AnalogControllerConfi_468e92de31 METHOD jm1()
   MESSAGE jinit_AnalogControllerConfigurationFactory_0 METHOD jm2()
   METHOD isAvailable_0()
   METHOD setAvailable_1(l_available)
ENDCLASS

CREATE CLASS AnalogControllerConfigurationFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnalogControllerConfigurationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerConfigurationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerConfigurationFactory_jstatics
    ::f_instance := AnalogControllerConfigurationFactory():jinit_AnalogControllerConfigurationFactory_0()
   RETURN Self

METHOD jm1() CLASS AnalogControllerConfigurationFactory
   AnalogControllerConfigurationFactory_jcls()
    ::f_SCALE_FACTOR := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_FACTOR
    ::f_SCALE_VALUE := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_VALUE
    ::f_analogControllerConfigurationEvent := AnalogControllerConfigurationEvent():jinit_AnalogControllerConfigurationEvent_1( Self )
   RETURN Self

    
METHOD getInstance_0() CLASS AnalogControllerConfigurationFactory_jstatics
        RETURN AnalogControllerConfigurationFactory_jcls():f_instance

    
METHOD jm2() CLASS AnalogControllerConfigurationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogControllerConfi_468e92de31()
   RETURN Self

    
METHOD isAvailable_0() CLASS AnalogControllerConfigurationFactory
        RETURN Self:f_available

    
METHOD setAvailable_1(l_available) CLASS AnalogControllerConfigurationFactory
        Self:f_available := l_available
        AnalogControllerConfigurationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_analogControllerConfigurationEvent )
    RETURN NIL



