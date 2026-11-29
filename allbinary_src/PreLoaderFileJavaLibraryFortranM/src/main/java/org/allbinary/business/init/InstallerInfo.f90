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
! package org.allbinary.business.init
module InstallerInfo_m
  use JR_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use AbDataInputStream_m
  use AbDataOutputStream_m
  use AbFileLocalInputStream_m
  use DataOutputStreamFactory_m
  use AbFile_m
  use AbPath_m
  use StringUtil_m
  use DatabaseEncoder_m
  use WeakCrypt_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(JObject) :: InstallerInfo
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_write_0 => InstallerInfo_jm_write_0
    procedure :: jm_read_0 => InstallerInfo_jm_read_0
    procedure :: jm_setUserName_1 => InstallerInfo_jm_setUserName_1
    procedure :: jm_setPassword_1 => InstallerInfo_jm_setPassword_1
    procedure :: jm_updateIfNeeded_0 => InstallerInfo_jm_updateIfNeeded_0
    procedure :: jm_getUserName_0 => InstallerInfo_jm_getUserName_0
    procedure :: jm_getPassword_0 => InstallerInfo_jm_getPassword_0
    procedure :: jm_isValid_2 => InstallerInfo_jm_isValid_2
  end type

  class(InstallerInfo), pointer, save :: InstallerInfo_jcell_instance => null()
  logical, save :: InstallerInfo_jset_instance = .false.
  character(len=:), allocatable, save :: InstallerInfo_jcell_INITFILENAME
  logical, save :: InstallerInfo_jset_INITFILENAME = .false.
  character(len=:), allocatable, save :: InstallerInfo_jcell_PACKAGE
  logical, save :: InstallerInfo_jset_PACKAGE = .false.
  character(len=:), allocatable, save :: InstallerInfo_jcell_userName
  logical, save :: InstallerInfo_jset_userName = .false.
  character(len=:), allocatable, save :: InstallerInfo_jcell_password
  logical, save :: InstallerInfo_jset_password = .false.
  logical, save :: InstallerInfo_jcell_hasRead
  logical, save :: InstallerInfo_jset_hasRead = .false.

contains

  function InstallerInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InstallerInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InstallerInfo)
      jresult => object
    end select
  end function

  function InstallerInfo_jstatic_instance() result(jresult)
    class(InstallerInfo), pointer :: jresult
    if (.not. InstallerInfo_jset_instance) then
      InstallerInfo_jset_instance = .true.
      InstallerInfo_jcell_instance => InstallerInfo_jnew_0()
    end if
    jresult => InstallerInfo_jcell_instance
  end function

  subroutine InstallerInfo_jsetstatic_instance(jvalue)
    class(InstallerInfo), target, optional :: jvalue
    InstallerInfo_jset_instance = .true.
    if (present(jvalue)) then
      InstallerInfo_jcell_instance => jvalue
    else
      InstallerInfo_jcell_instance => null()
    end if
  end subroutine

  function InstallerInfo_jstatic_INITFILENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InstallerInfo_jset_INITFILENAME) then
      InstallerInfo_jset_INITFILENAME = .true.
      InstallerInfo_jcell_INITFILENAME = 'installerdata.dat'
    end if
    jresult = InstallerInfo_jcell_INITFILENAME
  end function

  subroutine InstallerInfo_jsetstatic_INITFILENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InstallerInfo_jset_INITFILENAME = .true.
    InstallerInfo_jcell_INITFILENAME = jvalue
  end subroutine

  function InstallerInfo_jstatic_PACKAGE() result(jresult)
    character(len=:), allocatable :: jresult
    class(PATH_GLOBALS), pointer :: jtemp1
    if (.not. InstallerInfo_jset_PACKAGE) then
      InstallerInfo_jset_PACKAGE = .true.
      jtemp1 => PATH_GLOBALS_jm_getInstance_0()
    InstallerInfo_jcell_PACKAGE = jtemp1%f_INIT_PATH
    end if
    jresult = InstallerInfo_jcell_PACKAGE
  end function

  subroutine InstallerInfo_jsetstatic_PACKAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    InstallerInfo_jset_PACKAGE = .true.
    InstallerInfo_jcell_PACKAGE = jvalue
  end subroutine

  function InstallerInfo_jstatic_userName() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp2
    if (.not. InstallerInfo_jset_userName) then
      InstallerInfo_jset_userName = .true.
      jtemp2 => StringUtil_jm_getInstance_0()
    InstallerInfo_jcell_userName = jtemp2%f_EMPTY_STRING
    end if
    jresult = InstallerInfo_jcell_userName
  end function

  subroutine InstallerInfo_jsetstatic_userName(jvalue)
    character(len=*), intent(in) :: jvalue
    InstallerInfo_jset_userName = .true.
    InstallerInfo_jcell_userName = jvalue
  end subroutine

  function InstallerInfo_jstatic_password() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp3
    if (.not. InstallerInfo_jset_password) then
      InstallerInfo_jset_password = .true.
      jtemp3 => StringUtil_jm_getInstance_0()
    InstallerInfo_jcell_password = jtemp3%f_EMPTY_STRING
    end if
    jresult = InstallerInfo_jcell_password
  end function

  subroutine InstallerInfo_jsetstatic_password(jvalue)
    character(len=*), intent(in) :: jvalue
    InstallerInfo_jset_password = .true.
    InstallerInfo_jcell_password = jvalue
  end subroutine

  function InstallerInfo_jstatic_hasRead() result(jresult)
    logical :: jresult
    if (.not. InstallerInfo_jset_hasRead) then
      InstallerInfo_jset_hasRead = .true.
      InstallerInfo_jcell_hasRead = .false.
    end if
    jresult = InstallerInfo_jcell_hasRead
  end function

  subroutine InstallerInfo_jsetstatic_hasRead(jvalue)
    logical, value :: jvalue
    InstallerInfo_jset_hasRead = .true.
    InstallerInfo_jcell_hasRead = jvalue
  end subroutine

  recursive function InstallerInfo_jnew_0() result(this)
    class(InstallerInfo), pointer :: this
    allocate(this)
    this%jclass = 'InstallerInfo'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine InstallerInfo_jm_write_0(this)
    class(InstallerInfo), target :: this
    class(AbPath), pointer :: j_FILEABPATH
    class(AbFile), pointer :: j_newFile
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    integer(4), allocatable :: j_cryptedUserName(:)
    integer(4), allocatable :: j_cryptedPassword(:)
    class(DataOutputStreamFactory), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(WeakCrypt), pointer :: jtemp6
    character(len=:), allocatable :: jtemp7
    class(WeakCrypt), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_FILEABPATH => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // InstallerInfo_jstatic_PACKAGE()), InstallerInfo_jstatic_INITFILENAME())
        continue ! try
            j_newFile => AbFile_jm_createAbFileFromAbPath_1(j_FILEABPATH)
            jdiscardBoolean = j_newFile%jm_createNewFile_0()
            jtemp4 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp4%jm_getInstanceForAbFile_1(j_newFile)
            jtemp6 => WeakCrypt_jnew_1(1)
            jtemp5 = jtemp6%jm_encrypt_1(this%jm_getUserName_0())
            j_cryptedUserName = JR_getBytes(jtemp5)
            jtemp8 => WeakCrypt_jnew_1(2)
            jtemp7 = jtemp8%jm_encrypt_1(this%jm_getPassword_0())
            j_cryptedPassword = JR_getBytes(jtemp7)
            call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedUserName))
            call j_dataOutputStream%jm_writeUTF_1(DatabaseEncoder_jm_encode_1(j_cryptedPassword))
            call InstallerInfo_jsetstatic_hasRead(.false.)
  end subroutine

  recursive subroutine InstallerInfo_jm_read_0(this)
    class(InstallerInfo), target :: this
    class(AbPath), pointer :: j_FILEABPATH
    class(AbFile), pointer :: j_file
    class(AbFileLocalInputStream), pointer :: j_iFile
    class(AbDataInputStream), pointer :: j_iData
    character(len=:), allocatable :: j_decryptedUserName
    character(len=:), allocatable :: j_decryptedPassword
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(WeakCrypt), pointer :: jtemp11
    class(WeakCrypt), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_FILEABPATH => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // InstallerInfo_jstatic_PACKAGE()), InstallerInfo_jstatic_INITFILENAME())
        continue ! try
            j_file => AbFile_jm_createAbFileFromAbPath_1(j_FILEABPATH)
            if (j_file%jm_isFile_0()) then
                j_iFile => AbFileLocalInputStream_jnew_1(j_file)
                j_iData => AbDataInputStream_jnew_1(j_iFile)
                j_decryptedUserName = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                j_decryptedPassword = DatabaseEncoder_jm_decode_1(j_iData%jm_readUTF_0())
                jtemp11 => WeakCrypt_jnew_1(1)
                call this%jm_setUserName_1(jtemp11%jm_decrypt_1(j_decryptedUserName))
                jtemp12 => WeakCrypt_jnew_1(2)
                call this%jm_setPassword_1(jtemp12%jm_decrypt_1(j_decryptedPassword))
            else
                associate (jstatic_N73603 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73603%jm_contains_1(jtemp10%f_PRELOADER)) then
                    call this%f_logUtil%jm_putF_3(('Not a File - Failed Loading: ' // j_FILEABPATH%jm_toString_0()), this, 'read')
                end if
                end associate
            end if
  end subroutine

  recursive subroutine InstallerInfo_jm_setHasRead_1(j_value)
    logical, value :: j_value
        call InstallerInfo_jsetstatic_hasRead(j_value)
  end subroutine

  recursive subroutine InstallerInfo_jm_setUserName_1(this, j_userName)
    class(InstallerInfo), target :: this
    character(len=*), intent(in) :: j_userName
        call InstallerInfo_jsetstatic_userName(j_userName)
  end subroutine

  recursive subroutine InstallerInfo_jm_setPassword_1(this, j_password)
    class(InstallerInfo), target :: this
    character(len=*), intent(in) :: j_password
        call InstallerInfo_jsetstatic_password(j_password)
  end subroutine

  recursive subroutine InstallerInfo_jm_updateIfNeeded_0(this)
    class(InstallerInfo), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp14
    logical :: jsc_N74576
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. InstallerInfo_jstatic_hasRead())) then
            call InstallerInfo_jsetstatic_hasRead(.true.)
            call this%jm_read_0()
            jsc_N74576 = .false.
            if (.not. jsc_N74576) then
                jsc_N74576 = .false.
            end if
            if (jsc_N74576) then
                associate (jstatic_N74644 => LogConfigTypes_jstatic_LOGGING())
                jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74644%jm_contains_1(jtemp14%f_PRELOADER)) then
                    call this%f_logUtil%jm_putF_3('Failed', this, 'updateIfNeeded')
                end if
                end associate
            end if
        end if
  end subroutine

  recursive function InstallerInfo_jm_getUserName_0(this) result(jresult)
    class(InstallerInfo), target :: this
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
        jresult = InstallerInfo_jstatic_userName()
        return
  end function

  recursive function InstallerInfo_jm_getPassword_0(this) result(jresult)
    class(InstallerInfo), target :: this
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
        jresult = InstallerInfo_jstatic_password()
        return
  end function

  recursive function InstallerInfo_jm_isValid_2(this, j_userName, j_password) result(jresult)
    class(InstallerInfo), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    logical :: jresult
    logical :: jsc_N74949
    logical :: jsc_N74957
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jsc_N74957 = .true.
        if (jsc_N74957) then
            jsc_N74957 = (JR_compareTo(InstallerInfo_jstatic_userName(), j_userName) == 0)
        end if
        jsc_N74949 = (jsc_N74957 .and. .true.)
        if (jsc_N74949) then
            jsc_N74949 = (JR_compareTo(InstallerInfo_jstatic_password(), j_password) == 0)
        end if
        if (jsc_N74949) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module InstallerInfo_m

