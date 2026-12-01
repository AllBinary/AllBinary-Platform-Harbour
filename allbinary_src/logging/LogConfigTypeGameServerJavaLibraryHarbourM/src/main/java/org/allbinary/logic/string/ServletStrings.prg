// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS ServletStrings INHERIT JObject
   VAR f_DOPOST
   VAR f_DOGET
   VAR f_REQUEST_EXCEPTION
   METHOD initFields_ServletStrings()
   METHOD jinit_ServletStrings_0()
ENDCLASS

CREATE CLASS ServletStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ServletStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServletStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServletStrings_jstatics
    ::f_instance := ServletStrings():jinit_ServletStrings_0()
   RETURN Self

METHOD initFields_ServletStrings() CLASS ServletStrings
   ServletStrings_jcls()
    ::f_DOPOST := e"doPost"
    ::f_DOGET := e"doGet"
    ::f_REQUEST_EXCEPTION := e"Request Failed"
   RETURN Self

METHOD jinit_ServletStrings_0() CLASS ServletStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ServletStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS ServletStrings_jstatics
        RETURN ServletStrings_jcls():f_instance



