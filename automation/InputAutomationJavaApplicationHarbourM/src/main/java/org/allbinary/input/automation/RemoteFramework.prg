// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS RemoteFramework INHERIT JObject
   METHOD jinit_RemoteFramework_0()
   METHOD connect_1(l_host)
   METHOD disconnect_1(l_bc)
   METHOD getSystemProperties_1(l_bc)
ENDCLASS

CREATE CLASS RemoteFramework_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteFramework_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteFramework_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteFramework_jstatics
   RETURN Self

METHOD jinit_RemoteFramework_0() CLASS RemoteFramework
   RETURN Self

    
METHOD connect_1(l_host) CLASS RemoteFramework
   Break( JR_AbstractMethod( "connect" ) )
   RETURN NIL

    
METHOD disconnect_1(l_bc) CLASS RemoteFramework
   Break( JR_AbstractMethod( "disconnect" ) )
   RETURN NIL

    
METHOD getSystemProperties_1(l_bc) CLASS RemoteFramework
   Break( JR_AbstractMethod( "getSystemProperties" ) )
   RETURN NIL



