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
module PaymentTransactionResultHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PaymentTransactionResultHelperFactory
  contains
    procedure :: jm_getInstance_2 => PaymentTransactionResultHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PaymentTransactionResultHelperFactory_jcell_CLASSNAME
  logical, save :: PaymentTransactionResultHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PaymentTransactionResultHelperFactory_jcell_FACTORYNAME
  logical, save :: PaymentTransactionResultHelperFactory_jset_FACTORYNAME = .false.

contains

  function PaymentTransactionResultHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionResultHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionResultHelperFactory)
      jresult => object
    end select
  end function

  function PaymentTransactionResultHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentTransactionResultHelperFactory_jset_CLASSNAME) then
      PaymentTransactionResultHelperFactory_jset_CLASSNAME = .true.
      PaymentTransactionResultHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PaymentTransactionResultHelper'
    end if
    jresult = PaymentTransactionResultHelperFactory_jcell_CLASSNAME
  end function

  subroutine PaymentTransactionResultHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentTransactionResultHelperFactory_jset_CLASSNAME = .true.
    PaymentTransactionResultHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PaymentTransactionResultHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentTransactionResultHelperFactory_jset_FACTORYNAME) then
      PaymentTransactionResultHelperFactory_jset_FACTORYNAME = .true.
      PaymentTransactionResultHelperFactory_jcell_FACTORYNAME = 'PaymentTransactionResultFactory'
    end if
    jresult = PaymentTransactionResultHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PaymentTransactionResultHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentTransactionResultHelperFactory_jset_FACTORYNAME = .true.
    PaymentTransactionResultHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PaymentTransactionResultHelperFactory_jnew_0() result(this)
    class(PaymentTransactionResultHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionResultHelperFactory'
        continue
  end function

  recursive function PaymentTransactionResultHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentTransactionResultHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PaymentTransactionResultHelperFactory_jstatic_FACTORYNAME(), PaymentTransactionResultHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PaymentTransactionResultHelperFactory_m

