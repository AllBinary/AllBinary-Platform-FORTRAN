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
! package views
module CustomUriTransformView_m
  use JR_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoCustomUriTransformer_m
  use TransformInterface_m
  use TransformDocumentFactory_m
  use TransformDocumentInterface_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformInterface) :: CustomUriTransformView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
    class(TransformDocumentInterface), pointer :: f_transformDocumentInterface => null()
    integer(4) :: f_NO_TYPE = 0
  contains
    procedure :: jm_getTypeId_0 => CustomUriTransformView_jm_getTypeId_0
    procedure :: jm_getTransformInfoInterface_0 => CustomUriTransformView_jm_getTransformInfoInterface_0
    procedure :: jm_setTransformInfoInterface_1 => CustomUriTransformView_jm_setTransformInfoInterface_1
    procedure :: jm_getTransformDocumentInterface_0 => CustomUriTransformView_jm_getTransformDocumentInterface_0
    procedure :: jm_setTransformDocumentInterface_1 => CustomUriTransformView_jm_setTransformDocumentInterface_1
    procedure :: jm_toXmlDoc_0 => CustomUriTransformView_jm_toXmlDoc_0
    procedure :: jm_getDoc_0 => CustomUriTransformView_jm_getDoc_0
    procedure :: jm_view_0 => CustomUriTransformView_jm_view_0
  end type


contains

  function CustomUriTransformView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomUriTransformView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomUriTransformView)
      jresult => object
    end select
  end function

  recursive function CustomUriTransformView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CustomUriTransformView), pointer :: this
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
    this%jclass = 'CustomUriTransformView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    this%f_NO_TYPE = 0
        associate (jstatic_N71219 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71219%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setTransformInfoInterface_1(j_transformInfoInterface)
        call this%jm_setTransformDocumentInterface_1(TransformDocumentFactory_jm_getInstance_0())
  end function

  recursive function CustomUriTransformView_jm_getTypeId_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    integer(4) :: jresult
        jresult = this%f_NO_TYPE
        return
  end function

  recursive function CustomUriTransformView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive subroutine CustomUriTransformView_jm_setTransformInfoInterface_1(this, j_transformInfoInterface)
    class(CustomUriTransformView), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
        this%f_transformInfoInterface => j_transformInfoInterface
  end subroutine

  recursive function CustomUriTransformView_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    class(TransformDocumentInterface), pointer :: jresult
        jresult => this%f_transformDocumentInterface
        return
  end function

  recursive subroutine CustomUriTransformView_jm_setTransformDocumentInterface_1(this, j_viewDocumentInterface)
    class(CustomUriTransformView), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
        this%f_transformDocumentInterface => j_viewDocumentInterface
  end subroutine

  recursive function CustomUriTransformView_jm_toXmlDoc_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_transformDocumentInterface%jm_getDoc_0()
        return
  end function

  recursive function CustomUriTransformView_jm_getDoc_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    class(Document), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_dataNode
    class(TransformInfoInterface), pointer :: jtemp2
    class(Document), pointer :: jtemp3
    class(TransformDocumentInterface), pointer :: jtemp4
    class(Node), pointer :: jtemp5
    class(TransformDocumentInterface), pointer :: jtemp6
    class(TransformDocumentInterface), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getTransformInfoInterface_0()
        j_document => jtemp2%jm_getDataDocument_0()
        jtemp4 => this%jm_getTransformDocumentInterface_0()
        jtemp3 => jtemp4%jm_getDoc_0()
        j_dataNode => jtemp3%jm_importNode_2(j_document%jm_getFirstChild_0(), .true.)
        if (associated(j_dataNode)) then
            jtemp6 => this%jm_getTransformDocumentInterface_0()
            jtemp5 => jtemp6%jm_getBaseNode_0()
            jdiscardRef => jtemp5%jm_appendChild_1(j_dataNode)
        end if
        jtemp7 => this%jm_getTransformDocumentInterface_0()
        jresult => jtemp7%jm_getDoc_0()
        return
  end function

  recursive function CustomUriTransformView_jm_view_0(this) result(jresult)
    class(CustomUriTransformView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(TransformInfoCustomUriTransformer), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp8 => TransformInfoCustomUriTransformer_jnew_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            j_result = jtemp8%jm_translate_1(j_success)
            jresult = j_result
            return
  end function
end module CustomUriTransformView_m

