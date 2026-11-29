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
module StoreTagWorkFlowFactory_m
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
  use StoreWorkFlowInterface_m
  implicit none

  type, extends(JObject) :: StoreTagWorkFlowFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_3 => StoreTagWorkFlowFactory_jm_getInstance_3
  end type

  class(StoreTagWorkFlowFactory), pointer, save :: StoreTagWorkFlowFactory_jcell_instance => null()
  logical, save :: StoreTagWorkFlowFactory_jset_instance = .false.

contains

  function StoreTagWorkFlowFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreTagWorkFlowFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreTagWorkFlowFactory)
      jresult => object
    end select
  end function

  function StoreTagWorkFlowFactory_jstatic_instance() result(jresult)
    class(StoreTagWorkFlowFactory), pointer :: jresult
    if (.not. StoreTagWorkFlowFactory_jset_instance) then
      StoreTagWorkFlowFactory_jset_instance = .true.
      StoreTagWorkFlowFactory_jcell_instance => StoreTagWorkFlowFactory_jnew_0()
    end if
    jresult => StoreTagWorkFlowFactory_jcell_instance
  end function

  subroutine StoreTagWorkFlowFactory_jsetstatic_instance(jvalue)
    class(StoreTagWorkFlowFactory), target, optional :: jvalue
    StoreTagWorkFlowFactory_jset_instance = .true.
    if (present(jvalue)) then
      StoreTagWorkFlowFactory_jcell_instance => jvalue
    else
      StoreTagWorkFlowFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreTagWorkFlowFactory_jnew_0() result(this)
    class(StoreTagWorkFlowFactory), pointer :: this
    allocate(this)
    this%jclass = 'StoreTagWorkFlowFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StoreTagWorkFlowFactory_jm_getInstance_0() result(jresult)
    class(StoreTagWorkFlowFactory), pointer :: jresult
        jresult => StoreTagWorkFlowFactory_jstatic_instance()
        return
  end function

  recursive function StoreTagWorkFlowFactory_jm_getInstance_3(this, j_abeClientInformation, j_propertiesHashMap, j_pageContext) result(jresult)
    class(StoreTagWorkFlowFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(StoreWorkFlowInterface), pointer :: jresult
    character(len=:), allocatable :: j_workFlowClassName
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonStrings), pointer :: j_commonStrings
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(LogConfigTypeFactory), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(AbeFactory), pointer :: jtemp3
    class(AbeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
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
            associate (jstatic_N69801 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69801%jm_contains_1(jtemp1%f_TAGHELPERFACTORY)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Creating WorkFlow: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_workFlowClassName)
                jdiscardRef => j_stringBuffer%jm_append_1('->')
                jtemp2 = JR_className(StoreTagWorkFlowFactory_jstatic_instance())
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp2)
                j_commonStrings => CommonStrings_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_params = JR_newRefArray(2)
            j_classes = JR_newStringArray(2)
            j_classes((0) + 1)%v => JR_className(j_propertiesHashMap)
            jtemp3 => AbeFactory_jm_getInstance_0()
            j_classes((1) + 1)%v => jtemp3%jm_getClass_2(j_abeClientInformation, 'javax.servlet.jsp.PageContext')
            j_params((0) + 1)%v => j_propertiesHashMap
            j_params((1) + 1)%v => j_pageContext
            jtemp4 => AbeFactory_jm_getInstance_0()
            jresult => StoreWorkFlowInterface_jcast(jtemp4%jm_getInstance_4(j_abeClientInformation, j_workFlowClassName, j_classes, j_params))
            return
  end function
end module StoreTagWorkFlowFactory_m

