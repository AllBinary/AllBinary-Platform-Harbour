// Generated Code Do Not Modify
// package org.allbinary.game.ag.vector
#include "hbclass.ch"

CREATE CLASS MineVectorData INHERIT JObject
   METHOD initFields_MineVectorData()
   METHOD jinit_MineVectorData_0()
ENDCLASS

CREATE CLASS MineVectorData_jstatics
   VAR f_points
   METHOD jclinit()
ENDCLASS

FUNCTION MineVectorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineVectorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineVectorData_jstatics
    ::f_points := { { { 10, 5 }, { 2, 6 }, { 1000, 1000 }, { 2, 2 }, { 10, 9 }, { 1000, 1000 }, { 10, 2 }, { 2, 9 }, { 1000, 1000 }, { 2, 5 }, { 10, 6 }, { 1000, 1000 }, { 7, 9 }, { 5, 2 }, { 1000, 1000 }, { 7, 2 }, { 5, 9 }, { 1000, 1000 } } }
   RETURN Self

METHOD initFields_MineVectorData() CLASS MineVectorData
   MineVectorData_jcls()
   RETURN Self

    
METHOD jinit_MineVectorData_0() CLASS MineVectorData
   ::JObject:jinit_JObject_0()
   ::initFields_MineVectorData()
   RETURN Self



