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
! package org.allbinary.logic.visual.transform.generator
module TransformGeneratorUtil_m
  use JR_m
  use LogUtil_m
  use InputOutputTypeData_m
  use AbeClientInformationInterface_m
  use TransformFactory_m
  use TransformInterface_m
  use TransformInfoDomNode_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use StoreFileGenerator_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: TransformGeneratorUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_generate_3 => TransformGeneratorUtil_jm_generate_3
    procedure :: jm_generate_3b => TransformGeneratorUtil_jm_generate_3b
  end type

  class(TransformGeneratorUtil), pointer, save :: TransformGeneratorUtil_jcell_instance => null()
  logical, save :: TransformGeneratorUtil_jset_instance = .false.

contains

  function TransformGeneratorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformGeneratorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformGeneratorUtil)
      jresult => object
    end select
  end function

  function TransformGeneratorUtil_jstatic_instance() result(jresult)
    class(TransformGeneratorUtil), pointer :: jresult
    if (.not. TransformGeneratorUtil_jset_instance) then
      TransformGeneratorUtil_jset_instance = .true.
      TransformGeneratorUtil_jcell_instance => TransformGeneratorUtil_jnew_0()
    end if
    jresult => TransformGeneratorUtil_jcell_instance
  end function

  subroutine TransformGeneratorUtil_jsetstatic_instance(jvalue)
    class(TransformGeneratorUtil), target, optional :: jvalue
    TransformGeneratorUtil_jset_instance = .true.
    if (present(jvalue)) then
      TransformGeneratorUtil_jcell_instance => jvalue
    else
      TransformGeneratorUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformGeneratorUtil_jnew_0() result(this)
    class(TransformGeneratorUtil), pointer :: this
    allocate(this)
    this%jclass = 'TransformGeneratorUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformGeneratorUtil_jm_getInstance_0() result(jresult)
    class(TransformGeneratorUtil), pointer :: jresult
        jresult => TransformGeneratorUtil_jstatic_instance()
        return
  end function

  recursive subroutine TransformGeneratorUtil_jm_generate_3(this, j_abeClientInformation, j_transformInfoInterface, j_ownerTransformInfoInterface)
    class(TransformGeneratorUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoInterface), target, optional :: j_ownerTransformInfoInterface
    class(TransformInterface), pointer :: j_componentInterface
    character(len=:), allocatable :: j_result
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(InputOutputTypeData), pointer :: j_inputOutputTypeData
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformFactory), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(HashMap), pointer :: jtemp4
    class(StoreFileGenerator), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70907 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70907%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Generating View: ' // j_transformInfoInterface%jm_getName_0()), this, 'generate()')
            end if
            end associate
            jtemp2 => TransformFactory_jm_getInstance_0()
            j_componentInterface => jtemp2%jm_getInstance_3(j_abeClientInformation, j_transformInfoInterface%jm_getName_0(), j_ownerTransformInfoInterface)
            j_result = j_componentInterface%jm_view_0()
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_componentInterface%jm_getTransformInfoInterface_0())
            j_inputOutputTypeData => InputOutputTypeData_jm_getInstance_0()
            if ((JR_indexOf(j_result, '<HTML>') >= 0)) then
                jtemp4 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
                jdiscardRef => jtemp4%jm_put_2(j_inputOutputTypeData%f_NAME, j_inputOutputTypeData%f_DEFAULT)
            else
                jtemp3 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
                jdiscardRef => jtemp3%jm_put_2(j_inputOutputTypeData%f_NAME, j_inputOutputTypeData%f_DEFAULT_FRAGMENT)
            end if
            jtemp5 => StoreFileGenerator_jnew_1(j_componentInterface%jm_getTransformInfoInterface_0())
            jdiscardString = jtemp5%jm_process_1(j_result)
  end subroutine

  recursive subroutine TransformGeneratorUtil_jm_generate_3b(this, j_abeClientInformation, j_transformInfoDomNode, j_ownerTransformInfoInterface)
    class(TransformGeneratorUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoDomNode), target, optional :: j_transformInfoDomNode
    class(TransformInfoInterface), target, optional :: j_ownerTransformInfoInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_generate_3(j_abeClientInformation, j_transformInfoDomNode%jm_getTransformInfoInterface_0(), j_ownerTransformInfoInterface)
  end subroutine
end module TransformGeneratorUtil_m

