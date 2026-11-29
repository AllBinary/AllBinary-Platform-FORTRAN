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
! package org.allbinary.logic.visual.transform.info.objectConfig.generator
module TransformInfoObjectConfigGeneratorFactory_m
  use JR_m
  use LogUtil_m
  use InputOutputTypeData_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigGeneratorFactoryInterface_m
  use StoreFileGenerator_m
  use BasicGenerator_m
  use TransformInfoObjectConfigGenerator_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(TransformInfoObjectConfigGeneratorFactoryInterface) :: TransformInfoObjectConfigGeneratorFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => TransformInfoObjectConfigGeneratorFactory_jm_getInstance_1
  end type

  class(TransformInfoObjectConfigGeneratorFactory), pointer, save :: TransformInfoObjectConfigGeneratorFactory_jcell_instance => null()
  logical, save :: TransformInfoObjectConfigGeneratorFactory_jset_instance = .false.

contains

  function TransformInfoObjectConfigGeneratorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigGeneratorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigGeneratorFactory)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigGeneratorFactory_jstatic_instance() result(jresult)
    class(TransformInfoObjectConfigGeneratorFactory), pointer :: jresult
    if (.not. TransformInfoObjectConfigGeneratorFactory_jset_instance) then
      TransformInfoObjectConfigGeneratorFactory_jset_instance = .true.
      TransformInfoObjectConfigGeneratorFactory_jcell_instance => TransformInfoObjectConfigGeneratorFactory_jnew_0()
    end if
    jresult => TransformInfoObjectConfigGeneratorFactory_jcell_instance
  end function

  subroutine TransformInfoObjectConfigGeneratorFactory_jsetstatic_instance(jvalue)
    class(TransformInfoObjectConfigGeneratorFactory), target, optional :: jvalue
    TransformInfoObjectConfigGeneratorFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectConfigGeneratorFactory_jcell_instance => jvalue
    else
      TransformInfoObjectConfigGeneratorFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectConfigGeneratorFactory_jnew_0() result(this)
    class(TransformInfoObjectConfigGeneratorFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigGeneratorFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformInfoObjectConfigGeneratorFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectConfigGeneratorFactory), pointer :: jresult
        jresult => TransformInfoObjectConfigGeneratorFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoObjectConfigGeneratorFactory_jm_getInstance_1(this, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigGeneratorFactory), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfigGenerator), pointer :: jresult
    character(len=:), allocatable :: j_type
    class(CommonStrings), pointer :: j_commonStrings
    class(TransformInfoObjectConfigInterface), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(InputOutputTypeData), pointer :: jtemp3
    class(InputOutputTypeData), pointer :: jtemp4
    logical :: jsc_N70128
    logical :: jsc_N70132
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => j_transformInfoInterface%jm_getObjectConfigInterface_0()
        j_type = jtemp1%jm_getOutputTypeName_0()
        associate (jstatic_N69961 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69961%jm_contains_1(jtemp2%f_VIEW)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(('Generating Instance for type: ' // j_type), this, j_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        jsc_N70132 = .false.
        if (.not. jsc_N70132) then
            jtemp3 => InputOutputTypeData_jm_getInstance_0()
            jsc_N70132 = (JR_compareTo(j_type, jtemp3%f_RESPONSE) == 0)
        end if
        jsc_N70128 = jsc_N70132
        if (.not. jsc_N70128) then
            jsc_N70128 = j_transformInfoInterface%jm_isChild_0()
        end if
        if (jsc_N70128) then
            jresult => BasicGenerator_jnew_0()
            return
        else
            jtemp4 => InputOutputTypeData_jm_getInstance_0()
        if ((JR_compareTo(j_type, jtemp4%f_FILE) == 0)) then
            jresult => StoreFileGenerator_jnew_1(j_transformInfoInterface)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        end if
  end function
end module TransformInfoObjectConfigGeneratorFactory_m

