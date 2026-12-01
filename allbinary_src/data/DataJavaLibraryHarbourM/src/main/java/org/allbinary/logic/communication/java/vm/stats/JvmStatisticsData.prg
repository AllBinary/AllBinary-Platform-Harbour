// Generated Code Do Not Modify
// package org.allbinary.logic.communication.java.vm.stats
#include "hbclass.ch"

CREATE CLASS JvmStatisticsData INHERIT JObject
   METHOD initFields_JvmStatisticsData()
   METHOD jinit_JvmStatisticsData_0()
ENDCLASS

CREATE CLASS JvmStatisticsData_jstatics
   VAR f_JVM_STATISTICS INIT e"JVM_STATISTICS_"
   VAR f_NAME
   VAR f_TOTAL_MEMORY_BYTES
   VAR f_TOTAL_MEMORY_KILOBYTES
   VAR f_TOTAL_MEMORY_MEGABYTES
   VAR f_FREE_MEMORY_BYTES
   VAR f_FREE_MEMORY_KILOBYTES
   VAR f_FREE_MEMORY_MEGABYTES
   VAR f_MAX_MEMORY_BYTES
   VAR f_MAX_MEMORY_KILOBYTES
   VAR f_MAX_MEMORY_MEGABYTES
   VAR f_NUMBER_OF_THREADS
   METHOD jclinit()
ENDCLASS

FUNCTION JvmStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JvmStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JvmStatisticsData_jstatics
    ::f_NAME := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"NAME" )
    ::f_TOTAL_MEMORY_BYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"TOTAL_MEMORY_BYTES" )
    ::f_TOTAL_MEMORY_KILOBYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"TOTAL_MEMORY_KILOBYTES" )
    ::f_TOTAL_MEMORY_MEGABYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"TOTAL_MEMORY_MEGABYTES" )
    ::f_FREE_MEMORY_BYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"FREE_MEMORY_BYTES" )
    ::f_FREE_MEMORY_KILOBYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"FREE_MEMORY_KILOBYTES" )
    ::f_FREE_MEMORY_MEGABYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"FREE_MEMORY_MEGABYTES" )
    ::f_MAX_MEMORY_BYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"MAX_MEMORY_BYTES" )
    ::f_MAX_MEMORY_KILOBYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"MAX_MEMORY_KILOBYTES" )
    ::f_MAX_MEMORY_MEGABYTES := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"MAX_MEMORY_MEGABYTES" )
    ::f_NUMBER_OF_THREADS := ( JvmStatisticsData_jcls():f_JVM_STATISTICS + e"NUMBER_OF_THREADS" )
   RETURN Self

METHOD initFields_JvmStatisticsData() CLASS JvmStatisticsData
   JvmStatisticsData_jcls()
   RETURN Self

    
METHOD jinit_JvmStatisticsData_0() CLASS JvmStatisticsData
        ::JObject:jinit_JObject_0(  )
        ::initFields_JvmStatisticsData()
   RETURN Self



