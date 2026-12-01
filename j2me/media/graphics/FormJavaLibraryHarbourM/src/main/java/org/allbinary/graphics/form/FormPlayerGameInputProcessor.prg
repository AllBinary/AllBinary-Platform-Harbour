// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS FormPlayerGameInputProcessor INHERIT Processor
   VAR f_playerGameInputCompositeInterface
   MESSAGE initFields_FormPlayerGameInputProcessor METHOD jm1()
   MESSAGE jinit_FormPlayerGameInputProcessor_1 METHOD jm2(l_playerGameInputCompositeInterface)
   METHOD process_0()
ENDCLASS

CREATE CLASS FormPlayerGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FormPlayerGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormPlayerGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormPlayerGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS FormPlayerGameInputProcessor
   FormPlayerGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_playerGameInputCompositeInterface) CLASS FormPlayerGameInputProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_FormPlayerGameInputProcessor()
        Self:f_playerGameInputCompositeInterface := l_playerGameInputCompositeInterface
   RETURN Self

    
METHOD process_0() CLASS FormPlayerGameInputProcessor
        Self:f_playerGameInputCompositeInterface:getPlayerGameInput_0():update_0()
    RETURN NIL



