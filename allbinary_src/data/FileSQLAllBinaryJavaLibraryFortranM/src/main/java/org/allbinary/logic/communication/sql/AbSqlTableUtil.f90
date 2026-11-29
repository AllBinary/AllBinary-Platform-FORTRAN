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
! package org.allbinary.logic.communication.sql
module AbSqlTableUtil_m
  use JR_m
  use StringMaker_m
  use ResultSet_m
  use ResultSetMetaData_m
  use Calendar_m
  use Portion_m
  use AbFileOutputStream_m
  use BufferedLineReader_m
  use StreamUtil_m
  use AbFile_m
  use FileUtil_m
  use Directory_m
  use AbPath_m
  use AbPathData_m
  use LogUtil_m
  use PATH_GLOBALS_m
  use OutputStream_m
  use CommonSeps_m
  use CommonStrings_m
  use StringUtil_m
  use URLGLOBALS_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use SqlStrings_m
  use AbSqlTable_m
  use Integer_m
  implicit none

  type, extends(JObject) :: AbSqlTableUtil
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_EXTENSION
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_SAVING_BACKUP_PATH
    character(len=:), allocatable :: f_FILE_LABEL
    character(len=:), allocatable :: f_METHOD_RESTORE_TABLE
    character(len=:), allocatable :: f_METHOD_BACKUP_TABLE
    character(len=:), allocatable :: f_METHOD_BACKUP_FILE
    character(len=:), allocatable :: f_METHOD_GET_OUTPUT_STREAM
    character(len=:), allocatable :: f_TABLE_CREATION_SUCCESS
    character(len=:), allocatable :: f_DROPPED_SUCCESS
    character(len=:), allocatable :: f_SAVING
    character(len=:), allocatable :: f_APPENDING
    character(len=:), allocatable :: f_TABLE_LABEL
    character(len=:), allocatable :: f_BACKUP_SUCCESS
    character(len=:), allocatable :: f_ERROR_CREATING
    character(len=:), allocatable :: f_TOTAL_LABEL
    character(len=:), allocatable :: f_SECTION_LABEL
    character(len=:), allocatable :: f_DASH
    character(len=:), allocatable :: f_PORTION_RESTORED
    integer(4), allocatable :: f_specialCharArray(:)
    character(len=:), allocatable :: f_NEW_LINE
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(SqlStrings), pointer :: f_sqlStrings => null()
  contains
    procedure :: jm_getOutputStream_2 => AbSqlTableUtil_jm_getOutputStream_2
    procedure :: jm_backupFile_3 => AbSqlTableUtil_jm_backupFile_3
    procedure :: jm_convertNewLines_1 => AbSqlTableUtil_jm_convertNewLines_1
    procedure :: jm_backupTable_1 => AbSqlTableUtil_jm_backupTable_1
    procedure :: jm_restoreTable_2 => AbSqlTableUtil_jm_restoreTable_2
  end type

  class(AbSqlTableUtil), pointer, save :: AbSqlTableUtil_jcell_instance => null()
  logical, save :: AbSqlTableUtil_jset_instance = .false.

contains

  function AbSqlTableUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlTableUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlTableUtil)
      jresult => object
    end select
  end function

  function AbSqlTableUtil_jstatic_instance() result(jresult)
    class(AbSqlTableUtil), pointer :: jresult
    if (.not. AbSqlTableUtil_jset_instance) then
      AbSqlTableUtil_jset_instance = .true.
      AbSqlTableUtil_jcell_instance => AbSqlTableUtil_jnew_0()
    end if
    jresult => AbSqlTableUtil_jcell_instance
  end function

  subroutine AbSqlTableUtil_jsetstatic_instance(jvalue)
    class(AbSqlTableUtil), target, optional :: jvalue
    AbSqlTableUtil_jset_instance = .true.
    if (present(jvalue)) then
      AbSqlTableUtil_jcell_instance => jvalue
    else
      AbSqlTableUtil_jcell_instance => null()
    end if
  end subroutine

  function AbSqlTableUtil_jnew_0() result(this)
    class(AbSqlTableUtil), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlTableUtil'
    this%f_EXTENSION = ''
    this%f_END = ''
    this%f_SAVING_BACKUP_PATH = ''
    this%f_FILE_LABEL = ''
    this%f_METHOD_RESTORE_TABLE = ''
    this%f_METHOD_BACKUP_TABLE = ''
    this%f_METHOD_BACKUP_FILE = ''
    this%f_METHOD_GET_OUTPUT_STREAM = ''
    this%f_TABLE_CREATION_SUCCESS = ''
    this%f_DROPPED_SUCCESS = ''
    this%f_SAVING = ''
    this%f_APPENDING = ''
    this%f_TABLE_LABEL = ''
    this%f_BACKUP_SUCCESS = ''
    this%f_ERROR_CREATING = ''
    this%f_TOTAL_LABEL = ''
    this%f_SECTION_LABEL = ''
    this%f_DASH = ''
    this%f_PORTION_RESTORED = ''
    this%f_NEW_LINE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_EXTENSION = '.adb'
    this%f_END = JR_unescape(''')\n')
    this%f_SAVING_BACKUP_PATH = 'Saving Backup: Path: '
    this%f_FILE_LABEL = ' File: '
    this%f_METHOD_RESTORE_TABLE = 'restoreTable()'
    this%f_METHOD_BACKUP_TABLE = 'backupTable()'
    this%f_METHOD_BACKUP_FILE = 'backupFile()'
    this%f_METHOD_GET_OUTPUT_STREAM = 'getOutputStream()'
    this%f_TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
    this%f_DROPPED_SUCCESS = ' Dropped Successfully'
    this%f_SAVING = 'Saving: '
    this%f_APPENDING = 'Appending: '
    this%f_TABLE_LABEL = 'Table: '
    this%f_BACKUP_SUCCESS = ' Backup Success'
    this%f_ERROR_CREATING = 'Error Creating: '
    this%f_TOTAL_LABEL = ' Total: '
    this%f_SECTION_LABEL = ' Section: '
    this%f_DASH = ' - '
    this%f_PORTION_RESTORED = ' Portion Restored'
    this%f_specialCharArray = [integer(4) :: 10, iachar('\f'), 13]
    this%f_NEW_LINE = JR_unescape('\\n')
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_sqlStrings => SqlStrings_jm_getInstance_0()
  end function

  recursive function AbSqlTableUtil_jm_getInstance_0() result(jresult)
    class(AbSqlTableUtil), pointer :: jresult
        jresult => AbSqlTableUtil_jstatic_instance()
        return
  end function

  recursive function AbSqlTableUtil_jm_getOutputStream_2(this, j_backupPath, j_tableName) result(jresult)
    class(AbSqlTableUtil), target :: this
    character(len=*), intent(in) :: j_backupPath
    character(len=*), intent(in) :: j_tableName
    class(OutputStream), pointer :: jresult
    character(len=:), allocatable :: j_fileName
    class(AbPath), pointer :: j_backupFilePath
    class(AbFile), pointer :: j_backupFile
    class(OutputStream), pointer :: j_outputStream
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_fileName = (j_tableName // this%f_EXTENSION)
            associate (jstatic_N75196 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75196%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3((this%f_SAVING // j_tableName), this, this%f_METHOD_GET_OUTPUT_STREAM)
            end if
            end associate
            j_backupFilePath => AbPath_jnew_2(j_backupPath, j_fileName)
            j_backupFile => AbFile_jm_createAbFile_1(j_backupFilePath)
            if (j_backupFile%jm_exists_0()) then
                jdiscardBoolean = this%jm_backupFile_3(j_backupFilePath, j_backupPath, j_tableName)
                jdiscardBoolean = j_backupFile%jm_delete_0()
            end if
            jdiscardBoolean = j_backupFile%jm_createNewFile_0()
            j_outputStream => AbFileOutputStream_jnew_1(j_backupFile)
            jresult => j_outputStream
            return
  end function

  recursive function AbSqlTableUtil_jm_backupFile_3(this, j_path, j_backupPath, j_tableName) result(jresult)
    class(AbSqlTableUtil), target :: this
    class(AbPath), target, optional :: j_path
    character(len=*), intent(in) :: j_backupPath
    character(len=*), intent(in) :: j_tableName
    logical :: jresult
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeLong
    character(len=:), allocatable :: j_time
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_fileName
    class(AbPath), pointer :: j_backupAbPath
    class(AbFile), pointer :: j_backupFileBak
    class(AbPathData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(FileUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_calendar => Calendar_jm_getInstance_0()
            j_timeLong = j_calendar%jm_getTimeInMillis_0()
            j_time = JR_toString(j_timeLong)
            j_stringBuffer => StringMaker_jnew_0()
            j_fileName = (j_tableName // this%f_EXTENSION)
            jdiscardRef => j_stringBuffer%jm_append_1(j_backupPath)
            jtemp3 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_SEPARATOR)
            jdiscardRef => j_stringBuffer%jm_append_1(j_time)
            j_backupAbPath => AbPath_jnew_1(j_stringBuffer%jm_toString_0())
            associate (jstatic_N76247 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76247%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_SAVING_BACKUP_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_backupAbPath%jm_toFileSystemString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_FILE_LABEL)
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_BACKUP_FILE)
            end if
            end associate
            call Directory_jm_create_1(j_backupAbPath)
            j_backupFileBak => AbFile_jm_createAbFile_1(j_backupAbPath%jm_toFileSystemString_0())
            jdiscardBoolean = j_backupFileBak%jm_createNewFile_0()
            jtemp5 => FileUtil_jm_getInstance_0()
            call jtemp5%jm_copy_2(j_path, j_backupAbPath)
            jresult = .true.
            return
  end function

  recursive function AbSqlTableUtil_jm_convertNewLines_1(this, j_value) result(jresult)
    class(AbSqlTableUtil), target :: this
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_index
    integer(4) :: j_lastIndex
    character(len=:), allocatable :: j_nextLine
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_index = 0
        j_lastIndex = 0
        do while ((j_index < len(j_value)))
            j_index = JR_indexOf(j_value, this%f_specialCharArray((0) + 1), j_lastIndex)
            if ((j_index /= (-1))) then
                j_nextLine = JR_substring(j_value, j_lastIndex, (j_index - 1))
                jdiscardRef => j_stringBuffer%jm_append_1(j_nextLine)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_NEW_LINE)
                j_lastIndex = (j_index + 1)
            else
                exit
            end if
        end do
        if ((j_lastIndex < len(j_value))) then
            jdiscardRef => j_stringBuffer%jm_append_1(JR_substring(j_value, j_lastIndex, len(j_value)))
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AbSqlTableUtil_jm_backupTable_1(this, j_abSqlTable) result(jresult)
    class(AbSqlTableUtil), target :: this
    class(AbSqlTable), target, optional :: j_abSqlTable
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_tableName
    integer(4) :: j_count
    character(len=:), allocatable :: j_sqlStatement
    character(len=:), allocatable :: j_path
    class(ResultSet), pointer :: j_rset
    class(ResultSetMetaData), pointer :: j_rsmd
    integer(4) :: j_colNum
    character(len=:), allocatable :: j_QUERY_START
    class(StringMaker), pointer :: j_stringBuffer
    class(OutputStream), pointer :: j_outputStream
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    character(len=:), allocatable :: j_sqlStatementLine
    class(PATH_GLOBALS), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(StringBuilder), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(StreamUtil), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tableName = j_abSqlTable%jm_getTableName_0()
        continue ! try
            j_count = 0
            j_sqlStatement = (this%f_sqlStrings%f_SELECT_ALL_FROM // j_tableName)
            jtemp7 => PATH_GLOBALS_jm_getInstance_0()
            j_path = (URLGLOBALS_jm_getMainPath_0() // jtemp7%f_BACKUP_PATH)
            if ((.not. Directory_jm_create_1(AbPath_jnew_1(j_path)))) then
                associate (jstatic_N77830 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77830%jm_contains_1(jtemp8%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_ERROR_CREATING // j_path), this, this%f_METHOD_BACKUP_TABLE)
                end if
                end associate
            end if
            j_rset => j_abSqlTable%jm_executeSQLStatement_1(j_sqlStatement)
            j_rsmd => j_rset%jm_getMetaData_0()
            j_colNum = j_rsmd%jm_getColumnCount_0()
            jtemp12 => StringBuilder_jnew_0()
            jtemp11 => jtemp12%jm_append_1(this%f_sqlStrings%f_INSERT_INTO)
            jtemp10 => jtemp11%jm_append_1(j_tableName)
            jtemp9 => jtemp10%jm_append_1(this%f_sqlStrings%f_VALUES)
            j_QUERY_START = JR_toString(jtemp9)
            j_stringBuffer => StringMaker_jnew_0()
            j_outputStream => this%jm_getOutputStream_2(j_path, j_tableName)
            do while (j_rset%jm_next_0())
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_QUERY_START)
                j_i = 1
                do while ((j_i < j_colNum))
                    j_value = j_rset%jm_getString_1(j_i)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%jm_convertNewLines_1(j_value))
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_SINGLE_QUOTE_COMMA_SEP)
                    j_i = j_i + 1
                end do
                jdiscardRef => j_stringBuffer%jm_append_1(j_rset%jm_getString_1(j_colNum))
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_END)
                j_sqlStatementLine = j_stringBuffer%jm_toString_0()
                associate (jstatic_N78753 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78753%jm_contains_1(jtemp13%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3((this%f_APPENDING // j_sqlStatementLine), this, this%f_METHOD_BACKUP_TABLE)
                end if
                end associate
                call j_outputStream%jm_write_1b(JR_getBytes(j_sqlStatementLine))
            end do
            jtemp14 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp14%jm_close_1(j_outputStream)
            jresult = ((this%f_TABLE_LABEL // j_tableName) // this%f_BACKUP_SUCCESS)
            return
  end function

  recursive function AbSqlTableUtil_jm_restoreTable_2(this, j_abSqlTable, j_portion) result(jresult)
    class(AbSqlTableUtil), target :: this
    class(AbSqlTable), target, optional :: j_abSqlTable
    class(Portion), target, optional :: j_portion
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_tableName
    character(len=:), allocatable :: j_path
    integer(4) :: j_current
    class(AbFile), pointer :: j_backupFile
    class(BufferedLineReader), pointer :: j_bufferedLineReader
    integer(8) :: j_size
    integer(8) :: j_section
    integer(8) :: j_start
    integer(8) :: j_end
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_line
    class(PATH_GLOBALS), pointer :: jtemp16
    integer(4) :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    integer(4) :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    logical :: jsc_N80572
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tableName = j_abSqlTable%jm_getTableName_0()
        continue ! try
            jtemp16 => PATH_GLOBALS_jm_getInstance_0()
            j_path = (URLGLOBALS_jm_getMainPath_0() // jtemp16%f_BACKUP_PATH)
            jtemp17 = j_portion%jm_getCurrent_0()
            j_current = int(jtemp17, 4)
            if ((j_current == 0)) then
                if (Directory_jm_create_1(AbPath_jnew_1(j_path))) then
                    associate (jstatic_N79515 => LogConfigTypes_jstatic_LOGGING())
                    jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N79515%jm_contains_1(jtemp18%f_SQLLOGGING)) then
                        call this%f_logUtil%jm_putF_3((this%f_ERROR_CREATING // j_path), this, this%f_METHOD_RESTORE_TABLE)
                    end if
                    end associate
                end if
            end if
            j_backupFile => AbFile_jm_createAbFile_2(j_path, (j_tableName // this%f_EXTENSION))
            j_bufferedLineReader => BufferedLineReader_jnew_1(j_backupFile)
            j_size = j_bufferedLineReader%jm_getSize_0()
            jtemp19 = j_portion%jm_getTotal_0()
            j_section = ((j_size / int(int(jtemp19, 4), 8)) + 1_8)
            j_start = (j_section * int(j_current, 8))
            j_end = (j_start + j_section)
            if ((j_end > j_size)) then
                j_end = j_size
            end if
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_TOTAL_LABEL)
            jdiscardRef => j_stringBuffer%jm_append_1(j_size)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_SECTION_LABEL)
            jdiscardRef => j_stringBuffer%jm_append_1(j_start)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_DASH)
            jdiscardRef => j_stringBuffer%jm_append_1(j_end)
            associate (jstatic_N80273 => LogConfigTypes_jstatic_LOGGING())
            jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N80273%jm_contains_1(jtemp20%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_RESTORE_TABLE)
            end if
            end associate
            call j_bufferedLineReader%jm_readUpToLines_1(j_start)
            j_line = this%f_stringUtil%f_EMPTY_STRING
            do
                jsc_N80572 = (int(j_bufferedLineReader%jm_getCurrent_0(), 8) < j_end)
                if (jsc_N80572) then
                    jsc_N80572 = j_bufferedLineReader%jm_ready_0()
                end if
                if (.not. (jsc_N80572)) exit
                j_line = j_bufferedLineReader%jm_readLine_0()
                if ((len(j_line) > 1)) then
                    jdiscardRef => j_abSqlTable%jm_executeSQLStatement_1(j_line)
                end if
            end do
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_TABLE_LABEL)
            jdiscardRef => j_stringBuffer%jm_append_1(j_tableName)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_PORTION_RESTORED)
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function
end module AbSqlTableUtil_m

