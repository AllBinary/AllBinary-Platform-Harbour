// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationTableMapping INHERIT JObject
   VAR f_contextConfigurationInterface
   MESSAGE initFields_ContextConfigurationTableMapping METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ContextConfigurationTableMapping_1 METHOD jm2(l_contextConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS ContextConfigurationTableMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextConfigurationTableMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationTableMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationTableMapping_jstatics
   RETURN Self

METHOD jm1() CLASS ContextConfigurationTableMapping
   ContextConfigurationTableMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS ContextConfigurationTableMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_contextConfigurationInterface) CLASS ContextConfigurationTableMapping
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationTableMapping()
        Self:f_contextConfigurationInterface := l_contextConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS ContextConfigurationTableMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN l_hashMap

    
METHOD getKey_0() CLASS ContextConfigurationTableMapping
        RETURN ContextConfigurationData_jcls():getInstance_0():f_NAME

    
METHOD toVector_0() CLASS ContextConfigurationTableMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_vector



