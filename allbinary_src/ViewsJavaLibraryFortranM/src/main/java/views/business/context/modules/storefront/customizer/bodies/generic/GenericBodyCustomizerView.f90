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
! package views.business.context.modules.storefront.customizer.bodies.generic
module GenericBodyCustomizerView_m
  use JR_m
  use PageData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StringValidationUtil_m
  use StoreTransformer_m
  use TransformInfoInterface_m
  use GenericBodyValidation_m
  use TransformTemplateCustomizerUtil_m
  use StringEscapeUtils_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: GenericBodyCustomizerView
    class(GenericBodyValidation), pointer :: f_body => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => GenericBodyCustomizerView_jm_addDomNodeInterfaces_0
    procedure :: jm_toXmlNode_1 => GenericBodyCustomizerView_jm_toXmlNode_1
    procedure :: jm_view_0 => GenericBodyCustomizerView_jm_view_0
  end type

  ! GenericBodyCustomizerView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: GenericBodyCustomizerView_jas_DomNodeInterface
    class(GenericBodyCustomizerView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => GenericBodyCustomizerView_jas_DomNodeInterface_jm_toXmlNode_1
  end type

  character(len=:), allocatable, save :: GenericBodyCustomizerView_jcell_NAME
  logical, save :: GenericBodyCustomizerView_jset_NAME = .false.

contains

  function GenericBodyCustomizerView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericBodyCustomizerView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericBodyCustomizerView)
      jresult => object
    class is (GenericBodyCustomizerView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericBodyCustomizerView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(GenericBodyCustomizerView), target :: object
    class(GenericBodyCustomizerView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericBodyCustomizerView'
    jresult%jtarget => object
  end function

  recursive function GenericBodyCustomizerView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericBodyCustomizerView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  function GenericBodyCustomizerView_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericBodyCustomizerView_jset_NAME) then
      GenericBodyCustomizerView_jset_NAME = .true.
      GenericBodyCustomizerView_jcell_NAME = 'None'
    end if
    jresult = GenericBodyCustomizerView_jcell_NAME
  end function

  subroutine GenericBodyCustomizerView_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericBodyCustomizerView_jset_NAME = .true.
    GenericBodyCustomizerView_jcell_NAME = jvalue
  end subroutine

  recursive function GenericBodyCustomizerView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GenericBodyCustomizerView), pointer :: this
    allocate(this)
    this%jclass = 'GenericBodyCustomizerView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine GenericBodyCustomizerView_jm_addDomNodeInterfaces_0(this)
    class(GenericBodyCustomizerView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_body))
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function GenericBodyCustomizerView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericBodyCustomizerView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    character(len=:), allocatable :: j_pageName
    class(TransformTemplateCustomizerUtil), pointer :: jtemp1
    class(TransformInfoInterface), pointer :: jtemp2
    class(WeblisketSession), pointer :: jtemp3
    class(StringValidationUtil), pointer :: jtemp4
    class(PageData), pointer :: jtemp5
        jtemp2 => this%jm_getTransformInfoInterface_0()
        jtemp3 => this%jm_getWeblisketSession_0()
        jtemp1 => TransformTemplateCustomizerUtil_jm_getInstance_0()
        j_pageName = jtemp1%jm_getPageNameHack_2(jtemp2%jm_getName_0(), jtemp3%jm_getStoreName_0())
        jtemp4 => StringValidationUtil_jm_getInstance_0()
        if (jtemp4%jm_isEmpty_1(j_pageName)) then
            j_pageName = GenericBodyCustomizerView_jstatic_NAME()
        end if
        jtemp5 => PageData_jm_getInstance_0()
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp5%f_NAME, j_pageName)
        return
  end function

  recursive function GenericBodyCustomizerView_jm_view_0(this) result(jresult)
    class(GenericBodyCustomizerView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(StoreTransformer), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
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
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp6 => StoreTransformer_jnew_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            j_result = jtemp6%jm_translate_1(j_success)
            jresult = StringEscapeUtils_jm_unescapeHtml3_1(j_result)
            return
  end function
end module GenericBodyCustomizerView_m

