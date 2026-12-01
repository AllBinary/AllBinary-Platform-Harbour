// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS AbFile INHERIT JObject
   VAR f_file
   METHOD initFields_AbFile()
   METHOD jifaces()
   METHOD jinit_AbFile_1(l_file)
   METHOD getFile_0()
   METHOD getName_0()
   METHOD getParent_0()
   METHOD getParentFile_0()
   METHOD getPath_0()
   METHOD isAbsolute_0()
   METHOD getAbsolutePath_0()
   METHOD getAbsoluteFile_0()
   METHOD getCanonicalPath_0()
   METHOD getCanonicalFile_0()
   METHOD toURI_0()
   METHOD canRead_0()
   METHOD canWrite_0()
   METHOD exists_0()
   METHOD isDirectory_0()
   METHOD isFile_0()
   METHOD isHidden_0()
   METHOD lastModified_0()
   METHOD length_0()
   METHOD createNewFile_0()
   METHOD delete_0()
   METHOD deleteOnExit_0()
   METHOD list_0()
   METHOD listWithFilter_1(l_filter)
   METHOD listFiles_0()
   METHOD listFilesFileNameFilter_1(l_filter)
   METHOD listFilesFileFilter_1(l_filter)
   METHOD mkdir_0()
   METHOD mkdirs_0()
   METHOD renameTo_1(l_dest)
   METHOD setLastModified_1(l_time)
   METHOD setReadOnly_0()
   METHOD setWritable_2(l_writable, l_ownerOnly)
   METHOD setWritable_1(l_writable)
   METHOD setReadable_2(l_readable, l_ownerOnly)
   METHOD setReadable_1(l_readable)
   METHOD setExecutable_2(l_executable, l_ownerOnly)
   METHOD setExecutable_1(l_executable)
   METHOD canExecute_0()
   METHOD getTotalSpace_0()
   METHOD getFreeSpace_0()
   METHOD getUsableSpace_0()
   METHOD compareTo_1(l_pathname)
   METHOD equals_1(l_obj)
   METHOD hashCode_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AbFile_jstatics
   VAR f_NULL_FILE
   METHOD jclinit()
   METHOD createAbFileWithChild_2(l_file, l_childPathName)
   METHOD createAbFile_1(l_filePath)
   METHOD createAbFilePathAndName_2(l_filePath, l_fileName)
   METHOD createAbFileFromAbPath_1(l_abPath)
   METHOD createAbFileFromRawPath_1(l_filePath)
ENDCLASS

FUNCTION AbFile_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFile_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFile_jstatics
    ::f_NULL_FILE := AbFile_jcls():createAbFileFromRawPath_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

METHOD initFields_AbFile() CLASS AbFile
   AbFile_jcls()
   RETURN Self

METHOD jifaces() CLASS AbFile
   RETURN " AbFileInterface " + ::JObject:jifaces()

    
METHOD createAbFileWithChild_2(l_file, l_childPathName) CLASS AbFile_jstatics
        RETURN AbFile():jinit_AbFile_1( JFile():jinit_JFile_2( l_file:getFile_0(), l_childPathName ) )

    
METHOD createAbFile_1(l_filePath) CLASS AbFile_jstatics
        RETURN AbFile():jinit_AbFile_1( JFile():jinit_JFile_1( AbPath():jinit_AbPath_2( l_filePath, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ):toFileSystemString_0() ) )

    
METHOD createAbFilePathAndName_2(l_filePath, l_fileName) CLASS AbFile_jstatics
        RETURN AbFile():jinit_AbFile_1( JFile():jinit_JFile_2( AbPath():jinit_AbPath_2( l_filePath, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ):toFileSystemString_0(), l_fileName ) )

    
METHOD createAbFileFromAbPath_1(l_abPath) CLASS AbFile_jstatics
        RETURN AbFile():jinit_AbFile_1( JFile():jinit_JFile_1( l_abPath:toFileSystemString_0() ) )

    
METHOD createAbFileFromRawPath_1(l_filePath) CLASS AbFile_jstatics
        RETURN AbFile():jinit_AbFile_1( JFile():jinit_JFile_1( l_filePath ) )

    
METHOD jinit_AbFile_1(l_file) CLASS AbFile
   ::JObject:jinit_JObject_0()
   ::initFields_AbFile()
        Self:f_file := l_file
   RETURN Self

    
METHOD getFile_0() CLASS AbFile
        RETURN Self:f_file

    
METHOD getName_0() CLASS AbFile
        RETURN Self:f_file:getName_0()

    
METHOD getParent_0() CLASS AbFile
        RETURN Self:f_file:getParent_0()

    
METHOD getParentFile_0() CLASS AbFile
        RETURN Self:f_file:getParentFile_0()

    
METHOD getPath_0() CLASS AbFile
        RETURN Self:f_file:getPath_0()

    
METHOD isAbsolute_0() CLASS AbFile
        RETURN Self:f_file:isAbsolute_0()

    
METHOD getAbsolutePath_0() CLASS AbFile
        RETURN Self:f_file:getAbsolutePath_0()

    
METHOD getAbsoluteFile_0() CLASS AbFile
        RETURN Self:f_file:getAbsoluteFile_0()

    
METHOD getCanonicalPath_0() CLASS AbFile
        RETURN Self:f_file:getCanonicalPath_0()

    
METHOD getCanonicalFile_0() CLASS AbFile
        RETURN Self:f_file:getCanonicalFile_0()

    
METHOD toURI_0() CLASS AbFile
        RETURN Self:f_file:toURI_0()

    
METHOD canRead_0() CLASS AbFile
        RETURN Self:f_file:canRead_0()

    
METHOD canWrite_0() CLASS AbFile
        RETURN Self:f_file:canWrite_0()

    
METHOD exists_0() CLASS AbFile
        RETURN Self:f_file:exists_0()

    
METHOD isDirectory_0() CLASS AbFile
        RETURN Self:f_file:isDirectory_0()

    
METHOD isFile_0() CLASS AbFile
        RETURN Self:f_file:isFile_0()

    
METHOD isHidden_0() CLASS AbFile
        RETURN Self:f_file:isHidden_0()

    
METHOD lastModified_0() CLASS AbFile
        RETURN Self:f_file:lastModified_0()

    
METHOD length_0() CLASS AbFile
        RETURN Self:f_file:length_0()

    
METHOD createNewFile_0() CLASS AbFile
        RETURN Self:f_file:createNewFile_0()

    
METHOD delete_0() CLASS AbFile
        RETURN Self:f_file:delete_0()

    
METHOD deleteOnExit_0() CLASS AbFile
        Self:f_file:deleteOnExit_0()
    RETURN NIL

    
METHOD list_0() CLASS AbFile
        RETURN Self:f_file:list_0()

    
METHOD listWithFilter_1(l_filter) CLASS AbFile
        RETURN Self:f_file:list_1( l_filter )

    
METHOD listFiles_0() CLASS AbFile
        RETURN Self:f_file:listFiles_0()

    
METHOD listFilesFileNameFilter_1(l_filter) CLASS AbFile
        RETURN Self:f_file:listFiles_1( l_filter )

    
METHOD listFilesFileFilter_1(l_filter) CLASS AbFile
        RETURN Self:f_file:listFiles_1( l_filter )

    
METHOD mkdir_0() CLASS AbFile
        RETURN Self:f_file:mkdir_0()

    
METHOD mkdirs_0() CLASS AbFile
        RETURN Self:f_file:mkdirs_0()

    
METHOD renameTo_1(l_dest) CLASS AbFile
        RETURN Self:f_file:renameTo_1( l_dest:getFile_0() )

    
METHOD setLastModified_1(l_time) CLASS AbFile
        RETURN Self:f_file:setLastModified_1( l_time )

    
METHOD setReadOnly_0() CLASS AbFile
        RETURN Self:f_file:setReadOnly_0()

    
METHOD setWritable_2(l_writable, l_ownerOnly) CLASS AbFile
        RETURN Self:f_file:setExecutable_2( l_writable, l_ownerOnly )

    
METHOD setWritable_1(l_writable) CLASS AbFile
        RETURN Self:f_file:setWritable_1( l_writable )

    
METHOD setReadable_2(l_readable, l_ownerOnly) CLASS AbFile
        RETURN Self:f_file:setReadable_2( l_readable, l_ownerOnly )

    
METHOD setReadable_1(l_readable) CLASS AbFile
        RETURN Self:f_file:setReadable_1( l_readable )

    
METHOD setExecutable_2(l_executable, l_ownerOnly) CLASS AbFile
        RETURN Self:f_file:setExecutable_2( l_executable, l_ownerOnly )

    
METHOD setExecutable_1(l_executable) CLASS AbFile
        RETURN Self:f_file:setExecutable_1( l_executable )

    
METHOD canExecute_0() CLASS AbFile
        RETURN Self:f_file:canExecute_0()

    
METHOD getTotalSpace_0() CLASS AbFile
        RETURN Self:f_file:getTotalSpace_0()

    
METHOD getFreeSpace_0() CLASS AbFile
        RETURN Self:f_file:getFreeSpace_0()

    
METHOD getUsableSpace_0() CLASS AbFile
        RETURN Self:f_file:getUsableSpace_0()

    
METHOD compareTo_1(l_pathname) CLASS AbFile
        RETURN Self:f_file:compareTo_1( l_pathname )

    
METHOD equals_1(l_obj) CLASS AbFile
        RETURN TsUtil_jcls():getInstance_0():equalsNotstring_2( Self:f_file, l_obj )

    
METHOD hashCode_0() CLASS AbFile
        RETURN Self:f_file:hashCode_0()

    
METHOD toString_0() CLASS AbFile
        RETURN Self:f_file:toString_0()



