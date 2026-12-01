// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS AbFileInterface INHERIT JObject
   METHOD jinit_AbFileInterface_0()
   METHOD canRead_0()
   METHOD canWrite_0()
   METHOD createNewFile_0()
   METHOD delete_0()
   METHOD deleteOnExit_0()
   METHOD exists_0()
   METHOD getAbsolutePath_0()
   METHOD getCanonicalPath_0()
   METHOD getParent_0()
   METHOD getPath_0()
   METHOD isAbsolute_0()
   METHOD isDirectory_0()
   METHOD isFile_0()
   METHOD isHidden_0()
   METHOD lastModified_0()
   METHOD length_0()
   METHOD list_0()
   METHOD listWithFilter_1(l_filter)
   METHOD mkdir_0()
   METHOD mkdirs_0()
   METHOD setLastModified_1(l_time)
   METHOD setReadOnly_0()
   METHOD toString_0()
   METHOD toURI_0()
ENDCLASS

CREATE CLASS AbFileInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileInterface_jstatics
   RETURN Self

METHOD jinit_AbFileInterface_0() CLASS AbFileInterface
   RETURN Self

    
METHOD canRead_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "canRead" ) )
   RETURN NIL

    
METHOD canWrite_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "canWrite" ) )
   RETURN NIL

    
METHOD createNewFile_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "createNewFile" ) )
   RETURN NIL

    
METHOD delete_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD deleteOnExit_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "deleteOnExit" ) )
   RETURN NIL

    
METHOD exists_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "exists" ) )
   RETURN NIL

    
METHOD getAbsolutePath_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "getAbsolutePath" ) )
   RETURN NIL

    
METHOD getCanonicalPath_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "getCanonicalPath" ) )
   RETURN NIL

    
METHOD getParent_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "getParent" ) )
   RETURN NIL

    
METHOD getPath_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "getPath" ) )
   RETURN NIL

    
METHOD isAbsolute_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "isAbsolute" ) )
   RETURN NIL

    
METHOD isDirectory_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "isDirectory" ) )
   RETURN NIL

    
METHOD isFile_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "isFile" ) )
   RETURN NIL

    
METHOD isHidden_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "isHidden" ) )
   RETURN NIL

    
METHOD lastModified_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "lastModified" ) )
   RETURN NIL

    
METHOD length_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "length" ) )
   RETURN NIL

    
METHOD list_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "list" ) )
   RETURN NIL

    
METHOD listWithFilter_1(l_filter) CLASS AbFileInterface
   Break( JR_AbstractMethod( "listWithFilter" ) )
   RETURN NIL

    
METHOD mkdir_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "mkdir" ) )
   RETURN NIL

    
METHOD mkdirs_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "mkdirs" ) )
   RETURN NIL

    
METHOD setLastModified_1(l_time) CLASS AbFileInterface
   Break( JR_AbstractMethod( "setLastModified" ) )
   RETURN NIL

    
METHOD setReadOnly_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "setReadOnly" ) )
   RETURN NIL

    
METHOD toString_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL

    
METHOD toURI_0() CLASS AbFileInterface
   Break( JR_AbstractMethod( "toURI" ) )
   RETURN NIL



