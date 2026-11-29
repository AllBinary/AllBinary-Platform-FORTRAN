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
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelperFactory_m
  use PaymentHelper_m
  implicit none

  type, extends(TagHelperFactory) :: PaymentHelperFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => PaymentHelperFactory_jm_getInstance_2
  end type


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

  recursive function PaymentHelperFactory_jnew_0() result(this)
    class(PaymentHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PaymentHelperFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PaymentHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => PaymentHelper_jnew_2(j_hashMap, j_pageContext)
            return
  end function
end module PaymentHelperFactory_m

function PaymentHelperFactory_jnew_0_jext() result(this)
  use PaymentHelperFactory_m, only: JObject, PaymentHelperFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentHelperFactory_jnew_0()
end function

