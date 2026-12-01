// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS EmailInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_EmailInterface_0()
   METHOD getDebugInfo_0()
   METHOD getMimeMessage_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS EmailInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS EmailInterface
   RETURN " DomNodeInterface DomDocumentMappingInterface " + ::JObject:jifaces()

METHOD jinit_EmailInterface_0() CLASS EmailInterface
   RETURN Self

    
METHOD getDebugInfo_0() CLASS EmailInterface
   Break( JR_AbstractMethod( "getDebugInfo" ) )
   RETURN NIL

    
METHOD getMimeMessage_0() CLASS EmailInterface
   Break( JR_AbstractMethod( "getMimeMessage" ) )
   RETURN NIL

    
METHOD log_0() CLASS EmailInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



