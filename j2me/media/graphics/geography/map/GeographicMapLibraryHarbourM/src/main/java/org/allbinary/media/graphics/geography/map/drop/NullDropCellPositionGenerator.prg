// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include "hbclass.ch"

CREATE CLASS NullDropCellPositionGenerator INHERIT BaseDropCellPositionGenerator
   MESSAGE initFields_NullDropCellPositionGenerator METHOD jm1()
   MESSAGE jinit_NullDropCellPositionGenerator_0 METHOD jm2()
ENDCLASS

CREATE CLASS NullDropCellPositionGenerator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullDropCellPositionGenerator_jstatics
    ::f_instance := NullDropCellPositionGenerator():jinit_NullDropCellPositionGenerator_0()
   RETURN Self

METHOD jm1() CLASS NullDropCellPositionGenerator
   NullDropCellPositionGenerator_jcls()
   RETURN Self

METHOD jm2() CLASS NullDropCellPositionGenerator
   ::BaseDropCellPositionGenerator:jinit_BaseDropCellPositionGenerator_0()
   ::initFields_NullDropCellPositionGenerator()
   RETURN Self

    
METHOD getInstance_0() CLASS NullDropCellPositionGenerator_jstatics
        RETURN NullDropCellPositionGenerator_jcls():f_instance



