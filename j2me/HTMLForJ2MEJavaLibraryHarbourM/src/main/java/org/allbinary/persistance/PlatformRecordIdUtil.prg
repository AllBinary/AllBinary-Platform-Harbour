// Generated Code Do Not Modify
// package org.allbinary.persistance
#include "hbclass.ch"

CREATE CLASS PlatformRecordIdUtil INHERIT JObject
   VAR f_PLATFORM_SHORT_NAME
   METHOD initFields_PlatformRecordIdUtil()
   METHOD jinit_PlatformRecordIdUtil_0()
   METHOD getRecordId_2(l_abeClientInformation, l_baseRecordId)
ENDCLASS

CREATE CLASS PlatformRecordIdUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlatformRecordIdUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformRecordIdUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformRecordIdUtil_jstatics
    ::f_instance := PlatformRecordIdUtil():jinit_PlatformRecordIdUtil_0()
   RETURN Self

METHOD initFields_PlatformRecordIdUtil() CLASS PlatformRecordIdUtil
   PlatformRecordIdUtil_jcls()
    ::f_PLATFORM_SHORT_NAME := e"HTML"
   RETURN Self

METHOD jinit_PlatformRecordIdUtil_0() CLASS PlatformRecordIdUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformRecordIdUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PlatformRecordIdUtil_jstatics
        RETURN PlatformRecordIdUtil_jcls():f_instance

    
METHOD getRecordId_2(l_abeClientInformation, l_baseRecordId) CLASS PlatformRecordIdUtil
        RETURN StringMaker():jinit_StringMaker_0():append_1( l_abeClientInformation:toShortString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( Self:f_PLATFORM_SHORT_NAME ):append_1( l_baseRecordId ):toString_0()



