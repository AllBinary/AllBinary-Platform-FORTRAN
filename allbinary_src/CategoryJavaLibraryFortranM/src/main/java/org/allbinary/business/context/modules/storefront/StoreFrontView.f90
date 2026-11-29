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
! package org.allbinary.business.context.modules.storefront
module StoreFrontView_m
  use JR_m
  use HashMap_m
  use BasketData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StoreFrontInterface_m
  use StoreFrontData_m
  implicit none

  type, extends(DomNodeInterface) :: StoreFrontView
    class(LogUtil), pointer :: f_logUtil => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreFrontView_jm_toXmlNode_1
  end type


contains

  function StoreFrontView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontView)
      jresult => object
    end select
  end function

  recursive function StoreFrontView_jnew_1(j_storeFrontInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(StoreFrontView), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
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
    this%jclass = 'StoreFrontView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        associate (jstatic_N69899 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69899%jm_contains_1(jtemp1%f_VIEW)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(('Constructing: StoreFrontView for: ' // j_storeFrontInterface%jm_getName_0()), this, j_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        this%f_storeFrontInterface => j_storeFrontInterface
  end function

  recursive function StoreFrontView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreFrontView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StoreFrontData), pointer :: j_storeFrontData
    class(Node), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%f_storeFrontInterface%jm_toHashMap_0()
        j_storeFrontData => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontData%f_CURRENTHOMEHOSTNAME, this%f_storeFrontInterface%jm_getCurrentHomeHostName_0())
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontData%f_CURRENTHOMEHOSTNAMEPATH, this%f_storeFrontInterface%jm_getCurrentHomeHostNamePath_0())
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontData%f_CURRENTHOSTNAME, this%f_storeFrontInterface%jm_getCurrentHostName_0())
        jdiscardRef => j_hashMap%jm_put_2(j_storeFrontData%f_CURRENTHOSTNAMEPATH, this%f_storeFrontInterface%jm_getCurrentHostNamePath_0())
        jdiscardRef => j_hashMap%jm_put_2(BasketData_jstatic_NAME(), this%f_storeFrontInterface%jm_getBasketName_0())
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, j_storeFrontData%f_NAME, j_hashMap)
        jresult => j_node
        return
  end function
end module StoreFrontView_m

