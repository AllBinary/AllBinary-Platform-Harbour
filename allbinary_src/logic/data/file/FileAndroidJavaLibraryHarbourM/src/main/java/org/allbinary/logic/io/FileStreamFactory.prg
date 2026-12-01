// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS FileStreamFactory INHERIT JObject
   VAR f_context
   METHOD initFields_FileStreamFactory()
   METHOD jinit_FileStreamFactory_1(l_context)
   METHOD getFileInputStreamInstance_2(l_path, l_fileName)
   METHOD getFileOutputStreamInstance_2(l_path, l_fileName)
   METHOD delete_2(l_path, l_fileName)
   METHOD getContext_0()
ENDCLASS

CREATE CLASS FileStreamFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileStreamFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileStreamFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileStreamFactory_jstatics
    ::f_SINGLETON := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_FileStreamFactory() CLASS FileStreamFactory
   FileStreamFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS FileStreamFactory_jstatics
        IF ( JR_Eq( FileStreamFactory_jcls():f_SINGLETON, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            FileStreamFactory_jcls():f_SINGLETON := FileStreamFactory():jinit_FileStreamFactory_1( ResourceUtil_jcls():getInstance_0():getContext_0() )
        ENDIF
        RETURN FileStreamFactory_jcls():f_SINGLETON

    
METHOD jinit_FileStreamFactory_1(l_context) CLASS FileStreamFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FileStreamFactory()
        Self:f_context := l_context
   RETURN Self

    
METHOD getFileInputStreamInstance_2(l_path, l_fileName) CLASS FileStreamFactory
        RETURN AbFileInputStream():jinit_AbFileInputStream_1( ::getContext_0():openFileInput_1( l_fileName ) )

    
METHOD getFileOutputStreamInstance_2(l_path, l_fileName) CLASS FileStreamFactory
   LOCAL l_context
        l_context := ::getContext_0()
        l_context:deleteFile_1( l_fileName )
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_1( l_context:openFileOutput_2( l_fileName, 0 ) )

    
METHOD delete_2(l_path, l_fileName) CLASS FileStreamFactory
        ::getContext_0():deleteFile_1( l_fileName )
    RETURN NIL

    
METHOD getContext_0() CLASS FileStreamFactory
        RETURN Self:f_context



