// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SequenceInterface INHERIT JObject
   METHOD jinit_SequenceInterface_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
ENDCLASS

CREATE CLASS SequenceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SequenceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SequenceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SequenceInterface_jstatics
   RETURN Self

METHOD jinit_SequenceInterface_0() CLASS SequenceInterface
   RETURN Self

    
METHOD setSequence_1(l_sequence) CLASS SequenceInterface
   Break( JR_AbstractMethod( "setSequence" ) )
   RETURN NIL

    
METHOD getSequence_0() CLASS SequenceInterface
   Break( JR_AbstractMethod( "getSequence" ) )
   RETURN NIL



