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
! package views.generic.advertisement.area
module AdvertisementAreaView_m
  use JR_m
  use AdvertisementAreaData_m
  use AdvertisementAreaInterface_m
  use AdvertisementAreasEntityFactory_m
  use AdvertisementAreasEntityInterface_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: AdvertisementAreaView
    character(len=:), allocatable :: f_advertisementAreaName
  contains
    procedure :: jm_toXmlNode_1 => AdvertisementAreaView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => AdvertisementAreaView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => AdvertisementAreaView_jm_view_0
  end type

  ! AdvertisementAreaView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: AdvertisementAreaView_jas_DomNodeInterface
    class(AdvertisementAreaView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => AdvertisementAreaView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function AdvertisementAreaView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreaView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreaView)
      jresult => object
    class is (AdvertisementAreaView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function AdvertisementAreaView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(AdvertisementAreaView), target :: object
    class(AdvertisementAreaView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AdvertisementAreaView'
    jresult%jtarget => object
  end function

  recursive function AdvertisementAreaView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(AdvertisementAreaView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function AdvertisementAreaView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AdvertisementAreaView), pointer :: this
    class(HashMap), pointer :: jtemp1
    class(AdvertisementAreaData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AdvertisementAreaView'
    this%f_advertisementAreaName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp2 => AdvertisementAreaData_jm_getInstance_0()
        jtemp1 => this%jm_getPropertiesHashMap_0()
        this%f_advertisementAreaName = JR_toString(jtemp1%jm_get_1(jtemp2%f_NAME))
  end function

  recursive function AdvertisementAreaView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(AdvertisementAreaView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(AdvertisementAreasEntityInterface), pointer :: j_advertisementAreasEntityInterface
    class(AdvertisementAreaInterface), pointer :: j_advertisementAreaInterface
    class(TransformInfoInterface), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_advertisementAreasEntityInterface => AdvertisementAreasEntityFactory_jm_getInstance_0()
            jtemp3 => this%jm_getTransformInfoInterface_0()
            j_advertisementAreaInterface => j_advertisementAreasEntityInterface%jm_get_2(jtemp3%jm_getStoreName_0(), this%f_advertisementAreaName)
            jresult => null()
            return
  end function

  recursive subroutine AdvertisementAreaView_jm_addDomNodeInterfaces_0(this)
    class(AdvertisementAreaView), target :: this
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

  recursive function AdvertisementAreaView_jm_view_0(this) result(jresult)
    class(AdvertisementAreaView), target :: this
    character(len=:), allocatable :: jresult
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module AdvertisementAreaView_m

