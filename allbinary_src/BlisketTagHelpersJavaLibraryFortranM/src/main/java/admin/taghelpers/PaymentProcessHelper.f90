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
module PaymentProcessHelper_m
  use JR_m
  use HashMap_m
  use TransformInfoHttpFactory_m
  use TransformInfoHttpInterface_m
  use PaymentProcessorComponent_m
  use TagHelper_m
  implicit none

  type, extends(TagHelper) :: PaymentProcessHelper
    class(PaymentProcessorComponent), pointer :: f_paymentProcessorComponent => null()
  contains
    procedure :: jm_process_0 => PaymentProcessHelper_jm_process_0
  end type


contains

  function PaymentProcessHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessHelper)
      jresult => object
    end select
  end function

  recursive function PaymentProcessHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(PaymentProcessHelper), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_transformInfoInterface
    allocate(this)
    this%jclass = 'PaymentProcessHelper'
    
        j_transformInfoInterface => TransformInfoHttpInterface_jcast(TransformInfoHttpFactory_jm_getInstance_2(j_propertiesHashMap, j_pageContext))
        this%f_paymentProcessorComponent => PaymentProcessorComponent_jnew_1(j_transformInfoInterface)
  end function

  recursive function PaymentProcessHelper_jm_process_0(this) result(jresult)
    class(PaymentProcessHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_paymentProcessorComponent%jm_view_0()
        return
  end function
end module PaymentProcessHelper_m

