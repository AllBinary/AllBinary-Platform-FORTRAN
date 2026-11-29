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
module PaymentHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PaymentHelperFactory
  contains
    procedure :: jm_getInstance_2 => PaymentHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PaymentHelperFactory_jcell_CLASSNAME
  logical, save :: PaymentHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PaymentHelperFactory_jcell_FACTORYNAME
  logical, save :: PaymentHelperFactory_jset_FACTORYNAME = .false.

contains

  function PaymentHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentHelperFactory)
      jresult => object
    end select
  end function

  function PaymentHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentHelperFactory_jset_CLASSNAME) then
      PaymentHelperFactory_jset_CLASSNAME = .true.
      PaymentHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PaymentHelper'
    end if
    jresult = PaymentHelperFactory_jcell_CLASSNAME
  end function

  subroutine PaymentHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentHelperFactory_jset_CLASSNAME = .true.
    PaymentHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PaymentHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PaymentHelperFactory_jset_FACTORYNAME) then
      PaymentHelperFactory_jset_FACTORYNAME = .true.
      PaymentHelperFactory_jcell_FACTORYNAME = 'PaymentHelperFactory'
    end if
    jresult = PaymentHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PaymentHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PaymentHelperFactory_jset_FACTORYNAME = .true.
    PaymentHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PaymentHelperFactory_jnew_0() result(this)
    class(PaymentHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentHelperFactory'
        continue
  end function

  recursive function PaymentHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PaymentHelperFactory_jstatic_FACTORYNAME(), PaymentHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PaymentHelperFactory_m

