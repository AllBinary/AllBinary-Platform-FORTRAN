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
! package views.business.context.modules.storefront.customizer.includes.meta
module MetaView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use MetasValidation_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: MetaView
    class(MetasValidation), pointer :: f_metasValidation => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => MetaView_jm_addDomNodeInterfaces_0
    procedure :: jm_toXmlNode_1 => MetaView_jm_toXmlNode_1
    procedure :: jm_view_0 => MetaView_jm_view_0
  end type

  ! MetaView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: MetaView_jas_DomNodeInterface
    class(MetaView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => MetaView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function MetaView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MetaView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MetaView)
      jresult => object
    class is (MetaView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function MetaView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(MetaView), target :: object
    class(MetaView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MetaView'
    jresult%jtarget => object
  end function

  recursive function MetaView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetaView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function MetaView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(MetaView), pointer :: this
    class(WeblisketSession), pointer :: jtemp1
    allocate(this)
    this%jclass = 'MetaView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getWeblisketSession_0()
        this%f_metasValidation => MetasValidation_jnew_1(jtemp1%jm_getStoreName_0())
  end function

  recursive subroutine MetaView_jm_addDomNodeInterfaces_0(this)
    class(MetaView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_metasValidation))
  end subroutine

  recursive function MetaView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MetaView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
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
            jresult => this%f_metasValidation%jm_toXmlNode_1(j_document)
            return
  end function

  recursive function MetaView_jm_view_0(this) result(jresult)
    class(MetaView), target :: this
    character(len=:), allocatable :: jresult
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module MetaView_m

