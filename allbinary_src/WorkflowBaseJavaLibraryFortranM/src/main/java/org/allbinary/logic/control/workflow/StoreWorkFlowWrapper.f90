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
! package org.allbinary.logic.control.workflow
module StoreWorkFlowWrapper_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowWrapper_m
  implicit none

  type, extends(WorkFlowWrapper) :: StoreWorkFlowWrapper
  contains
    procedure :: jm_getStoreName_0 => StoreWorkFlowWrapper_jm_getStoreName_0
  end type


contains

  function StoreWorkFlowWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreWorkFlowWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreWorkFlowWrapper)
      jresult => object
    end select
  end function

  recursive function StoreWorkFlowWrapper_jnew_1(j_anyType) result(this)
    class(JObject), target, optional :: j_anyType
    class(StoreWorkFlowWrapper), pointer :: this
    allocate(this)
    this%jclass = 'StoreWorkFlowWrapper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function StoreWorkFlowWrapper_jm_getStoreName_0(this) result(jresult)
    class(StoreWorkFlowWrapper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getWorkFlowObject_0()
            j_helperClass = JR_className(jtemp1)
            j_method => j_helperClass%jm_getMethod_2('getStoreName', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%jm_getWorkFlowObject_0(), null()))
            jresult = j_result
            return
  end function
end module StoreWorkFlowWrapper_m

