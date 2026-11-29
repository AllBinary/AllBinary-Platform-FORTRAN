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
! package views.business.context
module RootContextView_m
  use JR_m
  use BasicArrayList_m
  use LogUtil_m
  use StringValidationUtil_m
  use TransformFactory_m
  use TransformInterface_m
  use TransformInfo_m
  use TransformInfoInterface_m
  use TransformTemplateInterface_m
  use HttpStoreComponentView_m
  use NoTemplateTransformInfoObjectConfig_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(HttpStoreComponentView) :: RootContextView
  contains
    procedure :: jm_view_0 => RootContextView_jm_view_0
    procedure :: jm_getName_0 => RootContextView_jm_getName_0
  end type

  ! RootContextView used as a TransformTemplateInterface
  type, extends(TransformTemplateInterface) :: RootContextView_jas_TransformTemplateInterface
    class(RootContextView), pointer :: jtarget => null()
  contains
    procedure :: jm_getName_0 => RootContextView_jas_TransformTemplateInterface_jm_getName_0
  end type


contains

  function RootContextView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootContextView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootContextView)
      jresult => object
    class is (RootContextView_jas_TransformTemplateInterface)
      jresult => object%jtarget
    end select
  end function

  function RootContextView_jas_TransformTemplateInterface_jnew(object) result(jresult)
    class(RootContextView), target :: object
    class(RootContextView_jas_TransformTemplateInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RootContextView'
    jresult%jtarget => object
  end function

  recursive function RootContextView_jas_TransformTemplateInterface_jm_getName_0(this) result(jresult)
    class(RootContextView_jas_TransformTemplateInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getName_0()
  end function

  recursive function RootContextView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(RootContextView), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RootContextView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70748 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70748%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'RootContextView()')
        end if
        end associate
  end function

  recursive function RootContextView_jm_view_0(this) result(jresult)
    class(RootContextView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_viewName
    class(TransformInterface), pointer :: j_componentInterface
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    class(TransformFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70929 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70929%jm_contains_1(jtemp2%f_VIEW)) then
                jtemp3 => this%jm_getTransformInfoInterface_0()
                call this%f_logUtil%jm_putF_3(('View Name: ' // jtemp3%jm_getName_0()), this, 'view()')
            end if
            end associate
            j_viewName = this%jm_getName_0()
            jtemp4 => TransformFactory_jm_getInstance_0()
            j_componentInterface => jtemp4%jm_getInstance_3(this%f_abeClientInformation, j_viewName, this%jm_getTransformInfoInterface_0())
            jresult = j_componentInterface%jm_view_0()
            return
  end function

  recursive function RootContextView_jm_getName_0(this) result(jresult)
    class(RootContextView), target :: this
    character(len=:), allocatable :: jresult
    class(NoTemplateTransformInfoObjectConfig), pointer :: j_objectConfig
    class(BasicArrayList), pointer :: j_componentsVector
    class(TransformInfo), pointer :: j_transformInfoInterface
    character(len=:), allocatable :: j_viewName
    class(TransformInfoObjectConfigInterface), pointer :: jtemp6
    class(TransformInfoInterface), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(StringValidationUtil), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp7 => this%jm_getTransformInfoInterface_0()
            jtemp6 => jtemp7%jm_getObjectConfigInterface_0()
            j_objectConfig => NoTemplateTransformInfoObjectConfig_jnew_2(this%jm_getTransformInfoInterface_0(), jtemp6%jm_toXmlDoc_0())
            j_componentsVector => j_objectConfig%jm_getTransforms_0()
            if ((j_componentsVector%jm_size_0() == 0)) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            if ((j_componentsVector%jm_size_0() > 1)) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_transformInfoInterface => TransformInfo_jcast(j_componentsVector%jm_get_1(0))
            j_viewName = j_transformInfoInterface%jm_getName_0()
            associate (jstatic_N71782 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71782%jm_contains_1(jtemp8%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Root Template With View Name: ' // j_viewName), this, 'getName()')
            end if
            end associate
            jtemp9 => StringValidationUtil_jm_getInstance_0()
            if (jtemp9%jm_isEmpty_1(j_viewName)) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult = j_viewName
            return
  end function
end module RootContextView_m

