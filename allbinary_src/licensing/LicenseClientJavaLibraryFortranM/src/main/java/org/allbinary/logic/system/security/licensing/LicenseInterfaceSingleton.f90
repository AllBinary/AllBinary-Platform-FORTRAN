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
module LicenseInterfaceSingleton_m
  use JR_m
  use AbeNoLicense_m
  use AbeLicenseInterface_m
  implicit none

  type, extends(JObject) :: LicenseInterfaceSingleton
  end type

  class(AbeLicenseInterface), pointer, save :: LicenseInterfaceSingleton_jcell_licenseInterface => null()
  logical, save :: LicenseInterfaceSingleton_jset_licenseInterface = .false.

contains

  function LicenseInterfaceSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseInterfaceSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseInterfaceSingleton)
      jresult => object
    end select
  end function

  function LicenseInterfaceSingleton_jstatic_licenseInterface() result(jresult)
    class(AbeLicenseInterface), pointer :: jresult
    if (.not. LicenseInterfaceSingleton_jset_licenseInterface) then
      LicenseInterfaceSingleton_jset_licenseInterface = .true.
      LicenseInterfaceSingleton_jcell_licenseInterface => AbeNoLicense_jm_getInstance_0()
    end if
    jresult => LicenseInterfaceSingleton_jcell_licenseInterface
  end function

  subroutine LicenseInterfaceSingleton_jsetstatic_licenseInterface(jvalue)
    class(AbeLicenseInterface), target, optional :: jvalue
    LicenseInterfaceSingleton_jset_licenseInterface = .true.
    if (present(jvalue)) then
      LicenseInterfaceSingleton_jcell_licenseInterface => jvalue
    else
      LicenseInterfaceSingleton_jcell_licenseInterface => null()
    end if
  end subroutine

  function LicenseInterfaceSingleton_jnew_0() result(this)
    class(LicenseInterfaceSingleton), pointer :: this
    allocate(this)
    this%jclass = 'LicenseInterfaceSingleton'
  end function

  recursive function LicenseInterfaceSingleton_jm_getInstance_0() result(jresult)
    class(AbeLicenseInterface), pointer :: jresult
        jresult => LicenseInterfaceSingleton_jstatic_licenseInterface()
        return
  end function

  recursive subroutine LicenseInterfaceSingleton_jm_init_1(j_licenseInterface)
    class(AbeLicenseInterface), target, optional :: j_licenseInterface
        if (present(j_licenseInterface)) then
            call LicenseInterfaceSingleton_jsetstatic_licenseInterface(j_licenseInterface)
        end if
  end subroutine
end module LicenseInterfaceSingleton_m

