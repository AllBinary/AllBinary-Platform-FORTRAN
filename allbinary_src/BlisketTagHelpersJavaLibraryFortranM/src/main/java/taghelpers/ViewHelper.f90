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
! package taghelpers
module ViewHelper_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformFactory_m
  use TransformInterface_m
  use TransformDocumentInterface_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformInterface) :: ViewHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(TransformInterface), pointer :: f_componentInterface => null()
    integer(4) :: f_NO_TYPE = 0
  contains
    procedure :: jm_getTypeId_0 => ViewHelper_jm_getTypeId_0
    procedure :: jm_view_0 => ViewHelper_jm_view_0
    procedure :: jm_toXmlDoc_0 => ViewHelper_jm_toXmlDoc_0
    procedure :: jm_getViewObject_0 => ViewHelper_jm_getViewObject_0
    procedure :: jm_getTransformInfoInterface_0 => ViewHelper_jm_getTransformInfoInterface_0
    procedure :: jm_getTransformDocumentInterface_0 => ViewHelper_jm_getTransformDocumentInterface_0
    procedure :: jm_setTransformDocumentInterface_1 => ViewHelper_jm_setTransformDocumentInterface_1
  end type


contains

  function ViewHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewHelper)
      jresult => object
    end select
  end function

  recursive function ViewHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(ViewHelper), pointer :: this
    class(TransformFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ViewHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    this%f_NO_TYPE = 0
        jtemp1 => TransformFactory_jm_getInstance_0()
        this%f_componentInterface => jtemp1%jm_getInstance_3(this%f_abeClientInformation, j_hashMap, j_pageContext)
  end function

  recursive function ViewHelper_jm_getTypeId_0(this) result(jresult)
    class(ViewHelper), target :: this
    integer(4) :: jresult
        jresult = this%f_NO_TYPE
        return
  end function

  recursive function ViewHelper_jm_view_0(this) result(jresult)
    class(ViewHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    character(len=:), allocatable :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = this%f_componentInterface%jm_view_0()
            return
  end function

  recursive function ViewHelper_jm_toXmlDoc_0(this) result(jresult)
    class(ViewHelper), target :: this
    class(Document), pointer :: jresult
    character(len=:), allocatable :: j_error
    class(TransformDocumentInterface), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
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
            jtemp4 => this%f_componentInterface%jm_getTransformDocumentInterface_0()
            error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function ViewHelper_jm_getViewObject_0(this) result(jresult)
    class(ViewHelper), target :: this
    class(TransformInterface), pointer :: jresult
        jresult => this%f_componentInterface
        return
  end function

  recursive function ViewHelper_jm_getTransformInfoInterface_0(this) result(jresult)
    class(ViewHelper), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_componentInterface%jm_getTransformInfoInterface_0()
        return
  end function

  recursive function ViewHelper_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(ViewHelper), target :: this
    class(TransformDocumentInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine ViewHelper_jm_setTransformDocumentInterface_1(this, j_viewDocumentInterface)
    class(ViewHelper), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
        return
  end subroutine
end module ViewHelper_m

