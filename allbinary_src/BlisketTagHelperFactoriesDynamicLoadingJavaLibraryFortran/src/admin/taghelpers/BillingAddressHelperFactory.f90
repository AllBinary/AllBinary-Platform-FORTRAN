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
module BillingAddressHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BillingAddressHelperFactory
  contains
    procedure :: jm_getInstance_2 => BillingAddressHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BillingAddressHelperFactory_jcell_CLASSNAME
  logical, save :: BillingAddressHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BillingAddressHelperFactory_jcell_FACTORYNAME
  logical, save :: BillingAddressHelperFactory_jset_FACTORYNAME = .false.

contains

  function BillingAddressHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressHelperFactory)
      jresult => object
    end select
  end function

  function BillingAddressHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressHelperFactory_jset_CLASSNAME) then
      BillingAddressHelperFactory_jset_CLASSNAME = .true.
      BillingAddressHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BillingAddressHelper'
    end if
    jresult = BillingAddressHelperFactory_jcell_CLASSNAME
  end function

  subroutine BillingAddressHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressHelperFactory_jset_CLASSNAME = .true.
    BillingAddressHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BillingAddressHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressHelperFactory_jset_FACTORYNAME) then
      BillingAddressHelperFactory_jset_FACTORYNAME = .true.
      BillingAddressHelperFactory_jcell_FACTORYNAME = 'BillingAddressHelperFactory'
    end if
    jresult = BillingAddressHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BillingAddressHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressHelperFactory_jset_FACTORYNAME = .true.
    BillingAddressHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BillingAddressHelperFactory_jnew_0() result(this)
    class(BillingAddressHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BillingAddressHelperFactory'
        continue
  end function

  recursive function BillingAddressHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BillingAddressHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BillingAddressHelperFactory_jstatic_FACTORYNAME(), BillingAddressHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BillingAddressHelperFactory_m

