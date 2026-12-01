// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS FileStreamFactory INHERIT JObject
   METHOD initFields_FileStreamFactory()
   METHOD jinit_FileStreamFactory_0()
   METHOD getFileInputStreamInstance_2(l_path, l_fileName)
   METHOD getFileOutputStreamInstance_2(l_path, l_fileName)
   METHOD delete_2(l_path, l_fileName)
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
            FileStreamFactory_jcls():f_SINGLETON := FileStreamFactory():jinit_FileStreamFactory_0()
        ENDIF
        RETURN FileStreamFactory_jcls():f_SINGLETON

    
METHOD jinit_FileStreamFactory_0() CLASS FileStreamFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FileStreamFactory()
   RETURN Self

    
METHOD getFileInputStreamInstance_2(l_path, l_fileName) CLASS FileStreamFactory
   LOCAL l_FILEABPATH, l_file
        l_FILEABPATH := AbPath():jinit_AbPath_2( l_path, l_fileName )
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
        RETURN AbFileInputStream_jcls():createFromAbFile_1( l_file )

    
METHOD getFileOutputStreamInstance_2(l_path, l_fileName) CLASS FileStreamFactory
   LOCAL l_FILEABPATH, l_file
        l_FILEABPATH := AbPath():jinit_AbPath_2( l_path, l_fileName )
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
        IF l_file:exists_0()
            l_file:delete_0()
            l_file:createNewFile_0()
        ENDIF
        RETURN AbFileOutputStream_jcls():createFromAbFile_1( l_file )

    
METHOD delete_2(l_path, l_fileName) CLASS FileStreamFactory
   LOCAL l_FILEABPATH, l_file
        l_FILEABPATH := AbPath():jinit_AbPath_2( l_path, l_fileName )
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
        l_file:delete_0()
    RETURN NIL



