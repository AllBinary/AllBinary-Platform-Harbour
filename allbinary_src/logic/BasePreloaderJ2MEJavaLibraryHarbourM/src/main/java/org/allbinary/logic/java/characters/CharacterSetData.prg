// Generated Code Do Not Modify
// package org.allbinary.logic.java.characters
#include "hbclass.ch"

CREATE CLASS CharacterSetData INHERIT JObject
   VAR f_US_ASCII
   VAR f_ISO_8859_1
   VAR f_UTF_8
   VAR f_UTF_16
   VAR f_UTF_16BE
   VAR f_UTF_16LE
   METHOD initFields_CharacterSetData()
   METHOD jinit_CharacterSetData_0()
ENDCLASS

CREATE CLASS CharacterSetData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CharacterSetData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CharacterSetData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CharacterSetData_jstatics
    ::f_instance := CharacterSetData():jinit_CharacterSetData_0()
   RETURN Self

METHOD initFields_CharacterSetData() CLASS CharacterSetData
   CharacterSetData_jcls()
    ::f_US_ASCII := e"US-ASCII"
    ::f_ISO_8859_1 := e"ISO-8859-1"
    ::f_UTF_8 := e"UTF-8"
    ::f_UTF_16 := e"UTF-16"
    ::f_UTF_16BE := e"UTF-16BE"
    ::f_UTF_16LE := e"UTF-16LE"
   RETURN Self

    
METHOD getInstance_0() CLASS CharacterSetData_jstatics
        RETURN CharacterSetData_jcls():f_instance

    
METHOD jinit_CharacterSetData_0() CLASS CharacterSetData
   ::JObject:jinit_JObject_0()
   ::initFields_CharacterSetData()
   RETURN Self



