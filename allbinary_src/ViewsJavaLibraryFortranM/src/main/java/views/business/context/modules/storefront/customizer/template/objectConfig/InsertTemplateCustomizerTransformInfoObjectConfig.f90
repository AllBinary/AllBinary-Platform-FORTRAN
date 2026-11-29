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
! package views.business.context.modules.storefront.customizer.template.objectConfig
module InsertTemplateCustomizerTransformInfoObjectConfig_m
  use JR_m
  use LogUtil_m
  use TransformInfoDomNodeView_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use TransformInfoObjectConfigData_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use NoTemplateTransformInfoObjectConfig_m
  implicit none

  type, extends(NoTemplateTransformInfoObjectConfig) :: InsertTemplateCustomizerTransformInfoObjectConfig
  contains
    procedure :: jm_set_1 => InsertTemplateCustomizerTransformInfoObjectConfig_jm_set_1
  end type


contains

  function InsertTemplateCustomizerTransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertTemplateCustomizerTransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertTemplateCustomizerTransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function InsertTemplateCustomizerTransformInfoObjectConfig_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertTemplateCustomizerTransformInfoObjectConfig), pointer :: this
    allocate(this)
    this%jclass = 'InsertTemplateCustomizerTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function InsertTemplateCustomizerTransformInfoObjectConfig_jnew_2(j_transformInfoInterface, j_document) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(InsertTemplateCustomizerTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InsertTemplateCustomizerTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function InsertTemplateCustomizerTransformInfoObjectConfig_jnew_3(j_transformInfoInterface, j_name, j_type) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(InsertTemplateCustomizerTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InsertTemplateCustomizerTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive subroutine InsertTemplateCustomizerTransformInfoObjectConfig_jm_set_1(this, j_aParentViewName)
    class(InsertTemplateCustomizerTransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_aParentViewName
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_parentComponentsNodeList
    class(Node), pointer :: j_objectConfigNode
    class(Node), pointer :: j_parentComponentsNode
    class(TransformInfoDomNodeView), pointer :: j_transformInfoDomNodeView
    class(Node), pointer :: j_componentNode
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformInfosData), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(TransformInfoObjectConfigData), pointer :: jtemp5
    class(TransformInfosData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(TransformInfoDomNodeView), pointer :: jtemp11
    logical :: jsc_N70431
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70214 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70214%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Setting: ' // j_aParentViewName), this, 'set()')
        end if
        end associate
        j_document => this%jm_toXmlDoc_0()
        jtemp2 => TransformInfosData_jm_getInstance_0()
        j_parentComponentsNodeList => j_document%jm_getElementsByTagName_1(jtemp2%f_NAME)
        jsc_N70431 = associated(j_parentComponentsNodeList)
        if (jsc_N70431) then
            jsc_N70431 = (j_parentComponentsNodeList%jm_getLength_0() > 0)
        end if
        if (jsc_N70431) then
            associate (jstatic_N70884 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70884%jm_contains_1(jtemp7%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Replacing', this, 'set()')
            end if
            end associate
            jtemp9 => j_parentComponentsNodeList%jm_item_1(0)
            jtemp8 => jtemp9%jm_getChildNodes_0()
            j_componentNode => jtemp8%jm_item_1(0)
            if (associated(j_componentNode)) then
                call j_document%jm_removeChild_1(j_componentNode)
            end if
            jtemp11 => TransformInfoDomNodeView_jnew_1(j_aParentViewName)
            jtemp10 => j_parentComponentsNodeList%jm_item_1(0)
            jdiscardRef => jtemp10%jm_appendChild_1(jtemp11%jm_toXmlNode_1(j_document))
        else
            associate (jstatic_N70492 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70492%jm_contains_1(jtemp3%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Setting', this, 'set()')
            end if
            end associate
            jtemp5 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp4 => j_document%jm_getElementsByTagName_1(jtemp5%f_NAME)
            j_objectConfigNode => jtemp4%jm_item_1(0)
            jtemp6 => TransformInfosData_jm_getInstance_0()
            j_parentComponentsNode => j_document%jm_createElement_1(jtemp6%f_NAME)
            call j_objectConfigNode%jm_appendChild_1(j_parentComponentsNode)
            j_transformInfoDomNodeView => TransformInfoDomNodeView_jnew_1(j_aParentViewName)
            call j_parentComponentsNode%jm_appendChild_1(j_transformInfoDomNodeView%jm_toXmlNode_1(j_document))
        end if
  end subroutine
end module InsertTemplateCustomizerTransformInfoObjectConfig_m

