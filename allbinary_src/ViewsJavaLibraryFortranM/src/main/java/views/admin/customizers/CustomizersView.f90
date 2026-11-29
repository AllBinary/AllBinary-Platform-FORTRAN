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
! package views.admin.customizers
module CustomizersView_m
  use JR_m
  use Arrays_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TransformInfoEntityBuilder_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use GLOBALS2_m
  use LogUtil_m
  use StringComparator_m
  use CustomizerTransformInfoData_m
  use TransformInfoInterface_m
  use TransformTemplateCustomizerData_m
  use TransformTemplateCustomizersData_m
  use BodyData_m
  use TitleData_m
  use TransformTemplateCustomizerUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoEntity_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: CustomizersView
    class(BasicArrayList), pointer :: f_customizersVector => null()
  contains
    procedure :: jm_toXmlNode_1 => CustomizersView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => CustomizersView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => CustomizersView_jm_view_0
  end type

  ! CustomizersView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: CustomizersView_jas_DomNodeInterface
    class(CustomizersView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => CustomizersView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function CustomizersView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomizersView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomizersView)
      jresult => object
    class is (CustomizersView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function CustomizersView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(CustomizersView), target :: object
    class(CustomizersView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CustomizersView'
    jresult%jtarget => object
  end function

  recursive function CustomizersView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CustomizersView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function CustomizersView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CustomizersView), pointer :: this
    class(TransformInfoEntity), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    allocate(this)
    this%jclass = 'CustomizersView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        continue ! super()
        jtemp2 => this%jm_getWeblisketSession_0()
        jtemp1 => TransformInfoEntityBuilder_jm_getInstance_0()
        this%f_customizersVector => jtemp1%jm_getNames_1(jtemp2%jm_getStoreName_0())
  end function

  recursive function CustomizersView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CustomizersView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_unsortedCustomizerViewVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_viewName
    integer(4) :: j_index
    type(JRef), allocatable :: j_objectArray(:)
    class(Node), pointer :: j_viewNameNode
    class(BodyData), pointer :: jtemp3
    class(TitleData), pointer :: jtemp4
    class(TransformTemplateCustomizerUtil), pointer :: jtemp5
    class(WeblisketSession), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    logical :: jsc_N73267
    logical :: jsc_N73271
    logical :: jsc_N73275
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_node => j_document%jm_createElement_1(TransformTemplateCustomizersData_jstatic_NAME())
            j_unsortedCustomizerViewVector => BasicArrayListD_jnew_0()
            j_size = this%f_customizersVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_viewName = JR_toString(this%f_customizersVector%jm_get_1(j_index))
                jsc_N73275 = (JR_indexOf(j_viewName, CustomizerTransformInfoData_jstatic_NAME()) > 0)
                if (jsc_N73275) then
                    jsc_N73275 = (JR_indexOf(j_viewName, GLOBALS2_jstatic_EDIT()) > 0)
                end if
                jsc_N73271 = jsc_N73275
                if (jsc_N73271) then
                    jtemp3 => BodyData_jm_getInstance_0()
                    jsc_N73271 = (JR_indexOf(j_viewName, jtemp3%f_VIEWNAMEKEY) > 0)
                end if
                jsc_N73267 = jsc_N73271
                if (jsc_N73267) then
                    jtemp4 => TitleData_jm_getInstance_0()
                    jsc_N73267 = (JR_indexOf(j_viewName, jtemp4%f_VIEWNAMEKEY) > 0)
                end if
                if (jsc_N73267) then
                    jdiscardBoolean = j_unsortedCustomizerViewVector%jm_add_1(JR_boxString(j_viewName))
                end if
                j_index = j_index + 1
            end do
            j_objectArray = j_unsortedCustomizerViewVector%jm_toArray_0()
            call Arrays_jm_sort_2(j_objectArray, StringComparator_jnew_0())
            j_index = 0
            do while ((j_index < size(j_objectArray, 1)))
                j_viewName = JR_toString(j_objectArray((j_index) + 1)%v)
                jtemp6 => this%jm_getWeblisketSession_0()
                jtemp5 => TransformTemplateCustomizerUtil_jm_getInstance_0()
                j_viewNameNode => ModDomHelper_jm_createNameValueNodes_4(j_document, TransformTemplateCustomizerData_jstatic_NAME(), j_viewName, jtemp5%jm_getPageNameHack_2(j_viewName, jtemp6%jm_getStoreName_0()))
                call j_node%jm_appendChild_1(j_viewNameNode)
                j_index = j_index + 1
            end do
            jresult => j_node
            return
  end function

  recursive subroutine CustomizersView_jm_addDomNodeInterfaces_0(this)
    class(CustomizersView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function CustomizersView_jm_view_0(this) result(jresult)
    class(CustomizersView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module CustomizersView_m

