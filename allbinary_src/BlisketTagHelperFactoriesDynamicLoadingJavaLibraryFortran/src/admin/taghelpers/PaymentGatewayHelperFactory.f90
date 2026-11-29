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
module PaymentGatewayHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PaymentGatewayHelperFactory
  contains
    procedure :: jm_getInstance_2 => PaymentGatewayHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PaymentGatewayHelperFactory_jcell_CLASSNAME
  logical, save :: PaymentGatewayHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PaymentGatewayHelperFactory_jcell_FACTORYNAME
  logical, save :: PaymentGatewayHelperFactory_jset_FACTORYNAME = .false.

contains

  function PaymentGatewayHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayHelperFactory)
      jresult => object
    end select
  end function

  function PaymentGatewayHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayHelperFactory_jset_CLASSNAME) then
      PaymentGatewayHelperFactory_jset_CLASSNAME = .true.
      PaymentGatewayHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PaymentGatewayHelper'
    end if
    jresult = PaymentGatewayHelperFactory_jcell_CLASSNAME
  end function

  subroutine PaymentGatewayHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayHelperFactory_jset_CLASSNAME = .true.
    PaymentGatewayHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PaymentGatewayHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentGatewayHelperFactory_jset_FACTORYNAME) then
      PaymentGatewayHelperFactory_jset_FACTORYNAME = .true.
      PaymentGatewayHelperFactory_jcell_FACTORYNAME = 'PaymentGatewayFactory'
    end if
    jresult = PaymentGatewayHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PaymentGatewayHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentGatewayHelperFactory_jset_FACTORYNAME = .true.
    PaymentGatewayHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PaymentGatewayHelperFactory_jnew_0() result(this)
    class(PaymentGatewayHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayHelperFactory'
        continue
  end function

  recursive function PaymentGatewayHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentGatewayHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PaymentGatewayHelperFactory_jstatic_FACTORYNAME(), PaymentGatewayHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PaymentGatewayHelperFactory_m

