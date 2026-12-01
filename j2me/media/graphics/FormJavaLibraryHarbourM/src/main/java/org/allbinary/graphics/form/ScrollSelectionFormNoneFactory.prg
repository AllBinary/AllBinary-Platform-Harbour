// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionFormNoneFactory INHERIT JObject
   MESSAGE initFields_ScrollSelectionFormNoneFactory METHOD jm1()
   MESSAGE jinit_ScrollSelectionFormNoneFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ScrollSelectionFormNoneFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScrollSelectionFormNoneFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionFormNoneFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionFormNoneFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollSelectionFormNoneFactory
   ScrollSelectionFormNoneFactory_jcls()
   RETURN Self

METHOD jm2() CLASS ScrollSelectionFormNoneFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ScrollSelectionFormNoneFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ScrollSelectionFormNoneFactory_jstatics
        RETURN ScrollSelectionForm_jcls():getNullScrollSelectionFormHorizontal_0()



