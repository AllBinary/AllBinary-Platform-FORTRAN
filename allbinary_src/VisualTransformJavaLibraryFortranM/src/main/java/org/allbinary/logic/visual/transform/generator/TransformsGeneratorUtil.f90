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
module TransformsGeneratorUtil_m
  use JR_m
  use BasicArrayList_m
  use LogUtil_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use TransformInfoDomNode_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformGeneratorUtil_m
  implicit none

  type, extends(JObject) :: TransformsGeneratorUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_generateComponentsFromObjectConfig_3 => TransformsGeneratorUtil_jm_generateComponentsFromObjectConfig_3
    procedure :: jm_generateComponentsFromObjectConfig_4 => TransformsGeneratorUtil_jm_generateComponentsFromObjectConfig_4
  end type

  class(TransformsGeneratorUtil), pointer, save :: TransformsGeneratorUtil_jcell_instance => null()
  logical, save :: TransformsGeneratorUtil_jset_instance = .false.

contains

  function TransformsGeneratorUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformsGeneratorUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformsGeneratorUtil)
      jresult => object
    end select
  end function

  function TransformsGeneratorUtil_jstatic_instance() result(jresult)
    class(TransformsGeneratorUtil), pointer :: jresult
    if (.not. TransformsGeneratorUtil_jset_instance) then
      TransformsGeneratorUtil_jset_instance = .true.
      TransformsGeneratorUtil_jcell_instance => TransformsGeneratorUtil_jnew_0()
    end if
    jresult => TransformsGeneratorUtil_jcell_instance
  end function

  subroutine TransformsGeneratorUtil_jsetstatic_instance(jvalue)
    class(TransformsGeneratorUtil), target, optional :: jvalue
    TransformsGeneratorUtil_jset_instance = .true.
    if (present(jvalue)) then
      TransformsGeneratorUtil_jcell_instance => jvalue
    else
      TransformsGeneratorUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformsGeneratorUtil_jnew_0() result(this)
    class(TransformsGeneratorUtil), pointer :: this
    allocate(this)
    this%jclass = 'TransformsGeneratorUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformsGeneratorUtil_jm_getInstance_0() result(jresult)
    class(TransformsGeneratorUtil), pointer :: jresult
        jresult => TransformsGeneratorUtil_jstatic_instance()
        return
  end function

  recursive function TransformsGeneratorUtil_jm_generateComponentsFromObjectConfig_3(this, j_abeClientInformation, j_transformInfoInterface, j_group) result(jresult)
    class(TransformsGeneratorUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_group
    character(len=:), allocatable :: jresult
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    character(len=:), allocatable :: j_result
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N69667 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69667%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Started Group: ' // j_group), this, 'generateComponentsFromObjectConfig(2)')
        end if
        end associate
        j_transformInfoObjectConfigInterface => j_transformInfoInterface%jm_getObjectConfigInterface_0()
        j_result = this%jm_generateComponentsFromObjectConfig_4(j_abeClientInformation, j_transformInfoObjectConfigInterface, j_transformInfoInterface, j_group)
        associate (jstatic_N69895 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69895%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('End Group: ' // j_group), this, 'generateComponentsFromObjectConfig(2)')
        end if
        end associate
        jresult = j_result
        return
  end function

  recursive function TransformsGeneratorUtil_jm_generateComponentsFromObjectConfig_4(this, j_abeClientInformation, j_transformInfoObjectConfigInterface, j_transformInfoInterface, j_group) result(jresult)
    class(TransformsGeneratorUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoObjectConfigInterface), target, optional :: j_transformInfoObjectConfigInterface
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_group
    character(len=:), allocatable :: jresult
    class(BasicArrayList), pointer :: j_transformInfoObjectConfigComponentVector
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    class(TransformInfoDomNode), pointer :: j_transformInfoObjectConfigComponent
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(TransformGeneratorUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70128 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70128%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Started Group: ' // j_group), this, 'generateComponentsFromObjectConfig()')
        end if
        end associate
        j_transformInfoObjectConfigComponentVector => j_transformInfoObjectConfigInterface%jm_getTransformsGroup_1(j_group)
        associate (jstatic_N70294 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70294%jm_contains_1(jtemp4%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Processing ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_transformInfoObjectConfigComponentVector%jm_size_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' Components Group: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_group)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'generateComponentsFromObjectConfig()')
        end if
        end associate
        if ((j_transformInfoObjectConfigComponentVector%jm_size_0() < 1)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_size = j_transformInfoObjectConfigComponentVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_transformInfoObjectConfigComponent => TransformInfoDomNode_jcast(j_transformInfoObjectConfigComponentVector%jm_get_1(j_index))
            jtemp5 => TransformGeneratorUtil_jm_getInstance_0()
            call jtemp5%jm_generate_3(j_abeClientInformation, j_transformInfoObjectConfigComponent, j_transformInfoInterface)
            j_index = j_index + 1
        end do
        associate (jstatic_N70868 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70868%jm_contains_1(jtemp6%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Done Group: ' // j_group), this, 'generateComponentsFromObjectConfig()')
        end if
        end associate
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('<!-- Generated all template views successfully for View: ')
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1('-->')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module TransformsGeneratorUtil_m

