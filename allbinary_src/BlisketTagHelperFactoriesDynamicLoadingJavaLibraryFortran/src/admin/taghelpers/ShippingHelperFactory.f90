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
module ShippingHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: ShippingHelperFactory
  contains
    procedure :: jm_getInstance_2 => ShippingHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: ShippingHelperFactory_jcell_CLASSNAME
  logical, save :: ShippingHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: ShippingHelperFactory_jcell_FACTORYNAME
  logical, save :: ShippingHelperFactory_jset_FACTORYNAME = .false.

contains

  function ShippingHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingHelperFactory)
      jresult => object
    end select
  end function

  function ShippingHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingHelperFactory_jset_CLASSNAME) then
      ShippingHelperFactory_jset_CLASSNAME = .true.
      ShippingHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.ShippingHelper'
    end if
    jresult = ShippingHelperFactory_jcell_CLASSNAME
  end function

  subroutine ShippingHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingHelperFactory_jset_CLASSNAME = .true.
    ShippingHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function ShippingHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingHelperFactory_jset_FACTORYNAME) then
      ShippingHelperFactory_jset_FACTORYNAME = .true.
      ShippingHelperFactory_jcell_FACTORYNAME = 'ShippingHelperFactory'
    end if
    jresult = ShippingHelperFactory_jcell_FACTORYNAME
  end function

  subroutine ShippingHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingHelperFactory_jset_FACTORYNAME = .true.
    ShippingHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function ShippingHelperFactory_jnew_0() result(this)
    class(ShippingHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'ShippingHelperFactory'
        continue
  end function

  recursive function ShippingHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(ShippingHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(ShippingHelperFactory_jstatic_FACTORYNAME(), ShippingHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module ShippingHelperFactory_m

