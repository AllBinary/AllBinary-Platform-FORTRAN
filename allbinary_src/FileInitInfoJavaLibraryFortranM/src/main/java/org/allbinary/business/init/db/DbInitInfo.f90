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
! package org.allbinary.business.init.db
module DbInitInfo_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use HttpData_m
  use PreLogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbDataInputStream_m
  use AbDataOutputStream_m
  use AbFileInputStream_m
  use DataOutputStreamFactory_m
  use StreamUtil_m
  use AbFile_m
  use Directory_m
  use AbPath_m
  use StringUtil_m
  use DatabaseEncoder_m
  use WeakCrypt_m
  use CommonStrings_m
  use DbConnectionInfo_m
  use String_m
  implicit none

  type, extends(DbConnectionInfo) :: DbInitInfo
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Directory), pointer :: f_directory => null()
    class(HttpData), pointer :: f_httpData => null()
    character(len=:), allocatable :: f_GET_URL
    character(len=:), allocatable :: f_PACKAGE
    character(len=:), allocatable :: f_initFileName
    logical :: f_hasRead = .false.
  contains
    procedure :: jm_getUrl_0 => DbInitInfo_jm_getUrl_0
    procedure :: jm_write_0 => DbInitInfo_jm_write_0
    procedure :: jm_load_0 => DbInitInfo_jm_load_0
    procedure :: jm_setHasRead_1 => DbInitInfo_jm_setHasRead_1
    procedure :: jm_updateIfNeeded_0 => DbInitInfo_jm_updateIfNeeded_0
    procedure :: jm_getName_0 => DbInitInfo_jm_getName_0
    procedure :: jm_getUserName_0 => DbInitInfo_jm_getUserName_0
    procedure :: jm_getPassword_0 => DbInitInfo_jm_getPassword_0
    procedure :: jm_getSchema_0 => DbInitInfo_jm_getSchema_0
    procedure :: jm_getServer_0 => DbInitInfo_jm_getServer_0
    procedure :: jm_getPort_0 => DbInitInfo_jm_getPort_0
  end type


contains

  function DbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DbInitInfo)
      jresult => object
    end select
  end function

  recursive function DbInitInfo_jnew_2(j_initFileName, j_read) result(this)
    character(len=*), intent(in) :: j_initFileName
    logical, value :: j_read
    class(DbInitInfo), pointer :: this
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DbInitInfo'
    this%f_GET_URL = ''
    this%f_PACKAGE = ''
    this%f_initFileName = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_httpData => HttpData_jm_getInstance_0()
    this%f_GET_URL = 'getUrl'
    jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
    this%f_PACKAGE = jtemp1%f_DBINITPATH
    
    this%f_hasRead = .false.
        continue ! super()
        this%f_initFileName = j_initFileName
        if (j_read) then
            call this%jm_updateIfNeeded_0()
        else
            call this%jm_setHasRead_1(.true.)
        end if
  end function

  recursive function DbInitInfo_jm_getUrl_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_url
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_url = this%DbConnectionInfo%jm_getUrl_0()
        associate (jstatic_N73165 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73165%jm_contains_1(jtemp2%f_PRELOADER)) then
            call PreLogUtil_jm_put_3((this%f_httpData%f_URL_LABEL // j_url), this, this%f_GET_URL)
        end if
        end associate
        jresult = j_url
        return
  end function

  recursive subroutine DbInitInfo_jm_write_0(this)
    class(DbInitInfo), target :: this
    class(AbPath), pointer :: j_PATH
    class(AbPath), pointer :: j_FILEABPATH
    class(AbFile), pointer :: j_newFile
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    integer(4), allocatable :: j_cryptedJdbcDriver(:)
    integer(4), allocatable :: j_cryptedName(:)
    integer(4), allocatable :: j_cryptedUserName(:)
    integer(4), allocatable :: j_cryptedPassword(:)
    integer(4), allocatable :: j_cryptedSchema(:)
    integer(4), allocatable :: j_cryptedServer(:)
    integer(4), allocatable :: j_cryptedPort(:)
    class(StringUtil), pointer :: jtemp3
    class(DataOutputStreamFactory), pointer :: jtemp4
    class(StreamUtil), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(WeakCrypt), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(WeakCrypt), pointer :: jtemp9
    character(len=:), allocatable :: jtemp10
    class(WeakCrypt), pointer :: jtemp11
    character(len=:), allocatable :: jtemp12
    class(WeakCrypt), pointer :: jtemp13
    character(len=:), allocatable :: jtemp14
    class(WeakCrypt), pointer :: jtemp15
    character(len=:), allocatable :: jtemp16
    class(WeakCrypt), pointer :: jtemp17
    character(len=:), allocatable :: jtemp18
    class(WeakCrypt), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StringUtil_jm_getInstance_0()
        j_PATH => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // this%f_PACKAGE), jtemp3%f_EMPTY_STRING)
        jdiscardBoolean = this%f_directory%jm_create_1(j_PATH)
        j_FILEABPATH => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // this%f_PACKAGE), this%f_initFileName)
        continue ! try
            j_newFile => AbFile_jm_createAbFileFromAbPath_1(j_FILEABPATH)
            jdiscardBoolean = j_newFile%jm_createNewFile_0()
            jtemp4 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp4%jm_getInstanceForAbFile_1(j_newFile)
            continue ! try
                jtemp7 => WeakCrypt_jnew_1(1)
                jtemp6 = jtemp7%jm_encrypt_1(this%jm_getJdbcDriver_0())
                j_cryptedJdbcDriver = JR_getBytes(jtemp6)
                jtemp9 => WeakCrypt_jnew_1(2)
                jtemp8 = jtemp9%jm_encrypt_1(this%jm_getName_0())
                j_cryptedName = JR_getBytes(jtemp8)
                jtemp11 => WeakCrypt_jnew_1(3)
                jtemp10 = jtemp11%jm_encrypt_1(this%jm_getUserName_0())
                j_cryptedUserName = JR_getBytes(jtemp10)
                jtemp13 => WeakCrypt_jnew_1(4)
                jtemp12 = jtemp13%jm_encrypt_1(this%jm_getPassword_0())
                j_cryptedPassword = JR_getBytes(jtemp12)
                jtemp15 => WeakCrypt_jnew_1(5)
                jtemp14 = jtemp15%jm_encrypt_1(this%jm_getSchema_0())
                j_cryptedSchema = JR_getBytes(jtemp14)
                jtemp17 => WeakCrypt_jnew_1(6)
                jtemp16 = jtemp17%jm_encrypt_1(this%jm_getServer_0())
                j_cryptedServer = JR_getBytes(jtemp16)
                jtemp19 => WeakCrypt_jnew_1(7)
                jtemp18 = jtemp19%jm_encrypt_1(this%jm_getPort_0())
                j_cryptedPort = JR_getBytes(jtemp18)
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedJdbcDriver))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedName))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedUserName))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedPassword))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedSchema))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedServer))
                call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedPort))
                this%f_hasRead = .false.
                jtemp5 => StreamUtil_jm_getInstance_0()
                jdiscardBoolean = jtemp5%jm_close_1(j_dataOutputStream)
  end subroutine

  recursive subroutine DbInitInfo_jm_load_0(this)
    class(DbInitInfo), target :: this
    class(AbPath), pointer :: j_FILEABPATH
    class(AbFile), pointer :: j_file
    class(AbFileInputStream), pointer :: j_iFile
    class(AbDataInputStream), pointer :: j_iData
    character(len=:), allocatable :: j_decryptedJdbcDriver
    character(len=:), allocatable :: j_decryptedName
    character(len=:), allocatable :: j_decryptedUserName
    character(len=:), allocatable :: j_decryptedPassword
    character(len=:), allocatable :: j_decryptedSchema
    character(len=:), allocatable :: j_decryptedServer
    character(len=:), allocatable :: j_decryptedPort
    class(StringUtil), pointer :: j_stringUtil
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(StreamUtil), pointer :: jtemp22
    class(WeakCrypt), pointer :: jtemp23
    class(WeakCrypt), pointer :: jtemp24
    class(WeakCrypt), pointer :: jtemp25
    class(WeakCrypt), pointer :: jtemp26
    class(WeakCrypt), pointer :: jtemp27
    class(WeakCrypt), pointer :: jtemp28
    class(WeakCrypt), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_FILEABPATH => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // this%f_PACKAGE), this%f_initFileName)
        continue ! try
            j_file => AbFile_jm_createAbFileFromAbPath_1(j_FILEABPATH)
            if (j_file%jm_isFile_0()) then
                j_iFile => AbFileInputStream_jm_createFromAbFile_1(j_file)
                j_iData => AbDataInputStream_jnew_1(j_iFile)
                continue ! try
                    j_decryptedJdbcDriver = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedName = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedUserName = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedPassword = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedSchema = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedServer = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    j_decryptedPort = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                    jtemp23 => WeakCrypt_jnew_1(1)
                    call this%jm_setJdbcDriver_1(jtemp23%jm_decrypt_1(j_decryptedJdbcDriver))
                    jtemp24 => WeakCrypt_jnew_1(2)
                    call this%jm_setName_1(jtemp24%jm_decrypt_1(j_decryptedName))
                    jtemp25 => WeakCrypt_jnew_1(3)
                    call this%jm_setUserName_1(jtemp25%jm_decrypt_1(j_decryptedUserName))
                    jtemp26 => WeakCrypt_jnew_1(4)
                    call this%jm_setPassword_1(jtemp26%jm_decrypt_1(j_decryptedPassword))
                    jtemp27 => WeakCrypt_jnew_1(5)
                    call this%jm_setSchema_1(jtemp27%jm_decrypt_1(j_decryptedSchema))
                    jtemp28 => WeakCrypt_jnew_1(6)
                    call this%jm_setServer_1(jtemp28%jm_decrypt_1(j_decryptedServer))
                    jtemp29 => WeakCrypt_jnew_1(7)
                    call this%jm_setPort_1(jtemp29%jm_decrypt_1(j_decryptedPort))
                    j_stringUtil => StringUtil_jm_getInstance_0()
                    jtemp22 => StreamUtil_jm_getInstance_0()
                    jdiscardBoolean = jtemp22%jm_close_1(j_iData)
            else
                this%f_hasRead = .false.
                associate (jstatic_N75155 => LogConfigTypes_jstatic_LOGGING())
                jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75155%jm_contains_1(jtemp21%f_PRELOADER)) then
                    call PreLogUtil_jm_put_3(('Not a File - Failed Loading: ' // j_FILEABPATH%jm_toString_0()), this, this%f_commonStrings%f_LOAD)
                end if
                end associate
            end if
  end subroutine

  recursive subroutine DbInitInfo_jm_setHasRead_1(this, j_value)
    class(DbInitInfo), target :: this
    logical, value :: j_value
        this%f_hasRead = j_value
  end subroutine

  recursive subroutine DbInitInfo_jm_updateIfNeeded_0(this)
    class(DbInitInfo), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. this%f_hasRead)) then
                this%f_hasRead = .true.
                call this%jm_load_0()
            end if
  end subroutine

  recursive function DbInitInfo_jm_getName_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        associate (jstatic_N77048 => LogConfigTypes_jstatic_LOGGING())
        jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77048%jm_contains_1(jtemp32%f_PRELOADER)) then
            call PreLogUtil_jm_put_3(('Name: ' // this%DbConnectionInfo%jm_getName_0()), this, 'getName')
        end if
        end associate
        jresult = this%DbConnectionInfo%jm_getName_0()
        return
  end function

  recursive function DbInitInfo_jm_getUserName_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        associate (jstatic_N77220 => LogConfigTypes_jstatic_LOGGING())
        jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77220%jm_contains_1(jtemp33%f_PRELOADER)) then
            call PreLogUtil_jm_put_3(('Name: ' // this%DbConnectionInfo%jm_getUserName_0()), this, 'getUserName')
        end if
        end associate
        jresult = this%DbConnectionInfo%jm_getUserName_0()
        return
  end function

  recursive function DbInitInfo_jm_getPassword_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jresult = this%DbConnectionInfo%jm_getPassword_0()
        return
  end function

  recursive function DbInitInfo_jm_getSchema_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jresult = this%DbConnectionInfo%jm_getSchema_0()
        return
  end function

  recursive function DbInitInfo_jm_getServer_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jresult = this%DbConnectionInfo%jm_getServer_0()
        return
  end function

  recursive function DbInitInfo_jm_getPort_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jresult = this%DbConnectionInfo%jm_getPort_0()
        return
  end function
end module DbInitInfo_m

function DbInitInfo_jnew_2_jext(p1, p2) result(this)
  use DbInitInfo_m, only: JObject, DbInitInfo_jnew_2
  implicit none
      character(len=*), intent(in) :: p1
      logical, value :: p2
  class(JObject), pointer :: this
  this => DbInitInfo_jnew_2(p1, p2)
end function

