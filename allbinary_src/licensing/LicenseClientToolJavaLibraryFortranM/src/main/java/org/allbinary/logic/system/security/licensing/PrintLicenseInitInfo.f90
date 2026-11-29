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
module PrintLicenseInitInfo_m
  use JR_m
  use LicenseInitInfo_m
  use LicenseInitInfoUtil_m
  use FileFactory_m
  use PATH_GLOBALS_m
  use BasicArrayList_m
  use System_m
  implicit none

  type, extends(JObject) :: PrintLicenseInitInfo
  contains
    procedure :: jm_getLicenseInitInfo_0 => PrintLicenseInitInfo_jm_getLicenseInitInfo_0
    procedure :: jm_printInitInfo_0 => PrintLicenseInitInfo_jm_printInitInfo_0
  end type

  character(len=:), allocatable, save :: PrintLicenseInitInfo_jcell_PATH
  logical, save :: PrintLicenseInitInfo_jset_PATH = .false.

contains

  function PrintLicenseInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PrintLicenseInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PrintLicenseInitInfo)
      jresult => object
    end select
  end function

  function PrintLicenseInitInfo_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PrintLicenseInitInfo_jset_PATH) then
      PrintLicenseInitInfo_jset_PATH = .true.
      PrintLicenseInitInfo_jcell_PATH = JR_unescape('G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\')
    end if
    jresult = PrintLicenseInitInfo_jcell_PATH
  end function

  subroutine PrintLicenseInitInfo_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    PrintLicenseInitInfo_jset_PATH = .true.
    PrintLicenseInitInfo_jcell_PATH = jvalue
  end subroutine

  recursive function PrintLicenseInitInfo_jnew_1(j_options) result(this)
    type(JString) :: j_options(:)
    class(PrintLicenseInitInfo), pointer :: this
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
    this%jclass = 'PrintLicenseInitInfo'
        jtemp2 => PATH_GLOBALS_jm_getInstance_0()
        jtemp1 => LicenseInitInfoUtil_jm_getInstance_0()
        call jtemp1%jm_setFilePath_1((PrintLicenseInitInfo_jstatic_PATH() // jtemp2%f_INIT_PATH))
  end function

  recursive function PrintLicenseInitInfo_jm_getLicenseInitInfo_0(this) result(jresult)
    class(PrintLicenseInitInfo), target :: this
    class(LicenseInitInfo), pointer :: jresult
    class(LicenseInitInfoUtil), pointer :: j_licenseInitInfoUtil
    class(FileFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_licenseInitInfoUtil => LicenseInitInfoUtil_jm_getInstance_0()
        jtemp3 => FileFactory_jm_getInstance_0()
        if (jtemp3%jm_isFile_1(j_licenseInitInfoUtil%jm_getFilePath_0())) then
            jresult => j_licenseInitInfoUtil%jm_read_0()
            return
        else
            call JR_println(('No Licence File at: ' // j_licenseInitInfoUtil%jm_getFilePath_0()))
            jresult => LicenseInitInfo_jnew_0()
            return
        end if
  end function

  recursive subroutine PrintLicenseInitInfo_jm_printInitInfo_0(this)
    class(PrintLicenseInitInfo), target :: this
    class(LicenseInitInfo), pointer :: j_licenseInitInfo
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_licenseInitInfo => this%jm_getLicenseInitInfo_0()
            call JR_println(('License ID: ' // j_licenseInitInfo%jm_getLicenseId_0()))
            j_list => j_licenseInitInfo%jm_getServerList_0()
            j_size = j_list%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                call JR_println(('Lic Serv: ' // j_list%jm_get_1(j_index)))
                j_index = j_index + 1
            end do
  end subroutine

  recursive subroutine PrintLicenseInitInfo_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(PrintLicenseInitInfo), pointer :: j_initInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_initInfo => PrintLicenseInitInfo_jnew_1(j_args)
        call j_initInfo%jm_printInitInfo_0()
  end subroutine
end module PrintLicenseInitInfo_m

