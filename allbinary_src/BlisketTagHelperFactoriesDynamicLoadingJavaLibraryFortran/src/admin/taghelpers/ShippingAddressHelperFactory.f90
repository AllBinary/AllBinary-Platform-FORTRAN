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
! package admin.taghelpers
module ShippingAddressHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: ShippingAddressHelperFactory
  contains
    procedure :: jm_getInstance_2 => ShippingAddressHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: ShippingAddressHelperFactory_jcell_CLASSNAME
  logical, save :: ShippingAddressHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: ShippingAddressHelperFactory_jcell_FACTORYNAME
  logical, save :: ShippingAddressHelperFactory_jset_FACTORYNAME = .false.

contains

  function ShippingAddressHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressHelperFactory)
      jresult => object
    end select
  end function

  function ShippingAddressHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressHelperFactory_jset_CLASSNAME) then
      ShippingAddressHelperFactory_jset_CLASSNAME = .true.
      ShippingAddressHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.ShippingAddressHelper'
    end if
    jresult = ShippingAddressHelperFactory_jcell_CLASSNAME
  end function

  subroutine ShippingAddressHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressHelperFactory_jset_CLASSNAME = .true.
    ShippingAddressHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function ShippingAddressHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressHelperFactory_jset_FACTORYNAME) then
      ShippingAddressHelperFactory_jset_FACTORYNAME = .true.
      ShippingAddressHelperFactory_jcell_FACTORYNAME = 'ShippingAddressHelperFactory'
    end if
    jresult = ShippingAddressHelperFactory_jcell_FACTORYNAME
  end function

  subroutine ShippingAddressHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressHelperFactory_jset_FACTORYNAME = .true.
    ShippingAddressHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function ShippingAddressHelperFactory_jnew_0() result(this)
    class(ShippingAddressHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'ShippingAddressHelperFactory'
        continue
  end function

  recursive function ShippingAddressHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(ShippingAddressHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(ShippingAddressHelperFactory_jstatic_FACTORYNAME(), ShippingAddressHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module ShippingAddressHelperFactory_m

