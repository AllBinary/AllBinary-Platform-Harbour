// Generated Code Do Not Modify
// package org.allbinary.logic.communication.java.vm.stats
#include "hbclass.ch"

CREATE CLASS JvmStatisticsMapping INHERIT JvmStatistics
   METHOD initFields_JvmStatisticsMapping()
   METHOD jifaces()
   METHOD jinit_JvmStatisticsMapping_0()
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS JvmStatisticsMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JvmStatisticsMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JvmStatisticsMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JvmStatisticsMapping_jstatics
   RETURN Self

METHOD initFields_JvmStatisticsMapping() CLASS JvmStatisticsMapping
   JvmStatisticsMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS JvmStatisticsMapping
   RETURN " TableMappingInterface " + ::JvmStatistics:jifaces()

    
METHOD jinit_JvmStatisticsMapping_0() CLASS JvmStatisticsMapping
        ::JvmStatistics:jinit_JvmStatistics_0(  )
        ::initFields_JvmStatisticsMapping()
   RETURN Self

    
METHOD toHashMap_0() CLASS JvmStatisticsMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( JvmStatisticsData_jcls():f_FREE_MEMORY_BYTES, ::getFreeMemoryBytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_FREE_MEMORY_KILOBYTES, ::getFreeMemoryKilobytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_FREE_MEMORY_MEGABYTES, ::getFreeMemoryMegabytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_MAX_MEMORY_BYTES, ::getMaxMemoryBytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_MAX_MEMORY_KILOBYTES, ::getMaxMemoryKilobytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_MAX_MEMORY_MEGABYTES, ::getMaxMemoryMegabytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_NUMBER_OF_THREADS, ::getNumberOfThreadsString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_TOTAL_MEMORY_BYTES, ::getTotalMemoryBytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_TOTAL_MEMORY_KILOBYTES, ::getTotalMemoryKilobytesString_0() )
        l_hashMap:put_2( JvmStatisticsData_jcls():f_TOTAL_MEMORY_MEGABYTES, ::getTotalMemoryMegabytesString_0() )
        RETURN l_hashMap

    
METHOD getKey_0() CLASS JvmStatisticsMapping
        RETURN JvmStatisticsData_jcls():f_NAME

    
METHOD toVector_0() CLASS JvmStatisticsMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( ::getFreeMemoryBytesString_0() )
        l_vector:add_1( ::getFreeMemoryKilobytesString_0() )
        l_vector:add_1( ::getFreeMemoryMegabytesString_0() )
        l_vector:add_1( ::getMaxMemoryBytesString_0() )
        l_vector:add_1( ::getMaxMemoryKilobytesString_0() )
        l_vector:add_1( ::getMaxMemoryMegabytesString_0() )
        l_vector:add_1( ::getNumberOfThreadsString_0() )
        l_vector:add_1( ::getTotalMemoryBytesString_0() )
        l_vector:add_1( ::getTotalMemoryKilobytesString_0() )
        l_vector:add_1( ::getTotalMemoryMegabytesString_0() )
        RETURN l_vector



