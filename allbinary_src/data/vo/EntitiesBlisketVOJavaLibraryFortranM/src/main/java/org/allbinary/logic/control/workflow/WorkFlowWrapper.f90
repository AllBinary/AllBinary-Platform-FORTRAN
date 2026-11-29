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
module WorkFlowWrapper_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use WorkFlowInterface_m
  implicit none

  type, extends(WorkFlowInterface) :: WorkFlowWrapper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(JObject), pointer :: f_anyType => null()
  contains
    procedure :: jm_getWorkFlowObject_0 => WorkFlowWrapper_jm_getWorkFlowObject_0
    procedure :: jm_getName_0 => WorkFlowWrapper_jm_getName_0
    procedure :: jm_getStoreName_0 => WorkFlowWrapper_jm_getStoreName_0
    procedure :: jm_process_0 => WorkFlowWrapper_jm_process_0
  end type


contains

  function WorkFlowWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowWrapper)
      jresult => object
    end select
  end function

  recursive function WorkFlowWrapper_jnew_1(j_anyType) result(this)
    class(JObject), target, optional :: j_anyType
    class(WorkFlowWrapper), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowWrapper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_anyType => j_anyType
  end function

  recursive function WorkFlowWrapper_jm_getWorkFlowObject_0(this) result(jresult)
    class(WorkFlowWrapper), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_anyType
        return
  end function

  recursive function WorkFlowWrapper_jm_getName_0(this) result(jresult)
    class(WorkFlowWrapper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_helperClass = JR_className(this%f_anyType)
            j_method => j_helperClass%jm_getMethod_2('getName', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function WorkFlowWrapper_jm_getStoreName_0(this) result(jresult)
    class(WorkFlowWrapper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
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
            j_helperClass = JR_className(this%f_anyType)
            j_method => j_helperClass%jm_getMethod_2('getStoreName', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function WorkFlowWrapper_jm_process_0(this) result(jresult)
    class(WorkFlowWrapper), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    integer(4) :: j_result
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_helperClass = JR_className(this%f_anyType)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_PROCESS, null())
            j_result = JR_unboxInt(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function
end module WorkFlowWrapper_m

