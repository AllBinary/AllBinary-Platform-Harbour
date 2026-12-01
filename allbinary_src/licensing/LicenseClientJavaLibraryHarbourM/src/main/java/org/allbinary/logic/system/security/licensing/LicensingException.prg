// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicensingException INHERIT Exception
   METHOD initFields_LicensingException()
   METHOD jinit_LicensingException_0()
   METHOD jinit_LicensingException_1(l_msg)
ENDCLASS

CREATE CLASS LicensingException_jstatics
   VAR f_serialVersionUID INIT 1
   METHOD jclinit()
ENDCLASS

FUNCTION LicensingException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicensingException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicensingException_jstatics
   RETURN Self

METHOD initFields_LicensingException() CLASS LicensingException
   LicensingException_jcls()
   RETURN Self

    
METHOD jinit_LicensingException_0() CLASS LicensingException
   ::Exception:jinit_Exception_0()
   ::initFields_LicensingException()
   RETURN Self

    
METHOD jinit_LicensingException_1(l_msg) CLASS LicensingException
        ::Exception:jinit_Exception_1( l_msg )
        ::initFields_LicensingException()
   RETURN Self



