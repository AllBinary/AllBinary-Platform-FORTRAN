!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.logic.io.file
module FileUtil_m
  use JR_m
  use InputStream_m
  use OutputStream_m
  use URLGLOBALS_m
  use LogUtil_m
  use PreLogUtil_m
  use LogConfigTypeFactory_m
  use AbDataOutputStream_m
  use AbFileInputStream_m
  use AbFileLocalInputStream_m
  use AbIOSystem_m
  use DataOutputStreamFactory_m
  use FileStreamFactory_m
  use StreamUtil_m
  use Directory_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use BasicArrayList_m
  use File_m
  use LogConfigTypes_m
  use AbFile_m
  use FilePathData_m
  use FileWrapperUtil_m
  use FileUtil2_m
  use String_m
  implicit none

  type, extends(JObject) :: FileUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(Directory), pointer :: f_directory => null()
    class(LogConfigTypeFactory), pointer :: f_logConfigTypeFactory => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(StreamUtil), pointer :: f_streamUtil => null()
    character(len=:), allocatable :: f_WRITE_LABEL
    character(len=:), allocatable :: f_DATA_LABEL
    character(len=:), allocatable :: f_WRITE_METHOD
  contains
    procedure :: jm_write_2 => FileUtil_jm_write_2
    procedure :: jm_write_2b => FileUtil_jm_write_2b
    procedure :: jm_write_3 => FileUtil_jm_write_3
    procedure :: jm_copy_2 => FileUtil_jm_copy_2
    procedure :: jm_fixPath_4 => FileUtil_jm_fixPath_4
    procedure :: jm_copyToCloud_4 => FileUtil_jm_copyToCloud_4
    procedure :: jm_copyToCloud_6 => FileUtil_jm_copyToCloud_6
    procedure :: jm_copyToCloud_2 => FileUtil_jm_copyToCloud_2
    procedure :: jm_copyToCloud_4b => FileUtil_jm_copyToCloud_4b
    procedure :: jm_copyPrepare_4 => FileUtil_jm_copyPrepare_4
    procedure :: jm_copyFile_2 => FileUtil_jm_copyFile_2
    procedure :: jm_copyFile_4 => FileUtil_jm_copyFile_4
    procedure :: jm_copyDirectoryPortion_6 => FileUtil_jm_copyDirectoryPortion_6
    procedure :: jm_copyDirectory_2 => FileUtil_jm_copyDirectory_2
    procedure :: jm_copy_2b => FileUtil_jm_copy_2b
    procedure :: jm_shouldSkip_2 => FileUtil_jm_shouldSkip_2
    procedure :: jm_write_2c => FileUtil_jm_write_2c
    procedure :: jm_loadFileAsList_3 => FileUtil_jm_loadFileAsList_3
  end type

  class(FileUtil), pointer, save :: FileUtil_jcell_instance => null()
  logical, save :: FileUtil_jset_instance = .false.

contains

  function FileUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileUtil)
      jresult => object
    end select
  end function

  function FileUtil_jstatic_instance() result(jresult)
    class(FileUtil), pointer :: jresult
    if (.not. FileUtil_jset_instance) then
      FileUtil_jset_instance = .true.
      FileUtil_jcell_instance => FileUtil_jnew_0()
    end if
    jresult => FileUtil_jcell_instance
  end function

  subroutine FileUtil_jsetstatic_instance(jvalue)
    class(FileUtil), target, optional :: jvalue
    FileUtil_jset_instance = .true.
    if (present(jvalue)) then
      FileUtil_jcell_instance => jvalue
    else
      FileUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function FileUtil_jnew_0() result(this)
    class(FileUtil), pointer :: this
    allocate(this)
    this%jclass = 'FileUtil'
    this%f_WRITE_LABEL = ''
    this%f_DATA_LABEL = ''
    this%f_WRITE_METHOD = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_logConfigTypeFactory => LogConfigTypeFactory_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_streamUtil => StreamUtil_jm_getInstance_0()
    this%f_WRITE_LABEL = 'Write file: '
    this%f_DATA_LABEL = ' data: '
    this%f_WRITE_METHOD = 'write'
        continue
  end function

  recursive function FileUtil_jm_getInstance_0() result(jresult)
    class(FileUtil), pointer :: jresult
        jresult => FileUtil_jstatic_instance()
        return
  end function

  recursive subroutine FileUtil_jm_write_2(this, j_inputStream, j_file)
    class(FileUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    class(AbFile), target, optional :: j_file
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(DataOutputStreamFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => DataOutputStreamFactory_jm_getInstance_0()
        j_dataOutputStream => jtemp1%jm_getInstanceForAbFile_1(j_file)
        call this%jm_write_2b(j_inputStream, j_dataOutputStream)
  end subroutine

  recursive subroutine FileUtil_jm_write_2b(this, j_inputStream, j_dataOutputStream)
    class(FileUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    class(AbDataOutputStream), target, optional :: j_dataOutputStream
    class(AbDataOutputStream), pointer :: j_dataOutputStream_jlocal
    class(StreamUtil), pointer :: jtemp2
    class(StreamUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_dataOutputStream_jlocal => null()
    if (present(j_dataOutputStream)) j_dataOutputStream_jlocal => j_dataOutputStream
        continue ! try
            jtemp3 => StreamUtil_jm_getInstance_0()
            j_dataOutputStream_jlocal => AbDataOutputStream_jcast(jtemp3%jm_get_3(j_inputStream, j_dataOutputStream_jlocal, JR_newIntArray(16384)))
            call j_dataOutputStream_jlocal%jm_flush_0()
            jtemp2 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp2%jm_close_1(j_dataOutputStream_jlocal)
  end subroutine

  recursive subroutine FileUtil_jm_write_3(this, j_inputStream, j_dataOutputStream, j_buffer)
    class(FileUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    class(AbDataOutputStream), target, optional :: j_dataOutputStream
    class(AbDataOutputStream), pointer :: j_dataOutputStream_jlocal
    integer(4) :: j_buffer(:)
    class(StreamUtil), pointer :: jtemp4
    class(StreamUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_dataOutputStream_jlocal => null()
    if (present(j_dataOutputStream)) j_dataOutputStream_jlocal => j_dataOutputStream
        continue ! try
            jtemp5 => StreamUtil_jm_getInstance_0()
            j_dataOutputStream_jlocal => AbDataOutputStream_jcast(jtemp5%jm_get_3(j_inputStream, j_dataOutputStream_jlocal, j_buffer))
            call j_dataOutputStream_jlocal%jm_flush_0()
            jtemp4 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp4%jm_close_1(j_dataOutputStream_jlocal)
  end subroutine

  recursive subroutine FileUtil_jm_copy_2(this, j_dataInputStream, j_dataOutputStream)
    class(FileUtil), target :: this
    class(AbFileInputStream), target, optional :: j_dataInputStream
    class(AbDataOutputStream), target, optional :: j_dataOutputStream
    class(AbDataOutputStream), pointer :: j_dataOutputStream_jlocal
    class(StreamUtil), pointer :: jtemp6
    class(StreamUtil), pointer :: jtemp7
    class(StreamUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_dataOutputStream_jlocal => null()
    if (present(j_dataOutputStream)) j_dataOutputStream_jlocal => j_dataOutputStream
        continue ! try
            jtemp8 => StreamUtil_jm_getInstance_0()
            j_dataOutputStream_jlocal => AbDataOutputStream_jcast(jtemp8%jm_get_3(j_dataInputStream, j_dataOutputStream_jlocal, JR_newIntArray(16384)))
            call j_dataOutputStream_jlocal%jm_flush_0()
            jtemp6 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp6%jm_close_1(j_dataOutputStream_jlocal)
            jtemp7 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp7%jm_close_1(j_dataInputStream)
  end subroutine

  recursive function FileUtil_jm_fixPath_4(this, j_file, j_path, j_realPath, j_cloud) result(jresult)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(AbPath), target, optional :: j_path
    class(AbPath), target, optional :: j_realPath
    character(len=*), intent(in) :: j_cloud
    class(AbPath), pointer :: jresult
    integer(4) :: j_beginIndex
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_fixedPathString
    class(AbPath), pointer :: j_fixedPath
    character(len=:), allocatable :: j_string
    class(AbPath), pointer :: j_outPath
    character(len=:), allocatable :: jtemp9
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    class(StringUtil), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 = j_file%jm_getPath_0()
        j_beginIndex = (JR_indexOf(jtemp9, j_cloud) + len(j_cloud))
        jtemp10 = j_file%jm_getPath_0()
        j_endIndex = JR_indexOf(jtemp10, j_file%jm_getName_0())
        jtemp11 = j_file%jm_getPath_0()
        j_fixedPathString = (j_realPath%jm_toFileSystemString_0() // JR_substring(jtemp11, j_beginIndex, j_endIndex))
        jtemp12 => StringUtil_jm_getInstance_0()
        j_fixedPath => AbPath_jnew_2(j_fixedPathString, jtemp12%f_EMPTY_STRING)
        jdiscardBoolean = this%f_directory%jm_create_1(j_fixedPath)
        j_string = j_fixedPath%jm_toFileSystemString_0()
        associate (jstatic_N74490 => LogConfigTypes_jstatic_LOGGING())
        if (jstatic_N74490%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
            call this%f_logUtil%jm_putF_3(j_string, this, 'fixPath')
        end if
        end associate
        j_outPath => AbPath_jnew_2(j_string, j_file%jm_getName_0())
        jresult => j_outPath
        return
  end function

  recursive subroutine FileUtil_jm_copyToCloud_4(this, j_file, j_path, j_realPath, j_cloud)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(AbPath), target, optional :: j_path
    class(AbPath), target, optional :: j_realPath
    character(len=*), intent(in) :: j_cloud
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_copyToCloud_6(j_file, j_path, j_realPath, j_cloud, .false., .false.)
  end subroutine

  recursive subroutine FileUtil_jm_copyToCloud_6(this, j_file, j_path, j_realPath, j_cloud, j_overwriteNewer, j_overwriteAll)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(AbPath), target, optional :: j_path
    class(AbPath), target, optional :: j_realPath
    character(len=*), intent(in) :: j_cloud
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    class(AbPath), pointer :: j_outPath
    class(AbFile), pointer :: j_outFile
    class(StringMaker), pointer :: j_stringBuffer
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(AbFileInputStream), pointer :: j_fileInputStream
    class(DataOutputStreamFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_outPath => this%jm_fixPath_4(j_file, j_path, j_realPath, j_cloud)
            j_outFile => AbFile_jm_createAbFileFromAbPath_1(j_outPath)
            if ((.not. this%jm_copyPrepare_4(j_file, j_outFile, j_overwriteNewer, j_overwriteAll))) then
                return
            else
                associate (jstatic_N75141 => LogConfigTypes_jstatic_LOGGING())
                if (jstatic_N75141%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Out File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_outFile%jm_getPath_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' In File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' to cloud.')
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyToCloud')
                end if
                end associate
            end if
            jtemp13 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp13%jm_getInstanceForAbFile_1(j_outFile)
            j_fileInputStream => AbFileLocalInputStream_jnew_1(j_file)
            call this%jm_copy_2(j_fileInputStream, j_dataOutputStream)
  end subroutine

  recursive subroutine FileUtil_jm_copyToCloud_2(this, j_file, j_outFile)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(AbFile), target, optional :: j_outFile
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_copyToCloud_4b(j_file, j_outFile, .false., .false.)
  end subroutine

  recursive subroutine FileUtil_jm_copyToCloud_4b(this, j_file, j_outFile, j_overwriteNewer, j_overwriteAll)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(AbFile), target, optional :: j_outFile
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    class(StringMaker), pointer :: j_stringBuffer
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(AbFileInputStream), pointer :: j_fileInputStream
    class(DataOutputStreamFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            if ((.not. this%jm_copyPrepare_4(j_file, j_outFile, j_overwriteNewer, j_overwriteAll))) then
                return
            else
                associate (jstatic_N76268 => LogConfigTypes_jstatic_LOGGING())
                if (jstatic_N76268%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('Out File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_outFile%jm_getPath_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' In File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' to cloud.')
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyToCloud')
                end if
                end associate
            end if
            jtemp14 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp14%jm_getInstanceForAbFile_1(j_outFile)
            j_fileInputStream => AbFileLocalInputStream_jnew_1(j_file)
            call this%jm_copy_2(j_fileInputStream, j_dataOutputStream)
  end subroutine

  recursive function FileUtil_jm_copyPrepare_4(this, j_fromFile, j_toFile, j_overwriteNewer, j_overwriteAll) result(jresult)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_fromFile
    class(AbFile), target, optional :: j_toFile
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonLabels), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_toFile%jm_exists_0()) then
            j_stringBuffer => StringMaker_jnew_0()
            if (j_overwriteAll) then
                associate (jstatic_N78055 => LogConfigTypes_jstatic_LOGGING())
                if (jstatic_N78055%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('Overwriting File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_toFile%jm_getPath_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyFile')
                end if
                end associate
                jdiscardBoolean = j_toFile%jm_delete_0()
                jdiscardBoolean = j_toFile%jm_createNewFile_0()
            else if (((j_toFile%jm_lastModified_0() < j_fromFile%jm_lastModified_0()) .and. j_overwriteNewer)) then
                associate (jstatic_N77669 => LogConfigTypes_jstatic_LOGGING())
                if (jstatic_N77669%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('Newer by: ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1((j_fromFile%jm_lastModified_0() - j_toFile%jm_lastModified_0()))
                    jdiscardRef => j_stringBuffer%jm_append_1('ms ')
                    jdiscardRef => j_stringBuffer%jm_append_1('Copying File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_toFile%jm_getPath_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyFile')
                end if
                end associate
                jdiscardBoolean = j_toFile%jm_delete_0()
                jdiscardBoolean = j_toFile%jm_createNewFile_0()
            else
                associate (jstatic_N77307 => LogConfigTypes_jstatic_LOGGING())
                if (jstatic_N77307%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('File Already Exists')
                    if (j_overwriteNewer) then
                        jdiscardRef => j_stringBuffer%jm_append_1(' And Is Not Older')
                    else
                        jdiscardRef => j_stringBuffer%jm_append_1(' And Not A In Overwrite Mode')
                    end if
                    jtemp15 => CommonLabels_jm_getInstance_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp15%f_COLON_SEP)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_toFile%jm_getPath_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyFile')
                end if
                end associate
                jresult = .false.
                return
            end if
        else
            jdiscardBoolean = j_toFile%jm_createNewFile_0()
        end if
        jresult = .true.
        return
  end function

  recursive subroutine FileUtil_jm_copyFile_2(this, j_fromFile, j_toFile)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_fromFile
    class(AbFile), target, optional :: j_toFile
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_copyFile_4(j_fromFile, j_toFile, .false., .false.)
  end subroutine

  recursive subroutine FileUtil_jm_copyFile_4(this, j_fromFile, j_toFile, j_overwriteNewer, j_overwriteAll)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_fromFile
    class(AbFile), target, optional :: j_toFile
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    class(StringMaker), pointer :: j_stringBuffer
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(AbFileInputStream), pointer :: j_fileInputStream
    class(DataOutputStreamFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N78556 => LogConfigTypes_jstatic_LOGGING())
            if (jstatic_N78556%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Copying ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(int(j_fromFile%jm_length_0(), 8))
                jdiscardRef => j_stringBuffer%jm_append_1(' bytes from File: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fromFile%jm_getPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_toFile%jm_getPath_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyFile')
            end if
            end associate
            if ((.not. this%jm_copyPrepare_4(j_fromFile, j_toFile, j_overwriteNewer, j_overwriteAll))) then
                return
            end if
            jtemp16 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp16%jm_getInstanceForAbFile_1(j_toFile)
            j_fileInputStream => AbFileInputStream_jm_createFromAbFile_1(j_fromFile)
            call this%jm_copy_2(j_fileInputStream, j_dataOutputStream)
  end subroutine

  recursive function FileUtil_jm_getNewDirectory_1(j_fromFile) result(jresult)
    class(AbFile), target, optional :: j_fromFile
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_newDirectory
    character(len=:), allocatable :: j_separatorChar
    integer(4) :: j_lastIndex
    class(FilePathData), pointer :: jtemp17
    class(AbIOSystem), pointer :: jtemp18
    class(AbPathData), pointer :: jtemp19
        j_newDirectory = j_fromFile%jm_getPath_0()
        jtemp17 => FilePathData_jm_getInstance_0()
        j_separatorChar = jtemp17%f_PATH_START
        jtemp18 => AbIOSystem_jm_getInstance_0()
        if (jtemp18%jm_isType_1('com.vobject.appengine.java.io')) then
            jtemp19 => AbPathData_jm_getInstance_0()
            j_separatorChar = jtemp19%f_SEPARATOR
        end if
        j_lastIndex = JR_lastIndexOf(j_newDirectory, j_separatorChar)
        if ((j_lastIndex >= len(j_newDirectory))) then
            j_newDirectory = JR_substring(j_newDirectory, 0, (len(j_newDirectory) - 1))
            j_lastIndex = JR_lastIndexOf(j_newDirectory, j_separatorChar)
        end if
        jresult = JR_substring(j_newDirectory, j_lastIndex, len(j_newDirectory))
        return
  end function

  recursive subroutine FileUtil_jm_copyDirectoryPortion_6(this, j_fromDirectoryAbPath, j_toDirectoryAbPath, j_overwriteNewer, j_overwriteAll, j_current, j_total)
    class(FileUtil), target :: this
    class(AbPath), target, optional :: j_fromDirectoryAbPath
    class(AbPath), target, optional :: j_toDirectoryAbPath
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    integer(4), value :: j_current
    integer(4), value :: j_total
    class(AbFile), pointer :: j_file
    class(BasicArrayList), pointer :: j_fileList
    integer(4) :: j_size
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_portion
    integer(4) :: j_start
    integer(4) :: j_end
    class(AbFile), pointer :: j_nextFile
    character(len=:), allocatable :: j_path
    integer(4) :: j_beginIndex
    character(len=:), allocatable :: j_newPath
    class(AbFile), pointer :: j_toFile
    integer(4) :: j_index
    class(AbPath), pointer :: jtemp20
    class(StringUtil), pointer :: jtemp21
    character(len=:), allocatable :: jtemp22
    character(len=:), allocatable :: jtemp23
    class(AbPath), pointer :: jtemp24
    class(StringUtil), pointer :: jtemp25
    class(StringUtil), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_file => AbFile_jm_createAbFileFromAbPath_1(j_fromDirectoryAbPath)
        if ((.not. j_file%jm_isDirectory_0())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_fileList => this%f_directory%jm_search_2(j_file, .true.)
        j_size = j_fileList%jm_size_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Searched: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Total: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_size)
        j_portion = ((j_size / j_total) + 1)
        j_start = (j_portion * j_current)
        j_end = (j_start + j_portion)
        if ((j_end > j_size)) then
            j_end = j_size
        end if
        jdiscardRef => j_stringBuffer%jm_append_1(' Section: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_start)
        jdiscardRef => j_stringBuffer%jm_append_1(' - ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_end)
        associate (jstatic_N80795 => LogConfigTypes_jstatic_LOGGING())
        if (jstatic_N80795%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copySomeFilesToDirectory()')
        end if
        end associate
        continue
        j_index = j_start
        do while ((j_index < j_end))
            j_nextFile => AbFile_jcast(j_fileList%jm_get_1(j_index))
            if (j_nextFile%jm_isDirectory_0()) then
                continue
            else
                jtemp21 => StringUtil_jm_getInstance_0()
                jtemp20 => AbPath_jnew_2(j_nextFile%jm_getPath_0(), jtemp21%f_EMPTY_STRING)
                j_path = jtemp20%jm_getPath_0()
                jtemp22 = j_fromDirectoryAbPath%jm_getPath_0()
                j_beginIndex = len(jtemp22)
                if ((JR_indexOf(j_path, URLGLOBALS_jm_getWebappPath_0()) < 0)) then
                    jtemp25 => StringUtil_jm_getInstance_0()
                    jtemp24 => AbPath_jnew_2(URLGLOBALS_jm_getWebappPath_0(), jtemp25%f_EMPTY_STRING)
                    jtemp23 = jtemp24%jm_getPath_0()
                    j_beginIndex = (j_beginIndex - len(jtemp23))
                end if
                j_newPath = (j_toDirectoryAbPath%jm_toFileSystemString_0() // JR_substring(j_path, j_beginIndex))
                jtemp26 => StringUtil_jm_getInstance_0()
                j_toFile => AbFile_jm_createAbFileFromAbPath_1(AbPath_jnew_2(j_newPath, jtemp26%f_EMPTY_STRING))
                call this%jm_copyFile_4(j_nextFile, j_toFile, j_overwriteNewer, j_overwriteAll)
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine FileUtil_jm_copyDirectory_2(this, j_fromFile, j_to)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_fromFile
    class(AbFile), target, optional :: j_to
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_newDirectory
    class(AbPath), pointer :: j_newDirectoryAbPath
    type(JRef), allocatable :: j_fileArray(:)
    integer(4) :: j_size
    class(AbFile), pointer :: j_file
    integer(4) :: j_index
    class(AbPathData), pointer :: jtemp27
    class(StringUtil), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N81790 => LogConfigTypes_jstatic_LOGGING())
            if (jstatic_N81790%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Copying Directory from: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fromFile%jm_getPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_to%jm_getPath_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyDirectory')
            end if
            end associate
            j_newDirectory = FileUtil_jm_getNewDirectory_1(j_fromFile)
            jtemp27 => AbPathData_jm_getInstance_0()
            jtemp28 => StringUtil_jm_getInstance_0()
            j_newDirectoryAbPath => AbPath_jnew_2(((j_to%jm_getPath_0() // jtemp27%f_SEPARATOR) // j_newDirectory), jtemp28%f_EMPTY_STRING)
            if ((.not. this%f_directory%jm_create_1(j_newDirectoryAbPath))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_fileArray = FileWrapperUtil_jm_wrapFiles_1(j_fromFile%jm_listFiles_0())
            j_size = size(j_fileArray, 1)
            associate (jstatic_N82481 => LogConfigTypes_jstatic_LOGGING())
            if (jstatic_N82481%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Copying ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_size)
                jdiscardRef => j_stringBuffer%jm_append_1(' files from: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fromFile%jm_getPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_to%jm_getPath_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), 'copyDirectory')
            end if
            end associate
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_file => AbFile_jcast(j_fileArray((j_index) + 1)%v)
                if (j_file%jm_isFile_0()) then
                    call this%jm_copyFile_2(j_file, AbFile_jm_createAbFilePathAndName_2(j_newDirectoryAbPath%jm_toString_0(), j_file%jm_getName_0()))
                else if (j_file%jm_isDirectory_0()) then
                    call this%jm_copyDirectory_2(j_file, AbFile_jm_createAbFileFromAbPath_1(j_newDirectoryAbPath))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                j_index = j_index + 1
            end do
  end subroutine

  recursive function FileUtil_jm_copy_2b(this, j_fromAbPath, j_to) result(jresult)
    class(FileUtil), target :: this
    class(AbPath), target, optional :: j_fromAbPath
    class(AbPath), target, optional :: j_to
    logical :: jresult
    character(len=:), allocatable :: j_COPY
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: j_fromLocationFile
    class(AbFile), pointer :: j_toLocationFile
    type(JRef), allocatable :: j_fileArray(:)
    class(AbFile), pointer :: j_file
    class(AbFile), pointer :: j_aFile
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp29
    character(len=:), allocatable :: jtemp30
    logical :: jsc_N84187
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_COPY = 'copy'
        continue ! try
            associate (jstatic_N83660 => LogConfigTypes_jstatic_LOGGING())
            if (jstatic_N83660%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Copying AbPaths from: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_fromAbPath%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_to%jm_toString_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), j_COPY)
            end if
            end associate
            if ((.not. present(j_fromAbPath))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            if ((.not. present(j_to))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_fromLocationFile => AbFile_jm_createAbFileFromAbPath_1(j_fromAbPath)
            j_toLocationFile => AbFile_jm_createAbFileFromAbPath_1(j_to)
            if (j_fromLocationFile%jm_isFile_0()) then
                if (j_toLocationFile%jm_isDirectory_0()) then
                    j_file => AbFile_jm_createAbFileWithChild_2(j_toLocationFile, j_fromLocationFile%jm_getName_0())
                    call this%jm_copyFile_2(j_fromLocationFile, j_file)
                    associate (jstatic_N85708 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N85708%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Copied file=')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_fromLocationFile%jm_getName_0())
                        jdiscardRef => j_stringBuffer%jm_append_1(' from: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_fromLocationFile%jm_getPath_0())
                        jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_toLocationFile%jm_getPath_0())
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                else
                    call this%jm_copyFile_2(j_fromLocationFile, j_toLocationFile)
                    associate (jstatic_N85280 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N85280%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Copied file with new name ')
                        jdiscardRef => j_stringBuffer%jm_append_1(' from: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_fromLocationFile%jm_getPath_0())
                        jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_toLocationFile%jm_getPath_0())
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                end if
            else
                jsc_N84187 = j_fromLocationFile%jm_isDirectory_0()
            if (jsc_N84187) then
                jsc_N84187 = j_toLocationFile%jm_isDirectory_0()
            end if
            if (jsc_N84187) then
                jtemp30 = j_fromAbPath%jm_toFileSystemString_0()
                jtemp29 = j_fromAbPath%jm_toFileSystemString_0()
                if ((JR_charAt(jtemp29, (len(jtemp30) - 1)) == File_jstatic_separatorChar())) then
                    associate (jstatic_N84575 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N84575%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        call this%f_logUtil%jm_putF_3('Copying subdirectories', FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                    j_fileArray = FileWrapperUtil_jm_wrapFiles_1(j_fromLocationFile%jm_listFiles_0())
                    j_index = 0
                    do while ((j_index < size(j_fileArray, 1)))
                        j_file => AbFile_jcast(j_fileArray((j_index) + 1)%v)
                        if (j_file%jm_isFile_0()) then
                            j_aFile => AbFile_jm_createAbFileWithChild_2(j_toLocationFile, j_file%jm_getName_0())
                            call this%jm_copyFile_2(j_file, j_aFile)
                        else if (j_file%jm_isDirectory_0()) then
                            call this%jm_copyDirectory_2(j_file, j_toLocationFile)
                        else
                            error stop JR_toString(JR_newJObject('Exception'))
                        end if
                        j_index = j_index + 1
                    end do
                    associate (jstatic_N85096 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N85096%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        call this%f_logUtil%jm_putF_3('Copied subdirectories', FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                else
                    associate (jstatic_N84328 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N84328%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        call this%f_logUtil%jm_putF_3('Copyinhg directory', FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                    call this%jm_copyDirectory_2(j_fromLocationFile, j_toLocationFile)
                    associate (jstatic_N84465 => LogConfigTypes_jstatic_LOGGING())
                    if (jstatic_N84465%jm_contains_1(this%f_logConfigTypeFactory%f_FILE)) then
                        call this%f_logUtil%jm_putF_3('Copied directory', FileUtil_jm_getInstance_0(), j_COPY)
                    end if
                    end associate
                end if
            end if
            end if
            jresult = .true.
            return
  end function

  recursive function FileUtil_jm_shouldSkip_2(this, j_file, j_skipFiles) result(jresult)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    type(JString) :: j_skipFiles(:)
    logical :: jresult
    integer(4) :: j_size
    character(len=:), allocatable :: j_skipFile
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp31
        j_size = size(j_skipFiles, 1)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_skipFile = j_skipFiles((j_index) + 1)%v
            jtemp31 = j_file%jm_getPath_0()
            if ((JR_compareTo(jtemp31, j_skipFile) == 0)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive subroutine FileUtil_jm_write_2c(this, j_filePath, j_string)
    class(FileUtil), target :: this
    character(len=*), intent(in) :: j_filePath
    character(len=*), intent(in) :: j_string
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(FileStreamFactory), pointer :: j_fileInputStreamFactory
    class(OutputStream), pointer :: j_fileOutputStream
    class(StreamUtil), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringUtil), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_dataOutputStream => null()
        continue ! try
            jtemp37 => StringMaker_jnew_0()
            jtemp36 => jtemp37%jm_append_1(this%f_WRITE_LABEL)
            jtemp35 => jtemp36%jm_append_1(j_filePath)
            jtemp34 => jtemp35%jm_append_1(this%f_DATA_LABEL)
            jtemp33 => jtemp34%jm_append_1(j_string)
            call PreLogUtil_jm_put_3(jtemp33%jm_toString_0(), this, this%f_WRITE_METHOD)
            j_fileInputStreamFactory => FileStreamFactory_jm_getInstance_0()
            jtemp38 => StringUtil_jm_getInstance_0()
            j_fileOutputStream => j_fileInputStreamFactory%jm_getFileOutputStreamInstance_2(jtemp38%f_EMPTY_STRING, j_filePath)
            j_dataOutputStream => AbDataOutputStream_jnew_1(j_fileOutputStream)
            call j_dataOutputStream%jm_write_3(JR_getBytes(j_string), 0, len(j_string))
            call j_dataOutputStream%jm_flush_0()
            jtemp32 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp32%jm_close_1(j_dataOutputStream)
  end subroutine

  recursive function FileUtil_jm_loadFileAsList_3(this, j_file, j_max, j_byteArray1) result(jresult)
    class(FileUtil), target :: this
    class(AbFile), target, optional :: j_file
    integer(4), value :: j_max
    integer(4) :: j_byteArray1(:)
    class(BasicArrayList), pointer :: jresult
    class(FileUtil2), pointer :: jtemp39
        jtemp39 => FileUtil2_jm_getInstance_0()
        jresult => jtemp39%jm_loadFileAsList_3(j_file, j_max, j_byteArray1)
        return
  end function
end module FileUtil_m

