// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS SecuredNativeLibraryInterface INHERIT JObject
   MESSAGE jinit_SecuredNativeLibraryInterface_0 METHOD jm1()
   METHOD load_0()
   METHOD unload_0()
   METHOD unlock_1(l_key)
   METHOD getLibraryName_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS SecuredNativeLibraryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SecuredNativeLibraryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SecuredNativeLibraryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SecuredNativeLibraryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS SecuredNativeLibraryInterface
   RETURN Self

    
METHOD load_0() CLASS SecuredNativeLibraryInterface
   Break( JR_AbstractMethod( "load" ) )
   RETURN NIL

    
METHOD unload_0() CLASS SecuredNativeLibraryInterface
   Break( JR_AbstractMethod( "unload" ) )
   RETURN NIL

    
METHOD unlock_1(l_key) CLASS SecuredNativeLibraryInterface
   Break( JR_AbstractMethod( "unlock" ) )
   RETURN NIL

    
METHOD getLibraryName_0() CLASS SecuredNativeLibraryInterface
   Break( JR_AbstractMethod( "getLibraryName" ) )
   RETURN NIL

    
METHOD getName_0() CLASS SecuredNativeLibraryInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL



