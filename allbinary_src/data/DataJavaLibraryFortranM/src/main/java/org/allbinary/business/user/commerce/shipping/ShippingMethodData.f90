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
! package org.allbinary.business.user.commerce.shipping
module ShippingMethodData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ShippingMethodData
  end type

  character(len=:), allocatable, save :: ShippingMethodData_jcell_DESCRIPTION
  logical, save :: ShippingMethodData_jset_DESCRIPTION = .false.
  character(len=:), allocatable, save :: ShippingMethodData_jcell_DEFAULT
  logical, save :: ShippingMethodData_jset_DEFAULT = .false.
  character(len=:), allocatable, save :: ShippingMethodData_jcell_NAME
  logical, save :: ShippingMethodData_jset_NAME = .false.
  character(len=:), allocatable, save :: ShippingMethodData_jcell_GROUP
  logical, save :: ShippingMethodData_jset_GROUP = .false.
  character(len=:), allocatable, save :: ShippingMethodData_jcell_COST
  logical, save :: ShippingMethodData_jset_COST = .false.

contains

  function ShippingMethodData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethodData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethodData)
      jresult => object
    end select
  end function

  function ShippingMethodData_jstatic_DESCRIPTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodData_jset_DESCRIPTION) then
      ShippingMethodData_jset_DESCRIPTION = .true.
      ShippingMethodData_jcell_DESCRIPTION = 'SHIPPINGMETHOD_DESCRIPTION'
    end if
    jresult = ShippingMethodData_jcell_DESCRIPTION
  end function

  subroutine ShippingMethodData_jsetstatic_DESCRIPTION(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodData_jset_DESCRIPTION = .true.
    ShippingMethodData_jcell_DESCRIPTION = jvalue
  end subroutine

  function ShippingMethodData_jstatic_DEFAULT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodData_jset_DEFAULT) then
      ShippingMethodData_jset_DEFAULT = .true.
      ShippingMethodData_jcell_DEFAULT = 'SHIPPINGMETHOD_DEFAULT'
    end if
    jresult = ShippingMethodData_jcell_DEFAULT
  end function

  subroutine ShippingMethodData_jsetstatic_DEFAULT(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodData_jset_DEFAULT = .true.
    ShippingMethodData_jcell_DEFAULT = jvalue
  end subroutine

  function ShippingMethodData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodData_jset_NAME) then
      ShippingMethodData_jset_NAME = .true.
      ShippingMethodData_jcell_NAME = 'SHIPPINGMETHOD_NAME'
    end if
    jresult = ShippingMethodData_jcell_NAME
  end function

  subroutine ShippingMethodData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodData_jset_NAME = .true.
    ShippingMethodData_jcell_NAME = jvalue
  end subroutine

  function ShippingMethodData_jstatic_GROUP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodData_jset_GROUP) then
      ShippingMethodData_jset_GROUP = .true.
      ShippingMethodData_jcell_GROUP = 'SHIPPINGMETHOD_GROUP'
    end if
    jresult = ShippingMethodData_jcell_GROUP
  end function

  subroutine ShippingMethodData_jsetstatic_GROUP(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodData_jset_GROUP = .true.
    ShippingMethodData_jcell_GROUP = jvalue
  end subroutine

  function ShippingMethodData_jstatic_COST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodData_jset_COST) then
      ShippingMethodData_jset_COST = .true.
      ShippingMethodData_jcell_COST = 'SHIPPINGMETHOD_COST'
    end if
    jresult = ShippingMethodData_jcell_COST
  end function

  subroutine ShippingMethodData_jsetstatic_COST(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodData_jset_COST = .true.
    ShippingMethodData_jcell_COST = jvalue
  end subroutine

  recursive function ShippingMethodData_jnew_0() result(this)
    class(ShippingMethodData), pointer :: this
    allocate(this)
    this%jclass = 'ShippingMethodData'
        continue
  end function
end module ShippingMethodData_m

