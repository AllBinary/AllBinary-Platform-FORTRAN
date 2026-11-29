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
module TagWorkFlowFactory_m
  use JR_m
  use HashMap_m
  use DynamicObjectData_m
  use LogUtil_m
  use StringMaker_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowInterface_m
  implicit none

  type, extends(JObject) :: TagWorkFlowFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_3 => TagWorkFlowFactory_jm_getInstance_3
  end type

  class(TagWorkFlowFactory), pointer, save :: TagWorkFlowFactory_jcell_instance => null()
  logical, save :: TagWorkFlowFactory_jset_instance = .false.

contains

  function TagWorkFlowFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagWorkFlowFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagWorkFlowFactory)
      jresult => object
    end select
  end function

  function TagWorkFlowFactory_jstatic_instance() result(jresult)
    class(TagWorkFlowFactory), pointer :: jresult
    if (.not. TagWorkFlowFactory_jset_instance) then
      TagWorkFlowFactory_jset_instance = .true.
      TagWorkFlowFactory_jcell_instance => TagWorkFlowFactory_jnew_0()
    end if
    jresult => TagWorkFlowFactory_jcell_instance
  end function

  subroutine TagWorkFlowFactory_jsetstatic_instance(jvalue)
    class(TagWorkFlowFactory), target, optional :: jvalue
    TagWorkFlowFactory_jset_instance = .true.
    if (present(jvalue)) then
      TagWorkFlowFactory_jcell_instance => jvalue
    else
      TagWorkFlowFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TagWorkFlowFactory_jnew_0() result(this)
    class(TagWorkFlowFactory), pointer :: this
    allocate(this)
    this%jclass = 'TagWorkFlowFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TagWorkFlowFactory_jm_getInstance_0() result(jresult)
    class(TagWorkFlowFactory), pointer :: jresult
        jresult => TagWorkFlowFactory_jstatic_instance()
        return
  end function

  recursive function TagWorkFlowFactory_jm_getInstance_3(this, j_abeClientInformation, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TagWorkFlowFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(WorkFlowInterface), pointer :: jresult
    character(len=:), allocatable :: j_workFlowClassName
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonStrings), pointer :: j_commonStrings
    class(AbeFactory), pointer :: jtemp1
    class(AbeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_workFlowClassName = JR_toString(j_propertiesHashMap%jm_get_1(DynamicObjectData_jstatic_NAME()))
            j_params = JR_newRefArray(2)
            j_classes = JR_newStringArray(2)
            j_classes((0) + 1)%v => JR_className(j_propertiesHashMap)
            jtemp1 => AbeFactory_jm_getInstance_0()
            j_classes((1) + 1)%v => jtemp1%jm_getClass_2(j_abeClientInformation, 'javax.servlet.jsp.PageContext')
            j_params((0) + 1)%v => j_propertiesHashMap
            j_params((1) + 1)%v => j_pageContext
            jtemp2 => AbeFactory_jm_getInstance_0()
            jresult => WorkFlowInterface_jcast(jtemp2%jm_getInstance_4(j_abeClientInformation, j_workFlowClassName, j_classes, j_params))
            return
  end function
end module TagWorkFlowFactory_m

