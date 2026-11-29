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
module LicenseTypeFactory_m
  use JR_m
  use CommonStrings_m
  use LicenseType_m
  use String_m
  implicit none

  type, extends(JObject) :: LicenseTypeFactory
    class(LicenseType), pointer :: f_UNKNOWN => null()
    class(LicenseType), pointer :: f_DEMO => null()
    class(LicenseType), pointer :: f_NORMAL => null()
  contains
    procedure :: jm_getInstance_1 => LicenseTypeFactory_jm_getInstance_1
  end type

  class(LicenseTypeFactory), pointer, save :: LicenseTypeFactory_jcell_instance => null()
  logical, save :: LicenseTypeFactory_jset_instance = .false.

contains

  function LicenseTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseTypeFactory)
      jresult => object
    end select
  end function

  function LicenseTypeFactory_jstatic_instance() result(jresult)
    class(LicenseTypeFactory), pointer :: jresult
    if (.not. LicenseTypeFactory_jset_instance) then
      LicenseTypeFactory_jset_instance = .true.
      LicenseTypeFactory_jcell_instance => LicenseTypeFactory_jnew_0()
    end if
    jresult => LicenseTypeFactory_jcell_instance
  end function

  subroutine LicenseTypeFactory_jsetstatic_instance(jvalue)
    class(LicenseTypeFactory), target, optional :: jvalue
    LicenseTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      LicenseTypeFactory_jcell_instance => jvalue
    else
      LicenseTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function LicenseTypeFactory_jnew_0() result(this)
    class(LicenseTypeFactory), pointer :: this
    class(CommonStrings), pointer :: jtemp1
    allocate(this)
    this%jclass = 'LicenseTypeFactory'
    jtemp1 => CommonStrings_jm_getInstance_0()
    this%f_UNKNOWN => LicenseType_jnew_1(jtemp1%f_UNKNOWN)
    this%f_DEMO => LicenseType_jnew_1('Demo')
    this%f_NORMAL => LicenseType_jnew_1('Normal')
  end function

  recursive function LicenseTypeFactory_jm_getInstance_0() result(jresult)
    class(LicenseTypeFactory), pointer :: jresult
        jresult => LicenseTypeFactory_jstatic_instance()
        return
  end function

  recursive function LicenseTypeFactory_jm_getInstance_1(this, j_name) result(jresult)
    class(LicenseTypeFactory), target :: this
    character(len=*), intent(in) :: j_name
    class(LicenseType), pointer :: jresult
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
        jtemp2 = this%f_DEMO%jm_getName_0()
        if ((JR_compareTo(jtemp2, j_name) == 0)) then
            jresult => this%f_DEMO
            return
        else
            jtemp3 = this%f_NORMAL%jm_getName_0()
        if ((JR_compareTo(jtemp3, j_name) == 0)) then
            jresult => this%f_NORMAL
            return
        end if
        end if
        jresult => this%f_UNKNOWN
        return
  end function
end module LicenseTypeFactory_m

