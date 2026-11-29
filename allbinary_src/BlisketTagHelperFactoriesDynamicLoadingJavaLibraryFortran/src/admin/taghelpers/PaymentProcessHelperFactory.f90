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
module PaymentProcessHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PaymentProcessHelperFactory
  contains
    procedure :: jm_getInstance_2 => PaymentProcessHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PaymentProcessHelperFactory_jcell_CLASSNAME
  logical, save :: PaymentProcessHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PaymentProcessHelperFactory_jcell_FACTORYNAME
  logical, save :: PaymentProcessHelperFactory_jset_FACTORYNAME = .false.

contains

  function PaymentProcessHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessHelperFactory)
      jresult => object
    end select
  end function

  function PaymentProcessHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentProcessHelperFactory_jset_CLASSNAME) then
      PaymentProcessHelperFactory_jset_CLASSNAME = .true.
      PaymentProcessHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PaymentProcessHelper'
    end if
    jresult = PaymentProcessHelperFactory_jcell_CLASSNAME
  end function

  subroutine PaymentProcessHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentProcessHelperFactory_jset_CLASSNAME = .true.
    PaymentProcessHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PaymentProcessHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentProcessHelperFactory_jset_FACTORYNAME) then
      PaymentProcessHelperFactory_jset_FACTORYNAME = .true.
      PaymentProcessHelperFactory_jcell_FACTORYNAME = 'PaymentProcessFactory'
    end if
    jresult = PaymentProcessHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PaymentProcessHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentProcessHelperFactory_jset_FACTORYNAME = .true.
    PaymentProcessHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PaymentProcessHelperFactory_jnew_0() result(this)
    class(PaymentProcessHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessHelperFactory'
        continue
  end function

  recursive function PaymentProcessHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentProcessHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PaymentProcessHelperFactory_jstatic_FACTORYNAME(), PaymentProcessHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PaymentProcessHelperFactory_m

