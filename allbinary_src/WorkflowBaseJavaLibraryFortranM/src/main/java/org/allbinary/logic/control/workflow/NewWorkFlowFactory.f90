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
module NewWorkFlowFactory_m
  use JR_m
  use HashMap_m
  use DynamicObjectData_m
  use LogUtil_m
  use StringUtil_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowWrapper_m
  use WorkFlowInterface_m
  implicit none

  type, extends(JObject) :: NewWorkFlowFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_3 => NewWorkFlowFactory_jm_getInstance_3
    procedure :: jm_getInstance_2 => NewWorkFlowFactory_jm_getInstance_2
  end type

  class(NewWorkFlowFactory), pointer, save :: NewWorkFlowFactory_jcell_instance => null()
  logical, save :: NewWorkFlowFactory_jset_instance = .false.

contains

  function NewWorkFlowFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewWorkFlowFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewWorkFlowFactory)
      jresult => object
    end select
  end function

  function NewWorkFlowFactory_jstatic_instance() result(jresult)
    class(NewWorkFlowFactory), pointer :: jresult
    if (.not. NewWorkFlowFactory_jset_instance) then
      NewWorkFlowFactory_jset_instance = .true.
      NewWorkFlowFactory_jcell_instance => NewWorkFlowFactory_jnew_0()
    end if
    jresult => NewWorkFlowFactory_jcell_instance
  end function

  subroutine NewWorkFlowFactory_jsetstatic_instance(jvalue)
    class(NewWorkFlowFactory), target, optional :: jvalue
    NewWorkFlowFactory_jset_instance = .true.
    if (present(jvalue)) then
      NewWorkFlowFactory_jcell_instance => jvalue
    else
      NewWorkFlowFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function NewWorkFlowFactory_jnew_0() result(this)
    class(NewWorkFlowFactory), pointer :: this
    allocate(this)
    this%jclass = 'NewWorkFlowFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function NewWorkFlowFactory_jm_getInstance_0() result(jresult)
    class(NewWorkFlowFactory), pointer :: jresult
        jresult => NewWorkFlowFactory_jstatic_instance()
        return
  end function

  recursive function NewWorkFlowFactory_jm_getInstance_3(this, j_abeClientInformation, j_hashMap, j_pageContext) result(jresult)
    class(NewWorkFlowFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(WorkFlowInterface), pointer :: jresult
    character(len=:), allocatable :: j_className
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(JObject), pointer :: j_anyType
    class(CommonStrings), pointer :: j_commonStrings
    class(AbeFactory), pointer :: jtemp1
    class(AbeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_className = JR_toString(j_hashMap%jm_get_1(DynamicObjectData_jstatic_NAME()))
            j_params = JR_newRefArray(2)
            j_classes = JR_newStringArray(2)
            j_classes((0) + 1)%v => JR_className(j_hashMap)
            jtemp1 => AbeFactory_jm_getInstance_0()
            j_classes((1) + 1)%v => jtemp1%jm_getClass_2(j_abeClientInformation, 'javax.servlet.jsp.PageContext')
            j_params((0) + 1)%v => j_hashMap
            j_params((1) + 1)%v => j_pageContext
            jtemp2 => AbeFactory_jm_getInstance_0()
            j_anyType => jtemp2%jm_getInstance_4(j_abeClientInformation, j_className, j_classes, j_params)
            jresult => WorkFlowInterface_jcast(WorkFlowWrapper_jnew_1(j_anyType))
            return
  end function

  recursive function NewWorkFlowFactory_jm_getInstance_2(this, j_abeClientInformation, j_className) result(jresult)
    class(NewWorkFlowFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_className
    class(WorkFlowInterface), pointer :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: j_anyType
    class(CommonStrings), pointer :: j_commonStrings
    class(AbeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    logical :: jsc_N70996
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringUtil => StringUtil_jm_getInstance_0()
            jsc_N70996 = .true.
            if (jsc_N70996) then
                jsc_N70996 = (JR_compareTo(j_className, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N70996) then
                jtemp5 => AbeFactory_jm_getInstance_0()
                j_anyType => jtemp5%jm_getInstance_4(j_abeClientInformation, j_className, null(), null())
                jresult => WorkFlowInterface_jcast(WorkFlowWrapper_jnew_1(j_anyType))
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end function
end module NewWorkFlowFactory_m

