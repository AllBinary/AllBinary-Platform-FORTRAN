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
module PaymentTransactionHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PaymentTransactionHelperFactory
  contains
    procedure :: jm_getInstance_2 => PaymentTransactionHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PaymentTransactionHelperFactory_jcell_CLASSNAME
  logical, save :: PaymentTransactionHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PaymentTransactionHelperFactory_jcell_FACTORYNAME
  logical, save :: PaymentTransactionHelperFactory_jset_FACTORYNAME = .false.

contains

  function PaymentTransactionHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTransactionHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTransactionHelperFactory)
      jresult => object
    end select
  end function

  function PaymentTransactionHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentTransactionHelperFactory_jset_CLASSNAME) then
      PaymentTransactionHelperFactory_jset_CLASSNAME = .true.
      PaymentTransactionHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PaymentTransactionHelper'
    end if
    jresult = PaymentTransactionHelperFactory_jcell_CLASSNAME
  end function

  subroutine PaymentTransactionHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentTransactionHelperFactory_jset_CLASSNAME = .true.
    PaymentTransactionHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PaymentTransactionHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentTransactionHelperFactory_jset_FACTORYNAME) then
      PaymentTransactionHelperFactory_jset_FACTORYNAME = .true.
      PaymentTransactionHelperFactory_jcell_FACTORYNAME = 'PaymentTransactionFactory'
    end if
    jresult = PaymentTransactionHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PaymentTransactionHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentTransactionHelperFactory_jset_FACTORYNAME = .true.
    PaymentTransactionHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PaymentTransactionHelperFactory_jnew_0() result(this)
    class(PaymentTransactionHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentTransactionHelperFactory'
        continue
  end function

  recursive function PaymentTransactionHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentTransactionHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PaymentTransactionHelperFactory_jstatic_FACTORYNAME(), PaymentTransactionHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PaymentTransactionHelperFactory_m

