// Generated Code Do Not Modify
// package org.allbinary.logic.communication.java.vm.stats
#include "hbclass.ch"

CREATE CLASS JvmStatistics INHERIT JObject
   VAR f_runtime
   METHOD initFields_JvmStatistics()
   METHOD jinit_JvmStatistics_0()
   METHOD getFreeMemoryBytes_0()
   METHOD getFreeMemoryKilobytes_0()
   METHOD getFreeMemoryMegabytes_0()
   METHOD getMaxMemoryBytes_0()
   METHOD getMaxMemoryKilobytes_0()
   METHOD getMaxMemoryMegabytes_0()
   METHOD getTotalMemoryBytes_0()
   METHOD getTotalMemoryKilobytes_0()
   METHOD getTotalMemoryMegabytes_0()
   METHOD getFreeMemoryBytesLong_0()
   METHOD getFreeMemoryKilobytesLong_0()
   METHOD getFreeMemoryMegabytesLong_0()
   METHOD getMaxMemoryBytesLong_0()
   METHOD getMaxMemoryKilobytesLong_0()
   METHOD getMaxMemoryMegabytesLong_0()
   METHOD getTotalMemoryBytesLong_0()
   METHOD getTotalMemoryKilobytesLong_0()
   METHOD getTotalMemoryMegabytesLong_0()
   METHOD getFreeMemoryBytesString_0()
   METHOD getFreeMemoryKilobytesString_0()
   METHOD getFreeMemoryMegabytesString_0()
   METHOD getMaxMemoryBytesString_0()
   METHOD getMaxMemoryKilobytesString_0()
   METHOD getMaxMemoryMegabytesString_0()
   METHOD getTotalMemoryBytesString_0()
   METHOD getTotalMemoryKilobytesString_0()
   METHOD getTotalMemoryMegabytesString_0()
   METHOD getNumberOfThreads_0()
   METHOD getNumberOfThreadsLong_0()
   METHOD getNumberOfThreadsString_0()
   METHOD collectGarbage_0()
ENDCLASS

CREATE CLASS JvmStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JvmStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JvmStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JvmStatistics_jstatics
   RETURN Self

METHOD initFields_JvmStatistics() CLASS JvmStatistics
   JvmStatistics_jcls()
   RETURN Self

    
METHOD jinit_JvmStatistics_0() CLASS JvmStatistics
   ::JObject:jinit_JObject_0()
   ::initFields_JvmStatistics()
        Self:f_runtime := Runtime_jcls():getRuntime_0()
   RETURN Self

    
METHOD getFreeMemoryBytes_0() CLASS JvmStatistics
        RETURN Self:f_runtime:freeMemory_0()

    
METHOD getFreeMemoryKilobytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getFreeMemoryBytes_0(), 1024 )

    
METHOD getFreeMemoryMegabytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getFreeMemoryKilobytes_0(), 1024 )

    
METHOD getMaxMemoryBytes_0() CLASS JvmStatistics
        RETURN Self:f_runtime:maxMemory_0()

    
METHOD getMaxMemoryKilobytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getMaxMemoryBytes_0(), 1024 )

    
METHOD getMaxMemoryMegabytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getMaxMemoryKilobytes_0(), 1024 )

    
METHOD getTotalMemoryBytes_0() CLASS JvmStatistics
        RETURN Self:f_runtime:totalMemory_0()

    
METHOD getTotalMemoryKilobytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getTotalMemoryBytes_0(), 1024 )

    
METHOD getTotalMemoryMegabytes_0() CLASS JvmStatistics
        RETURN JR_LDiv( ::getTotalMemoryKilobytes_0(), 1024 )

    
METHOD getFreeMemoryBytesLong_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryBytes_0()

    
METHOD getFreeMemoryKilobytesLong_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryKilobytes_0()

    
METHOD getFreeMemoryMegabytesLong_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryMegabytes_0()

    
METHOD getMaxMemoryBytesLong_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryBytes_0()

    
METHOD getMaxMemoryKilobytesLong_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryKilobytes_0()

    
METHOD getMaxMemoryMegabytesLong_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryMegabytes_0()

    
METHOD getTotalMemoryBytesLong_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryBytes_0()

    
METHOD getTotalMemoryKilobytesLong_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryKilobytes_0()

    
METHOD getTotalMemoryMegabytesLong_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryMegabytes_0()

    
METHOD getFreeMemoryBytesString_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryBytesLong_0():toString_0()

    
METHOD getFreeMemoryKilobytesString_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryKilobytesLong_0():toString_0()

    
METHOD getFreeMemoryMegabytesString_0() CLASS JvmStatistics
        RETURN ::getFreeMemoryMegabytesLong_0():toString_0()

    
METHOD getMaxMemoryBytesString_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryBytesLong_0():toString_0()

    
METHOD getMaxMemoryKilobytesString_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryKilobytesLong_0():toString_0()

    
METHOD getMaxMemoryMegabytesString_0() CLASS JvmStatistics
        RETURN ::getMaxMemoryMegabytesLong_0():toString_0()

    
METHOD getTotalMemoryBytesString_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryBytesLong_0():toString_0()

    
METHOD getTotalMemoryKilobytesString_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryKilobytesLong_0():toString_0()

    
METHOD getTotalMemoryMegabytesString_0() CLASS JvmStatistics
        RETURN ::getTotalMemoryMegabytesLong_0():toString_0()

    
METHOD getNumberOfThreads_0() CLASS JvmStatistics
        RETURN JThread_jcls():activeCount_0()

    
METHOD getNumberOfThreadsLong_0() CLASS JvmStatistics
        RETURN ::getNumberOfThreads_0()

    
METHOD getNumberOfThreadsString_0() CLASS JvmStatistics
        RETURN ::getNumberOfThreadsLong_0():toString_0()

    
METHOD collectGarbage_0() CLASS JvmStatistics
        Self:f_runtime:gc_0()
    RETURN NIL



