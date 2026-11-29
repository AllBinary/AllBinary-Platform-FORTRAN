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
! package org.allbinary.log
module FileLog_m
  use JR_m
  use BufferedReader_m
  use BufferedWriter_m
  use File_m
  use FileReader_m
  use FileWriter_m
  use RandomAccessFile_m
  use CommonSeps_m
  use StringUtil_m
  use LogFormatUtil_m
  use StringMaker_m
  use System_m
  use Class_m
  implicit none

  type, extends(JObject) :: FileLog
  end type

  class(StringUtil), pointer, save :: FileLog_jcell_stringUtil => null()
  logical, save :: FileLog_jset_stringUtil = .false.
  integer(8), save :: FileLog_jcell_logLength
  logical, save :: FileLog_jset_logLength = .false.
  character(len=:), allocatable, save :: FileLog_jcell_logPath
  logical, save :: FileLog_jset_logPath = .false.
  character(len=:), allocatable, save :: FileLog_jcell_extension
  logical, save :: FileLog_jset_extension = .false.
  character(len=:), allocatable, save :: FileLog_jcell_fileName
  logical, save :: FileLog_jset_fileName = .false.
  character(len=:), allocatable, save :: FileLog_jcell_backupFileName
  logical, save :: FileLog_jset_backupFileName = .false.
  character(len=:), allocatable, save :: FileLog_jcell_ORG_ALLBINARY
  logical, save :: FileLog_jset_ORG_ALLBINARY = .false.
  logical, save :: FileLog_jcell_firstTime
  logical, save :: FileLog_jset_firstTime = .false.
  class(File), pointer, save :: FileLog_jcell_logFile => null()
  logical, save :: FileLog_jset_logFile = .false.
  class(File), pointer, save :: FileLog_jcell_logFileBak => null()
  logical, save :: FileLog_jset_logFileBak = .false.
  class(BufferedWriter), pointer, save :: FileLog_jcell_fileOut => null()
  logical, save :: FileLog_jset_fileOut = .false.
  integer(4), save :: FileLog_jcell_backupIndex
  logical, save :: FileLog_jset_backupIndex = .false.

contains

  function FileLog_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileLog), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileLog)
      jresult => object
    end select
  end function

  function FileLog_jstatic_stringUtil() result(jresult)
    class(StringUtil), pointer :: jresult
    if (.not. FileLog_jset_stringUtil) then
      FileLog_jset_stringUtil = .true.
      FileLog_jcell_stringUtil => StringUtil_jm_getInstance_0()
    end if
    jresult => FileLog_jcell_stringUtil
  end function

  subroutine FileLog_jsetstatic_stringUtil(jvalue)
    class(StringUtil), target, optional :: jvalue
    FileLog_jset_stringUtil = .true.
    if (present(jvalue)) then
      FileLog_jcell_stringUtil => jvalue
    else
      FileLog_jcell_stringUtil => null()
    end if
  end subroutine

  function FileLog_jstatic_logLength() result(jresult)
    integer(8) :: jresult
    if (.not. FileLog_jset_logLength) then
      FileLog_jset_logLength = .true.
      FileLog_jcell_logLength = 33000000_8
    end if
    jresult = FileLog_jcell_logLength
  end function

  subroutine FileLog_jsetstatic_logLength(jvalue)
    integer(8), value :: jvalue
    FileLog_jset_logLength = .true.
    FileLog_jcell_logLength = jvalue
  end subroutine

  function FileLog_jstatic_logPath() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FileLog_jset_logPath) then
      FileLog_jset_logPath = .true.
      FileLog_jcell_logPath = JR_unescape('g:\\log\\')
    end if
    jresult = FileLog_jcell_logPath
  end function

  subroutine FileLog_jsetstatic_logPath(jvalue)
    character(len=*), intent(in) :: jvalue
    FileLog_jset_logPath = .true.
    FileLog_jcell_logPath = jvalue
  end subroutine

  function FileLog_jstatic_extension() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FileLog_jset_extension) then
      FileLog_jset_extension = .true.
      FileLog_jcell_extension = 'dat'
    end if
    jresult = FileLog_jcell_extension
  end function

  subroutine FileLog_jsetstatic_extension(jvalue)
    character(len=*), intent(in) :: jvalue
    FileLog_jset_extension = .true.
    FileLog_jcell_extension = jvalue
  end subroutine

  function FileLog_jstatic_fileName() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FileLog_jset_fileName) then
      FileLog_jset_fileName = .true.
      FileLog_jcell_fileName = ('log.' // FileLog_jstatic_extension())
    end if
    jresult = FileLog_jcell_fileName
  end function

  subroutine FileLog_jsetstatic_fileName(jvalue)
    character(len=*), intent(in) :: jvalue
    FileLog_jset_fileName = .true.
    FileLog_jcell_fileName = jvalue
  end subroutine

  function FileLog_jstatic_backupFileName() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FileLog_jset_backupFileName) then
      FileLog_jset_backupFileName = .true.
      associate (jstaticref1 => FileLog_jstatic_fileName())
      FileLog_jcell_backupFileName = jstaticref1%jm_concat_1('.bak')
      end associate
    end if
    jresult = FileLog_jcell_backupFileName
  end function

  subroutine FileLog_jsetstatic_backupFileName(jvalue)
    character(len=*), intent(in) :: jvalue
    FileLog_jset_backupFileName = .true.
    FileLog_jcell_backupFileName = jvalue
  end subroutine

  function FileLog_jstatic_ORG_ALLBINARY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FileLog_jset_ORG_ALLBINARY) then
      FileLog_jset_ORG_ALLBINARY = .true.
      FileLog_jcell_ORG_ALLBINARY = 'org.allbinary: '
    end if
    jresult = FileLog_jcell_ORG_ALLBINARY
  end function

  subroutine FileLog_jsetstatic_ORG_ALLBINARY(jvalue)
    character(len=*), intent(in) :: jvalue
    FileLog_jset_ORG_ALLBINARY = .true.
    FileLog_jcell_ORG_ALLBINARY = jvalue
  end subroutine

  function FileLog_jstatic_firstTime() result(jresult)
    logical :: jresult
    if (.not. FileLog_jset_firstTime) then
      FileLog_jset_firstTime = .true.
      FileLog_jcell_firstTime = .true.
    end if
    jresult = FileLog_jcell_firstTime
  end function

  subroutine FileLog_jsetstatic_firstTime(jvalue)
    logical, value :: jvalue
    FileLog_jset_firstTime = .true.
    FileLog_jcell_firstTime = jvalue
  end subroutine

  function FileLog_jstatic_logFile() result(jresult)
    class(File), pointer :: jresult
    if (.not. FileLog_jset_logFile) then
      FileLog_jset_logFile = .true.
      FileLog_jcell_logFile => File_jnew_2(FileLog_jstatic_logPath(), FileLog_jstatic_fileName())
    end if
    jresult => FileLog_jcell_logFile
  end function

  subroutine FileLog_jsetstatic_logFile(jvalue)
    class(File), target, optional :: jvalue
    FileLog_jset_logFile = .true.
    if (present(jvalue)) then
      FileLog_jcell_logFile => jvalue
    else
      FileLog_jcell_logFile => null()
    end if
  end subroutine

  function FileLog_jstatic_logFileBak() result(jresult)
    class(File), pointer :: jresult
    if (.not. FileLog_jset_logFileBak) then
      FileLog_jset_logFileBak = .true.
    end if
    jresult => FileLog_jcell_logFileBak
  end function

  subroutine FileLog_jsetstatic_logFileBak(jvalue)
    class(File), target, optional :: jvalue
    FileLog_jset_logFileBak = .true.
    if (present(jvalue)) then
      FileLog_jcell_logFileBak => jvalue
    else
      FileLog_jcell_logFileBak => null()
    end if
  end subroutine

  function FileLog_jstatic_fileOut() result(jresult)
    class(BufferedWriter), pointer :: jresult
    if (.not. FileLog_jset_fileOut) then
      FileLog_jset_fileOut = .true.
    end if
    jresult => FileLog_jcell_fileOut
  end function

  subroutine FileLog_jsetstatic_fileOut(jvalue)
    class(BufferedWriter), target, optional :: jvalue
    FileLog_jset_fileOut = .true.
    if (present(jvalue)) then
      FileLog_jcell_fileOut => jvalue
    else
      FileLog_jcell_fileOut => null()
    end if
  end subroutine

  function FileLog_jstatic_backupIndex() result(jresult)
    integer(4) :: jresult
    if (.not. FileLog_jset_backupIndex) then
      FileLog_jset_backupIndex = .true.
    end if
    jresult = FileLog_jcell_backupIndex
  end function

  subroutine FileLog_jsetstatic_backupIndex(jvalue)
    integer(4), value :: jvalue
    FileLog_jset_backupIndex = .true.
    FileLog_jcell_backupIndex = jvalue
  end subroutine

  recursive function FileLog_jnew_0() result(this)
    class(FileLog), pointer :: this
    allocate(this)
    this%jclass = 'FileLog'
        continue
  end function

  recursive function FileLog_jm_createLogFile_0() result(jresult)
    logical :: jresult
    class(RandomAccessFile), pointer :: j_raFile
    logical :: j_canWrite
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call FileLog_jsetstatic_logFile(File_jnew_2(FileLog_jstatic_logPath(), FileLog_jstatic_fileName()))
            if ((.not. FileLog_jstatic_firstTime())) then
                call FileLog_jsetstatic_fileOut(BufferedWriter_jnew_1(FileWriter_jnew_1(FileLog_jstatic_logFile())))
            else
                call FileLog_jsetstatic_firstTime(.false.)
                j_raFile => RandomAccessFile_jnew_2(FileLog_jstatic_logFile(), 'rw')
                call j_raFile%jm_seek_1(j_raFile%jm_length_0())
                call FileLog_jsetstatic_fileOut(BufferedWriter_jnew_1(FileWriter_jnew_1(j_raFile%jm_getFD_0())))
            end if
            associate (jstaticref2 => FileLog_jstatic_logFile())
            j_canWrite = jstaticref2%jm_canWrite_0()
            end associate
            jresult = j_canWrite
            return
  end function

  recursive function FileLog_jm_createLogFileBackup_0() result(jresult)
    logical :: jresult
    class(StringMaker), pointer :: j_stringMaker
    character(len=:), allocatable :: j_line
    class(BufferedWriter), pointer :: j_tmpOut
    class(BufferedReader), pointer :: j_tmpIn
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(CommonSeps), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(CommonSeps), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringMaker => StringMaker_jnew_0()
            jtemp4 => CommonSeps_jm_getInstance_0()
            jtemp3 => j_stringMaker%jm_append_1(FileLog_jstatic_backupFileName())
            jtemp2 => jtemp3%jm_append_1(jtemp4%f_PERIOD)
            jtemp1 => jtemp2%jm_appendint_1(FileLog_jstatic_backupIndex())
            call FileLog_jsetstatic_logFileBak(File_jnew_2(FileLog_jstatic_logPath(), jtemp1%jm_toString_0()))
            associate (jstaticref3 => FileLog_jstatic_logFileBak())
            do while (jstaticref3%jm_isFile_0())
                call FileLog_jsetstatic_backupIndex(FileLog_jstatic_backupIndex() + 1)
                jdiscardRef => j_stringMaker%jm_delete_2(0, j_stringMaker%jm_length_0())
                jtemp8 => CommonSeps_jm_getInstance_0()
                jtemp7 => j_stringMaker%jm_append_1(FileLog_jstatic_backupFileName())
                jtemp6 => jtemp7%jm_append_1(jtemp8%f_PERIOD)
                jtemp5 => jtemp6%jm_appendint_1(FileLog_jstatic_backupIndex())
                call FileLog_jsetstatic_logFileBak(File_jnew_2(FileLog_jstatic_logPath(), jtemp5%jm_toString_0()))
            end do
            end associate
            j_line = ''
            j_tmpOut => BufferedWriter_jnew_1(FileWriter_jnew_1(FileLog_jstatic_logFileBak()))
            j_tmpIn => BufferedReader_jnew_1(FileReader_jnew_1(FileLog_jstatic_logFile()))
            do while (j_tmpIn%jm_ready_0())
                j_line = j_tmpIn%jm_readLine_0()
                call j_tmpOut%jm_write_3(j_line, 0, len(j_line))
                call j_tmpOut%jm_newLine_0()
            end do
            call j_tmpOut%jm_flush_0()
            call j_tmpOut%jm_close_0()
            call j_tmpIn%jm_close_0()
            associate (jstaticref4 => FileLog_jstatic_logFile())
            call jstaticref4%jm_delete_0()
            end associate
            jresult = .true.
            return
  end function

  recursive function FileLog_jm_put_3(j_specialMessage, j_anyType, j_functionName) result(jresult)
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: jresult
        jresult = FileLog_jm_put_4(j_specialMessage, j_anyType, j_functionName, null())
        return
  end function

  recursive function FileLog_jm_put_4(j_specialMessage_jin, j_anyType, j_functionName_jin, j_exception) result(jresult)
    character(len=*), intent(in) :: j_specialMessage_jin
    character(len=:), allocatable :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName_jin
    character(len=:), allocatable :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: jresult
    integer(8) :: j_length
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    character(len=:), allocatable :: jtemp9
    character(len=:), allocatable :: jtemp10
    class(LogFormatUtil), pointer :: jtemp11
    logical :: jsc_N70336
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_specialMessage = j_specialMessage_jin
        j_functionName = j_functionName_jin
        continue ! try
            if ((FileLog_jstatic_firstTime() .eqv. .true.)) then
                jdiscardBoolean = FileLog_jm_createLogFileBackup_0()
                if ((FileLog_jm_createLogFile_0() .eqv. .false.)) then
                    jresult = 'Log File Creation Error'
                    return
                end if
            end if
            associate (jstaticref5 => FileLog_jstatic_logFile())
            j_length = int(jstaticref5%jm_length_0(), 8)
            end associate
            if ((j_length > FileLog_jstatic_logLength())) then
                jsc_N70336 = (.not. FileLog_jm_createLogFileBackup_0())
                if (.not. jsc_N70336) then
                    jsc_N70336 = (FileLog_jm_createLogFile_0() .eqv. .false.)
                end if
                if (jsc_N70336) then
                    jresult = 'Couldn''t Create a Backup file'
                    return
                end if
            end if
            associate (jstatic_N70440 => FileLog_jstatic_stringUtil())
            j_className = jstatic_N70440%f_NULL_STRING
            end associate
            if (.false.) then
                associate (jstaticref6 => FileLog_jstatic_stringUtil())
                j_functionName = jstaticref6%f_NULL_STRING
                end associate
            end if
            if (.false.) then
                associate (jstaticref7 => FileLog_jstatic_stringUtil())
                j_specialMessage = jstaticref7%f_NULL_STRING
                end associate
            end if
            jtemp9 = JR_className(j_anyType)
            if (.true.) then
                jtemp10 = JR_className(j_anyType)
            j_className = jtemp10
            end if
            jtemp11 => LogFormatUtil_jm_getInstance_0()
            j_message = jtemp11%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
            associate (jstaticref8 => FileLog_jstatic_fileOut())
            call jstaticref8%jm_write_3(j_message, 0, len(j_message))
            end associate
            associate (jstaticref9 => FileLog_jstatic_fileOut())
            call jstaticref9%jm_newLine_0()
            end associate
            associate (jstaticref10 => FileLog_jstatic_fileOut())
            call jstaticref10%jm_flush_0()
            end associate
            jresult = (FileLog_jstatic_ORG_ALLBINARY() // j_message)
            return
  end function

  recursive function FileLog_jm_put_3b(j_specialMessage, j_className, j_functionName) result(jresult)
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: jresult
        jresult = FileLog_jm_put_4b(j_specialMessage, JR_boxString(j_className), j_functionName, null())
        return
  end function

  recursive function FileLog_jm_put_4b(j_specialMessage_jin, j_className, j_functionName_jin, j_exception) result(jresult)
    character(len=*), intent(in) :: j_specialMessage_jin
    character(len=:), allocatable :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName_jin
    character(len=:), allocatable :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: jresult
    integer(8) :: j_length
    character(len=:), allocatable :: j_message
    class(LogFormatUtil), pointer :: jtemp12
    logical :: jsc_N71511
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_specialMessage = j_specialMessage_jin
        j_functionName = j_functionName_jin
        continue ! try
            if ((FileLog_jstatic_firstTime() .eqv. .true.)) then
                jdiscardBoolean = FileLog_jm_createLogFileBackup_0()
                if ((FileLog_jm_createLogFile_0() .eqv. .false.)) then
                    jresult = 'Log File Creation Error'
                    return
                end if
            end if
            associate (jstaticref11 => FileLog_jstatic_logFile())
            j_length = int(jstaticref11%jm_length_0(), 8)
            end associate
            if ((j_length > FileLog_jstatic_logLength())) then
                jsc_N71511 = (.not. FileLog_jm_createLogFileBackup_0())
                if (.not. jsc_N71511) then
                    jsc_N71511 = (FileLog_jm_createLogFile_0() .eqv. .false.)
                end if
                if (jsc_N71511) then
                    jresult = 'Couldn''t Create a Backup file'
                    return
                end if
            end if
            if (.false.) then
                associate (jstaticref12 => FileLog_jstatic_stringUtil())
                j_functionName = jstaticref12%f_NULL_STRING
                end associate
            end if
            if (.false.) then
                associate (jstaticref13 => FileLog_jstatic_stringUtil())
                j_specialMessage = jstaticref13%f_NULL_STRING
                end associate
            end if
            jtemp12 => LogFormatUtil_jm_getInstance_0()
            j_message = jtemp12%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
            associate (jstaticref14 => FileLog_jstatic_fileOut())
            call jstaticref14%jm_write_3(j_message, 0, len(j_message))
            end associate
            associate (jstaticref15 => FileLog_jstatic_fileOut())
            call jstaticref15%jm_newLine_0()
            end associate
            associate (jstaticref16 => FileLog_jstatic_fileOut())
            call jstaticref16%jm_flush_0()
            end associate
            jresult = (FileLog_jstatic_ORG_ALLBINARY() // j_message)
            return
  end function

  recursive function FileLog_jm_getFilePath_0() result(jresult)
    character(len=:), allocatable :: jresult
        jresult = (FileLog_jstatic_logPath() // FileLog_jstatic_fileName())
        return
  end function
end module FileLog_m

