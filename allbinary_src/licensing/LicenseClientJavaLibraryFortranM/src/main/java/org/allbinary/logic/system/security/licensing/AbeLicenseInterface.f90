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
module AbeLicenseInterface_m
  use JR_m
  use BasicArrayList_m
  use LicenseType_m
  implicit none

  type, extends(JObject) :: AbeLicenseInterface
  contains
    procedure :: jm_hasKey_0 => AbeLicenseInterface_jm_hasKey_0
    procedure :: jm_getKey_1 => AbeLicenseInterface_jm_getKey_1
    procedure :: jm_getLicenseId_0 => AbeLicenseInterface_jm_getLicenseId_0
    procedure :: jm_getServers_0 => AbeLicenseInterface_jm_getServers_0
    procedure :: jm_getSpecial_0 => AbeLicenseInterface_jm_getSpecial_0
    procedure :: jm_getLicenseType_0 => AbeLicenseInterface_jm_getLicenseType_0
    procedure :: jm_isValid_0 => AbeLicenseInterface_jm_isValid_0
    procedure :: jm_toString_0 => AbeLicenseInterface_jm_toString_0
  end type


contains

  function AbeLicenseInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeLicenseInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeLicenseInterface)
      jresult => object
    end select
  end function

  function AbeLicenseInterface_jnew_0() result(this)
    class(AbeLicenseInterface), pointer :: this
    allocate(this)
    this%jclass = 'AbeLicenseInterface'
  end function

  recursive function AbeLicenseInterface_jm_hasKey_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.hasKey'
  end function

  recursive function AbeLicenseInterface_jm_getKey_1(this, j_keyName) result(jresult)
    class(AbeLicenseInterface), target :: this
    character(len=*), intent(in) :: j_keyName
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.getKey'
  end function

  recursive function AbeLicenseInterface_jm_getLicenseId_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.getLicenseId'
  end function

  recursive function AbeLicenseInterface_jm_getServers_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.getServers'
  end function

  recursive function AbeLicenseInterface_jm_getSpecial_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.getSpecial'
  end function

  recursive function AbeLicenseInterface_jm_getLicenseType_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    class(LicenseType), pointer :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.getLicenseType'
  end function

  recursive function AbeLicenseInterface_jm_isValid_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.isValid'
  end function

  recursive function AbeLicenseInterface_jm_toString_0(this) result(jresult)
    class(AbeLicenseInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AbeLicenseInterface.toString'
  end function
end module AbeLicenseInterface_m

