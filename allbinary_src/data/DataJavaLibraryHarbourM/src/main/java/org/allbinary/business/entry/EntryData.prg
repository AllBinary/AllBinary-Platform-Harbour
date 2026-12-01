// Generated Code Do Not Modify
// package org.allbinary.business.entry
#include "hbclass.ch"

CREATE CLASS EntryData INHERIT JObject
   VAR f_ID
   VAR f_ENCRYPTION
   VAR f_TIMECREATED
   VAR f_LASTMODIFIED
   VAR f_DEFAULT
   VAR f_SPECIAL
   VAR f_ENABLE
   VAR f_YES
   VAR f_NO
   METHOD initFields_EntryData()
   METHOD jinit_EntryData_0()
ENDCLASS

CREATE CLASS EntryData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EntryData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EntryData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EntryData_jstatics
    ::f_instance := EntryData():jinit_EntryData_0()
   RETURN Self

METHOD initFields_EntryData() CLASS EntryData
   EntryData_jcls()
    ::f_ID := e"ENTRY_ID"
    ::f_ENCRYPTION := e"ENTRY_ENCRYPTION"
    ::f_TIMECREATED := e"ENTRY_TIMECREATED"
    ::f_LASTMODIFIED := e"ENTRY_LASTMODIFIED"
    ::f_DEFAULT := e"ENTRY_DEFAULT"
    ::f_SPECIAL := e"ENTRY_SPECIAL"
    ::f_ENABLE := e"ENTRY_ENABLE"
    ::f_YES := e"Yes"
    ::f_NO := e"No"
   RETURN Self

    
METHOD getInstance_0() CLASS EntryData_jstatics
        RETURN EntryData_jcls():f_instance

    
METHOD jinit_EntryData_0() CLASS EntryData
   ::JObject:jinit_JObject_0()
   ::initFields_EntryData()
   RETURN Self



