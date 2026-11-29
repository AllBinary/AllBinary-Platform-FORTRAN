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
! package views.business.context.modules.storefront.customizer
module StoreCustomizerComponentUtil_m
  use JR_m
  use BasicArrayList_m
  use LogUtil_m
  use StringUtil_m
  use AbeClientInformationInterface_m
  use TransformGeneratorUtil_m
  use TransformInfo_m
  use TransformInfoInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CustomizerUtil_m
  implicit none

  type, extends(JObject) :: StoreCustomizerComponentUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_generate_2 => StoreCustomizerComponentUtil_jm_generate_2
    procedure :: jm_generate_3 => StoreCustomizerComponentUtil_jm_generate_3
  end type

  class(StoreCustomizerComponentUtil), pointer, save :: StoreCustomizerComponentUtil_jcell_instance => null()
  logical, save :: StoreCustomizerComponentUtil_jset_instance = .false.

contains

  function StoreCustomizerComponentUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreCustomizerComponentUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreCustomizerComponentUtil)
      jresult => object
    end select
  end function

  function StoreCustomizerComponentUtil_jstatic_instance() result(jresult)
    class(StoreCustomizerComponentUtil), pointer :: jresult
    if (.not. StoreCustomizerComponentUtil_jset_instance) then
      StoreCustomizerComponentUtil_jset_instance = .true.
      StoreCustomizerComponentUtil_jcell_instance => StoreCustomizerComponentUtil_jnew_0()
    end if
    jresult => StoreCustomizerComponentUtil_jcell_instance
  end function

  subroutine StoreCustomizerComponentUtil_jsetstatic_instance(jvalue)
    class(StoreCustomizerComponentUtil), target, optional :: jvalue
    StoreCustomizerComponentUtil_jset_instance = .true.
    if (present(jvalue)) then
      StoreCustomizerComponentUtil_jcell_instance => jvalue
    else
      StoreCustomizerComponentUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreCustomizerComponentUtil_jnew_0() result(this)
    class(StoreCustomizerComponentUtil), pointer :: this
    allocate(this)
    this%jclass = 'StoreCustomizerComponentUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StoreCustomizerComponentUtil_jm_getInstance_0() result(jresult)
    class(StoreCustomizerComponentUtil), pointer :: jresult
        jresult => StoreCustomizerComponentUtil_jstatic_instance()
        return
  end function

  recursive function StoreCustomizerComponentUtil_jm_generate_2(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(StoreCustomizerComponentUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=:), allocatable :: jresult
    class(CustomizerUtil), pointer :: j_customizerUtil
    class(BasicArrayList), pointer :: j_allCustomizedViews
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_nextTransformInfoInterface
    class(BasicArrayList), pointer :: j_allViewsToBeModified
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70318 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70318%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Generating Modified Views For: ' // j_transformInfoInterface%jm_getName_0()), this, 'generateModifiedViews()')
        end if
        end associate
        j_customizerUtil => CustomizerUtil_jm_getInstance_0()
        j_allCustomizedViews => j_customizerUtil%jm_getTransformInfoObjectConfigGroupComponentNodes_1(j_transformInfoInterface)
        j_size = j_allCustomizedViews%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_nextTransformInfoInterface => TransformInfo_jcast(j_allCustomizedViews%jm_get_1(j_index))
            j_allViewsToBeModified => j_customizerUtil%jm_getTransformInfoObjectConfigComponentNodesToCustomize_2(j_transformInfoInterface, j_nextTransformInfoInterface)
            associate (jstatic_N70724 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70724%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('View or component that was modified by a Customizer: ' // j_nextTransformInfoInterface%jm_getName_0()), this, 'generateModifiedViews()')
            end if
            end associate
            jdiscardString = this%jm_generate_3(j_abeClientInformation, j_transformInfoInterface, j_allViewsToBeModified)
            j_index = j_index + 1
        end do
        jtemp3 => StringUtil_jm_getInstance_0()
        jresult = jtemp3%f_EMPTY_STRING
        return
  end function

  recursive subroutine StoreCustomizerComponentUtil_jm_generate_3(this, j_abeClientInformation, j_transformInfoInterface, j_allViewsToBeModifiedVector)
    class(StoreCustomizerComponentUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicArrayList), target, optional :: j_allViewsToBeModifiedVector
    class(CustomizerUtil), pointer :: j_customizerUtil
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_nextTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_specifiedTransformInfoInterface
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(TransformGeneratorUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_customizerUtil => CustomizerUtil_jm_getInstance_0()
        j_size = j_allViewsToBeModifiedVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_nextTransformInfoInterface => TransformInfo_jcast(j_allViewsToBeModifiedVector%jm_get_1(j_index))
            j_specifiedTransformInfoInterface => j_customizerUtil%jm_getTransformInfoInterfaceToCustomize_2(j_transformInfoInterface, j_nextTransformInfoInterface)
            associate (jstatic_N71301 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71301%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Retrieved: ' // j_specifiedTransformInfoInterface%jm_getName_0()), this, 'generateModifiedViews()')
            end if
            end associate
            jtemp5 => TransformGeneratorUtil_jm_getInstance_0()
            call jtemp5%jm_generate_3(j_abeClientInformation, j_nextTransformInfoInterface, j_specifiedTransformInfoInterface)
            j_index = j_index + 1
        end do
  end subroutine
end module StoreCustomizerComponentUtil_m

