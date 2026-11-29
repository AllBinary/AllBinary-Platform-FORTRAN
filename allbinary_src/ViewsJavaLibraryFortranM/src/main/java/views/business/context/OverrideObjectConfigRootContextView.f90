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
module OverrideObjectConfigRootContextView_m
  use JR_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StringMaker_m
  use TransformFactory_m
  use TransformInterface_m
  use GeneratorTransformInfoData_m
  use RootTransformInfoData_m
  use TransformInfoHttp_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigAndManipulatorFactory_m
  use TransformInfoObjectConfigInterface_m
  use TransformTemplateInterface_m
  use CommonSeps_m
  use Document_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(HttpStoreComponentView) :: OverrideObjectConfigRootContextView
  contains
    procedure :: jm_view_0 => OverrideObjectConfigRootContextView_jm_view_0
  end type


contains

  function OverrideObjectConfigRootContextView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OverrideObjectConfigRootContextView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OverrideObjectConfigRootContextView)
      jresult => object
    end select
  end function

  recursive function OverrideObjectConfigRootContextView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(OverrideObjectConfigRootContextView), pointer :: this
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
    this%jclass = 'OverrideObjectConfigRootContextView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70987 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70987%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'OverrideObjectRootContextView()')
        end if
        end associate
  end function

  recursive function OverrideObjectConfigRootContextView_jm_view_0(this) result(jresult)
    class(OverrideObjectConfigRootContextView), target :: this
    character(len=:), allocatable :: jresult
    class(TransformInfoInterface), pointer :: j_rootTransformInfoInterface
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_nameStart
    class(Document), pointer :: j_overrideObjectConfigDocument
    class(TransformFactory), pointer :: j_transformFactory
    class(TransformInterface), pointer :: j_rootComponentInterface
    class(TransformTemplateInterface), pointer :: j_transformTemplateInterface
    class(TransformInterface), pointer :: j_componentInterface
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    class(TransformInfoInterface), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(TransformInfoInterface), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(TransformInfoInterface), pointer :: jtemp9
    class(TransformInfoObjectConfigInterface), pointer :: jtemp10
    class(TransformInfoInterface), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71168 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71168%jm_contains_1(jtemp2%f_VIEW)) then
                jtemp3 => this%jm_getTransformInfoInterface_0()
                call this%f_logUtil%jm_putF_3(('View Name: ' // jtemp3%jm_getName_0()), this, 'view()')
            end if
            end associate
            j_rootTransformInfoInterface => TransformInfoInterface_jcast(TransformInfoHttp_jnew_1(TransformInfoHttp_jcast(this%jm_getTransformInfoInterface_0())))
            j_stringBuffer => StringMaker_jnew_0()
            jtemp4 => this%jm_getTransformInfoInterface_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%jm_getStoreName_0())
            jtemp5 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_SPACE)
            j_nameStart = j_stringBuffer%jm_toString_0()
            jtemp7 => this%jm_getTransformInfoInterface_0()
            jtemp6 = jtemp7%jm_getName_0()
            if ((JR_indexOf(jtemp6, GeneratorTransformInfoData_jstatic_NAME()) > 0)) then
                call j_rootTransformInfoInterface%jm_setName_1((j_nameStart // GeneratorTransformInfoData_jstatic_NAME()))
            else
                jtemp9 => this%jm_getTransformInfoInterface_0()
            jtemp8 = jtemp9%jm_getName_0()
            if ((JR_indexOf(jtemp8, RootTransformInfoData_jstatic_NAME()) > 0)) then
                call j_rootTransformInfoInterface%jm_setName_1((j_nameStart // RootTransformInfoData_jstatic_NAME()))
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            end if
            jtemp11 => this%jm_getTransformInfoInterface_0()
            jtemp10 => jtemp11%jm_getObjectConfigInterface_0()
            j_overrideObjectConfigDocument => jtemp10%jm_toXmlDoc_0()
            associate (jstatic_N71863 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71863%jm_contains_1(jtemp12%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Retrieved OverrideObjectConfig: ' // XmlDocumentHelper_jm_toString_1(j_overrideObjectConfigDocument)), this, 'view()')
            end if
            end associate
            j_transformFactory => TransformFactory_jm_getInstance_0()
            j_rootComponentInterface => j_transformFactory%jm_getInstance_3(this%f_abeClientInformation, j_rootTransformInfoInterface%jm_getName_0(), j_rootTransformInfoInterface)
            j_transformTemplateInterface => TransformTemplateInterface_jcast(j_rootComponentInterface)
            j_componentInterface => j_transformFactory%jm_getInstance_3(this%f_abeClientInformation, j_transformTemplateInterface%jm_getName_0(), j_rootComponentInterface%jm_getTransformInfoInterface_0())
            jtemp13 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0()
            j_transformInfoObjectConfigInterface => jtemp13%jm_getInstance_3(this%f_abeClientInformation, j_componentInterface%jm_getTransformInfoInterface_0(), j_overrideObjectConfigDocument)
            jtemp14 => j_componentInterface%jm_getTransformInfoInterface_0()
            call jtemp14%jm_setObjectConfigInterface_1(j_transformInfoObjectConfigInterface)
            associate (jstatic_N72393 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72393%jm_contains_1(jtemp15%f_VIEW)) then
                jtemp17 => j_componentInterface%jm_getTransformInfoInterface_0()
                jtemp16 => jtemp17%jm_getObjectConfigInterface_0()
                call this%f_logUtil%jm_putF_3(('Set OverrideObjectConfig: ' // JR_toString(jtemp16)), this, 'view()')
            end if
            end associate
            jresult = j_componentInterface%jm_view_0()
            return
  end function
end module OverrideObjectConfigRootContextView_m

