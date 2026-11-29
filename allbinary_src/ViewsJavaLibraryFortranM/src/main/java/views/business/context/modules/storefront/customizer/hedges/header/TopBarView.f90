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
! package views.business.context.modules.storefront.customizer.hedges.header
module TopBarView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HeadingValidation_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: TopBarView
    class(HeadingValidation), pointer :: f_heading => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => TopBarView_jm_addDomNodeInterfaces_0
    procedure :: jm_toXmlNode_1 => TopBarView_jm_toXmlNode_1
    procedure :: jm_view_0 => TopBarView_jm_view_0
  end type

  ! TopBarView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: TopBarView_jas_DomNodeInterface
    class(TopBarView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => TopBarView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function TopBarView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TopBarView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TopBarView)
      jresult => object
    class is (TopBarView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function TopBarView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(TopBarView), target :: object
    class(TopBarView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TopBarView'
    jresult%jtarget => object
  end function

  recursive function TopBarView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TopBarView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function TopBarView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TopBarView), pointer :: this
    allocate(this)
    this%jclass = 'TopBarView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine TopBarView_jm_addDomNodeInterfaces_0(this)
    class(TopBarView), target :: this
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

  recursive function TopBarView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TopBarView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => this%f_heading%jm_toXmlNode_1(j_document)
            return
  end function

  recursive function TopBarView_jm_view_0(this) result(jresult)
    class(TopBarView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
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
end module TopBarView_m

