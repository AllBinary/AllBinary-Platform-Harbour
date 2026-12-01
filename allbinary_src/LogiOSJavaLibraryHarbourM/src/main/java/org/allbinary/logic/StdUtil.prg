// Generated Code Do Not Modify
// package org.allbinary.logic
#include "hbclass.ch"

CREATE CLASS StdUtil INHERIT JObject
   VAR f_EMPTY_VECTOR
   VAR f_NULL_TABLE
   VAR f_NULL_MAP
   METHOD initFields_StdUtil()
   METHOD jinit_StdUtil_0()
   METHOD createStack_0()
   METHOD createVector_0()
   METHOD createHashtable_0()
   METHOD createHashMap_0()
ENDCLASS

CREATE CLASS StdUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StdUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StdUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StdUtil_jstatics
    ::f_instance := StdUtil():jinit_StdUtil_0()
   RETURN Self

METHOD initFields_StdUtil() CLASS StdUtil
   StdUtil_jcls()
    ::f_EMPTY_VECTOR := ::createVector_0()
    ::f_NULL_TABLE := ::createHashtable_0()
    ::f_NULL_MAP := ::createHashMap_0()
   RETURN Self

METHOD jinit_StdUtil_0() CLASS StdUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StdUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS StdUtil_jstatics
        RETURN StdUtil_jcls():f_instance

    
METHOD createStack_0() CLASS StdUtil
        RETURN ABStack():jinit_ABStack_0()

    
METHOD createVector_0() CLASS StdUtil
        RETURN ABVector():jinit_ABVector_0()

    
METHOD createHashtable_0() CLASS StdUtil
        RETURN ABHashtable():jinit_ABHashtable_0()

    
METHOD createHashMap_0() CLASS StdUtil
        RETURN ABHashMap():jinit_ABHashMap_0()



