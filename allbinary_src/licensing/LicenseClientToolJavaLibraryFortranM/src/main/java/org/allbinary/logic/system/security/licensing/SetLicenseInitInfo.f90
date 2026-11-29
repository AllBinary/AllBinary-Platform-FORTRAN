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
! package org.allbinary.logic.system.security.licensing
module SetLicenseInitInfo_m
  use JR_m
  use BufferedReader_m
  use InputStreamReader_m
  use LicenseInitInfo_m
  use LicenseInitInfoUtil_m
  use FileFactory_m
  use PATH_GLOBALS_m
  use File_m
  use FileReader_m
  use LineNumberReader_m
  use BasicArrayList_m
  use System_m
  use BasicArrayListD_m
  use PrintLicenseInitInfo_m
  implicit none

  type, extends(JObject) :: SetLicenseInitInfo
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_getLicenseInitInfo_0 => SetLicenseInitInfo_jm_getLicenseInitInfo_0
    procedure :: jm_createNewLicenseInitInfo_1 => SetLicenseInitInfo_jm_createNewLicenseInitInfo_1
  end type

  class(BufferedReader), pointer, save :: SetLicenseInitInfo_jcell_stdinput => null()
  logical, save :: SetLicenseInitInfo_jset_stdinput = .false.

contains

  function SetLicenseInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SetLicenseInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SetLicenseInitInfo)
      jresult => object
    end select
  end function

  function SetLicenseInitInfo_jstatic_stdinput() result(jresult)
    class(BufferedReader), pointer :: jresult
    if (.not. SetLicenseInitInfo_jset_stdinput) then
      SetLicenseInitInfo_jset_stdinput = .true.
      SetLicenseInitInfo_jcell_stdinput => BufferedReader_jnew_1(InputStreamReader_jnew_1(System_jstatic_in()))
    end if
    jresult => SetLicenseInitInfo_jcell_stdinput
  end function

  subroutine SetLicenseInitInfo_jsetstatic_stdinput(jvalue)
    class(BufferedReader), target, optional :: jvalue
    SetLicenseInitInfo_jset_stdinput = .true.
    if (present(jvalue)) then
      SetLicenseInitInfo_jcell_stdinput => jvalue
    else
      SetLicenseInitInfo_jcell_stdinput => null()
    end if
  end subroutine

  recursive function SetLicenseInitInfo_jnew_1(j_options) result(this)
    type(JString) :: j_options(:)
    class(SetLicenseInitInfo), pointer :: this
    integer(4) :: j_index
    class(LicenseInitInfoUtil), pointer :: jtemp1
    class(PATH_GLOBALS), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SetLicenseInitInfo'
    this%f_vector => BasicArrayListD_jnew_0()
        jtemp2 => PATH_GLOBALS_jm_getInstance_0()
        jtemp1 => LicenseInitInfoUtil_jm_getInstance_0()
        call jtemp1%jm_setFilePath_1((PrintLicenseInitInfo_jstatic_PATH() // jtemp2%f_INIT_PATH))
        j_index = 1
        do while ((j_index < size(j_options, 1)))
            jdiscardBoolean = this%f_vector%jm_add_1(JR_boxString(j_options((j_index) + 1)%v))
            j_index = j_index + 1
        end do
  end function

  recursive function SetLicenseInitInfo_jm_getLicenseInitInfo_0(this) result(jresult)
    class(SetLicenseInitInfo), target :: this
    class(LicenseInitInfo), pointer :: jresult
    class(LicenseInitInfoUtil), pointer :: j_licenseInitInfoUtil
    class(FileFactory), pointer :: jtemp3
        j_licenseInitInfoUtil => LicenseInitInfoUtil_jm_getInstance_0()
        jtemp3 => FileFactory_jm_getInstance_0()
        if (jtemp3%jm_isFile_1(j_licenseInitInfoUtil%f_INITFILENAME)) then
            jresult => j_licenseInitInfoUtil%jm_read_0()
            return
        else
            jresult => LicenseInitInfo_jnew_0()
            return
        end if
  end function

  recursive subroutine SetLicenseInitInfo_jm_createNewLicenseInitInfo_1(this, j_licenceServerVector)
    class(SetLicenseInitInfo), target :: this
    class(BasicArrayList), target, optional :: j_licenceServerVector
    class(LicenseInitInfo), pointer :: j_licenseInitInfo
    class(File), pointer :: j_file
    class(FileReader), pointer :: j_reader
    class(LineNumberReader), pointer :: j_lineNumberReader
    class(LicenseInitInfoUtil), pointer :: jtemp4
    class(LicenseInitInfoUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. present(j_licenceServerVector))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_licenseInitInfo => this%jm_getLicenseInitInfo_0()
            call JR_println('License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php')
            call j_licenseInitInfo%jm_clearServers_0()
            j_file => File_jnew_1((PrintLicenseInitInfo_jstatic_PATH() // 'licenseservers.txt'))
            j_reader => FileReader_jnew_1(j_file)
            j_lineNumberReader => LineNumberReader_jnew_1(j_reader)
            do while (j_lineNumberReader%jm_ready_0())
                call j_licenseInitInfo%jm_addServer_1(j_lineNumberReader%jm_readLine_0())
            end do
            jtemp4 => LicenseInitInfoUtil_jm_getInstance_0()
            call jtemp4%jm_write_1(j_licenseInitInfo)
            jtemp5 => LicenseInitInfoUtil_jm_getInstance_0()
            jdiscardRef => jtemp5%jm_read_0()
  end subroutine

  recursive subroutine SetLicenseInitInfo_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(SetLicenseInitInfo), pointer :: j_initInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_initInfo => SetLicenseInitInfo_jnew_1(j_args)
        call j_initInfo%jm_createNewLicenseInitInfo_1(BasicArrayListD_jnew_0())
  end subroutine
end module SetLicenseInitInfo_m

