// Generated Code Do Not Modify
// package org.allbinary.ag.game.vector
#include "hbclass.ch"

CREATE CLASS HealthVectorData INHERIT JObject
   METHOD initFields_HealthVectorData()
   METHOD jinit_HealthVectorData_0()
ENDCLASS

CREATE CLASS HealthVectorData_jstatics
   VAR f_points
   METHOD jclinit()
ENDCLASS

FUNCTION HealthVectorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthVectorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthVectorData_jstatics
    ::f_points := { { { 2, 1 }, { 3, 2 }, { 3, 2 }, { 4, 1 }, { 4, 1 }, { 5, 1 }, { 5, 1 }, { 6, 2 }, { 6, 2 }, { 6, 3 }, { 6, 3 }, { 3, 6 }, { 3, 6 }, { 0, 3 }, { 0, 3 }, { 0, 2 }, { 0, 2 }, { 1, 1 }, { 1, 1 }, { 2, 1 }, { 1000, 1000 } } }
   RETURN Self

METHOD initFields_HealthVectorData() CLASS HealthVectorData
   HealthVectorData_jcls()
   RETURN Self

METHOD jinit_HealthVectorData_0() CLASS HealthVectorData
   ::JObject:jinit_JObject_0()
   ::initFields_HealthVectorData()
   RETURN Self



