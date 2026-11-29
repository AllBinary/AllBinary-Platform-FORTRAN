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
module DbWorkFlowFactory_m
  use JR_m
  use HashMap_m
  use DynamicObjectData_m
  use LogUtil_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowWrapper_m
  use WorkFlowInterface_m
  implicit none

  type, extends(JObject) :: DbWorkFlowFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => DbWorkFlowFactory_jm_getInstance_2
  end type

  class(DbWorkFlowFactory), pointer, save :: DbWorkFlowFactory_jcell_instance => null()
  logical, save :: DbWorkFlowFactory_jset_instance = .false.

contains

  function DbWorkFlowFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DbWorkFlowFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DbWorkFlowFactory)
      jresult => object
    end select
  end function

  function DbWorkFlowFactory_jstatic_instance() result(jresult)
    class(DbWorkFlowFactory), pointer :: jresult
    if (.not. DbWorkFlowFactory_jset_instance) then
      DbWorkFlowFactory_jset_instance = .true.
      DbWorkFlowFactory_jcell_instance => DbWorkFlowFactory_jnew_0()
    end if
    jresult => DbWorkFlowFactory_jcell_instance
  end function

  subroutine DbWorkFlowFactory_jsetstatic_instance(jvalue)
    class(DbWorkFlowFactory), target, optional :: jvalue
    DbWorkFlowFactory_jset_instance = .true.
    if (present(jvalue)) then
      DbWorkFlowFactory_jcell_instance => jvalue
    else
      DbWorkFlowFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function DbWorkFlowFactory_jnew_0() result(this)
    class(DbWorkFlowFactory), pointer :: this
    allocate(this)
    this%jclass = 'DbWorkFlowFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function DbWorkFlowFactory_jm_getInstance_0() result(jresult)
    class(DbWorkFlowFactory), pointer :: jresult
        jresult => DbWorkFlowFactory_jstatic_instance()
        return
  end function

  recursive function DbWorkFlowFactory_jm_getInstance_2(this, j_abeClientInformation, j_hashMap) result(jresult)
    class(DbWorkFlowFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_hashMap
    class(WorkFlowInterface), pointer :: jresult
    character(len=:), allocatable :: j_className
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(JObject), pointer :: j_anyType
    class(CommonStrings), pointer :: j_commonStrings
    class(AbeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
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
            j_className = JR_toString(j_hashMap%jm_get_1(DynamicObjectData_jstatic_NAME()))
            j_params = JR_newRefArray(1)
            j_classes = JR_newStringArray(1)
            j_classes((0) + 1)%v => JR_className(j_hashMap)
            j_params((0) + 1)%v => j_hashMap
            jtemp1 => AbeFactory_jm_getInstance_0()
            j_anyType => jtemp1%jm_getInstance_4(j_abeClientInformation, j_className, j_classes, j_params)
            jresult => WorkFlowInterface_jcast(WorkFlowWrapper_jnew_1(j_anyType))
            return
  end function
end module DbWorkFlowFactory_m

