// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS AbFileItemFactory INHERIT DefaultFileItemFactory
   METHOD initFields_AbFileItemFactory()
   METHOD jinit_AbFileItemFactory_0()
ENDCLASS

CREATE CLASS AbFileItemFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileItemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileItemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileItemFactory_jstatics
   RETURN Self

METHOD initFields_AbFileItemFactory() CLASS AbFileItemFactory
   AbFileItemFactory_jcls()
   RETURN Self

    
METHOD jinit_AbFileItemFactory_0() CLASS AbFileItemFactory
        ::DefaultFileItemFactory:jinit_DefaultFileItemFactory_0(  )
        ::initFields_AbFileItemFactory()
   RETURN Self



