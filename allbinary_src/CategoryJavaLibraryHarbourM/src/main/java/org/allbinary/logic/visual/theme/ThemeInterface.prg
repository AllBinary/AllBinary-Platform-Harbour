// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemeInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_ThemeInterface_0()
   METHOD getName_0()
   METHOD getPath_0()
   METHOD getPreviewImageName_0()
   METHOD getPreviewImagePath_0()
ENDCLASS

CREATE CLASS ThemeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ThemeInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jinit_ThemeInterface_0() CLASS ThemeInterface
   RETURN Self

    
METHOD getName_0() CLASS ThemeInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getPath_0() CLASS ThemeInterface
   Break( JR_AbstractMethod( "getPath" ) )
   RETURN NIL

    
METHOD getPreviewImageName_0() CLASS ThemeInterface
   Break( JR_AbstractMethod( "getPreviewImageName" ) )
   RETURN NIL

    
METHOD getPreviewImagePath_0() CLASS ThemeInterface
   Break( JR_AbstractMethod( "getPreviewImagePath" ) )
   RETURN NIL



