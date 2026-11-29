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
module StoreFrontInterface_m
  use JR_m
  use ContextConfigurationInterface_m
  use TableMappingInterface_m
  use BasicArrayList_m
  use Boolean_m
  implicit none

  type, extends(TableMappingInterface) :: StoreFrontInterface
  contains
    procedure :: jm_isNameValid_0 => StoreFrontInterface_jm_isNameValid_0
    procedure :: jm_isValid_0 => StoreFrontInterface_jm_isValid_0
    procedure :: jm_nameValidationInfo_0 => StoreFrontInterface_jm_nameValidationInfo_0
    procedure :: jm_validationInfo_0 => StoreFrontInterface_jm_validationInfo_0
    procedure :: jm_getTestHtmlPath_0 => StoreFrontInterface_jm_getTestHtmlPath_0
    procedure :: jm_getCurrentHostName_0 => StoreFrontInterface_jm_getCurrentHostName_0
    procedure :: jm_getCurrentHostNamePath_0 => StoreFrontInterface_jm_getCurrentHostNamePath_0
    procedure :: jm_getCurrentHomeHostName_0 => StoreFrontInterface_jm_getCurrentHomeHostName_0
    procedure :: jm_getCurrentHomeHostNamePath_0 => StoreFrontInterface_jm_getCurrentHomeHostNamePath_0
    procedure :: jm_getName_0 => StoreFrontInterface_jm_getName_0
    procedure :: jm_getBasketName_0 => StoreFrontInterface_jm_getBasketName_0
    procedure :: jm_getHomeHostName_0 => StoreFrontInterface_jm_getHomeHostName_0
    procedure :: jm_getHomeHostNamePath_0 => StoreFrontInterface_jm_getHomeHostNamePath_0
    procedure :: jm_getHostName_0 => StoreFrontInterface_jm_getHostName_0
    procedure :: jm_getHostNamePath_0 => StoreFrontInterface_jm_getHostNamePath_0
    procedure :: jm_getTestHomeHostName_0 => StoreFrontInterface_jm_getTestHomeHostName_0
    procedure :: jm_getTestHomeHostNamePath_0 => StoreFrontInterface_jm_getTestHomeHostNamePath_0
    procedure :: jm_getTestHostName_0 => StoreFrontInterface_jm_getTestHostName_0
    procedure :: jm_getTestHostNamePath_0 => StoreFrontInterface_jm_getTestHostNamePath_0
    procedure :: jm_getStaticPath_0 => StoreFrontInterface_jm_getStaticPath_0
    procedure :: jm_getCategoryPath_0 => StoreFrontInterface_jm_getCategoryPath_0
    procedure :: jm_getSubStores_0 => StoreFrontInterface_jm_getSubStores_0
    procedure :: jm_getTagLocation_0 => StoreFrontInterface_jm_getTagLocation_0
    procedure :: jm_getPackageLocation_0 => StoreFrontInterface_jm_getPackageLocation_0
    procedure :: jm_getInventoryControl_0 => StoreFrontInterface_jm_getInventoryControl_0
    procedure :: jm_getContextConfigurationInterface_0 => StoreFrontInterface_jm_getContextConfigurationInterface_0
    procedure :: jm_setContextConfigurationInterface_1 => StoreFrontInterface_jm_setContextConfigurationInterface_1
    procedure :: jm_getFtp_0 => StoreFrontInterface_jm_getFtp_0
    procedure :: jm_getFtpPath_0 => StoreFrontInterface_jm_getFtpPath_0
    procedure :: jm_getFtpUserName_0 => StoreFrontInterface_jm_getFtpUserName_0
    procedure :: jm_getFtpPassword_0 => StoreFrontInterface_jm_getFtpPassword_0
    procedure :: jm_getTestFtp_0 => StoreFrontInterface_jm_getTestFtp_0
    procedure :: jm_getTestFtpPath_0 => StoreFrontInterface_jm_getTestFtpPath_0
    procedure :: jm_getTestFtpUserName_0 => StoreFrontInterface_jm_getTestFtpUserName_0
    procedure :: jm_getTestFtpPassword_0 => StoreFrontInterface_jm_getTestFtpPassword_0
    procedure :: jm_getTimeCreated_0 => StoreFrontInterface_jm_getTimeCreated_0
    procedure :: jm_getLastModified_0 => StoreFrontInterface_jm_getLastModified_0
    procedure :: jm_setName_1 => StoreFrontInterface_jm_setName_1
    procedure :: jm_setBasketName_1 => StoreFrontInterface_jm_setBasketName_1
    procedure :: jm_setHomeHostName_1 => StoreFrontInterface_jm_setHomeHostName_1
    procedure :: jm_setHomeHostNamePath_1 => StoreFrontInterface_jm_setHomeHostNamePath_1
    procedure :: jm_setHostName_1 => StoreFrontInterface_jm_setHostName_1
    procedure :: jm_setHostNamePath_1 => StoreFrontInterface_jm_setHostNamePath_1
    procedure :: jm_setTestHomeHostName_1 => StoreFrontInterface_jm_setTestHomeHostName_1
    procedure :: jm_setTestHomeHostNamePath_1 => StoreFrontInterface_jm_setTestHomeHostNamePath_1
    procedure :: jm_setTestHostName_1 => StoreFrontInterface_jm_setTestHostName_1
    procedure :: jm_setTestHostNamePath_1 => StoreFrontInterface_jm_setTestHostNamePath_1
    procedure :: jm_setImagePath_1 => StoreFrontInterface_jm_setImagePath_1
    procedure :: jm_setStaticPath_1 => StoreFrontInterface_jm_setStaticPath_1
    procedure :: jm_setCategoryPath_1 => StoreFrontInterface_jm_setCategoryPath_1
    procedure :: jm_setPackageLocation_1 => StoreFrontInterface_jm_setPackageLocation_1
    procedure :: jm_setInventoryControl_1 => StoreFrontInterface_jm_setInventoryControl_1
    procedure :: jm_setFtp_1 => StoreFrontInterface_jm_setFtp_1
    procedure :: jm_setFtpPath_1 => StoreFrontInterface_jm_setFtpPath_1
    procedure :: jm_setFtpUserName_1 => StoreFrontInterface_jm_setFtpUserName_1
    procedure :: jm_setFtpPassword_1 => StoreFrontInterface_jm_setFtpPassword_1
    procedure :: jm_setTestFtp_1 => StoreFrontInterface_jm_setTestFtp_1
    procedure :: jm_setTestFtpPath_1 => StoreFrontInterface_jm_setTestFtpPath_1
    procedure :: jm_setTestFtpUserName_1 => StoreFrontInterface_jm_setTestFtpUserName_1
    procedure :: jm_setTestFtpPassword_1 => StoreFrontInterface_jm_setTestFtpPassword_1
    procedure :: jm_setTimeCreated_1 => StoreFrontInterface_jm_setTimeCreated_1
    procedure :: jm_setLastModified_1 => StoreFrontInterface_jm_setLastModified_1
    procedure :: jm_install_2 => StoreFrontInterface_jm_install_2
  end type


contains

  function StoreFrontInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontInterface)
      jresult => object
    end select
  end function

  function StoreFrontInterface_jnew_0() result(this)
    class(StoreFrontInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontInterface'
  end function

  recursive function StoreFrontInterface_jm_isNameValid_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.isNameValid'
  end function

  recursive function StoreFrontInterface_jm_isValid_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.isValid'
  end function

  recursive function StoreFrontInterface_jm_nameValidationInfo_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.nameValidationInfo'
  end function

  recursive function StoreFrontInterface_jm_validationInfo_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.validationInfo'
  end function

  recursive function StoreFrontInterface_jm_getTestHtmlPath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestHtmlPath'
  end function

  recursive function StoreFrontInterface_jm_getCurrentHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getCurrentHostName'
  end function

  recursive function StoreFrontInterface_jm_getCurrentHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getCurrentHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getCurrentHomeHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getCurrentHomeHostName'
  end function

  recursive function StoreFrontInterface_jm_getCurrentHomeHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getCurrentHomeHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getName'
  end function

  recursive function StoreFrontInterface_jm_getBasketName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getBasketName'
  end function

  recursive function StoreFrontInterface_jm_getHomeHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getHomeHostName'
  end function

  recursive function StoreFrontInterface_jm_getHomeHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getHomeHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getHostName'
  end function

  recursive function StoreFrontInterface_jm_getHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getTestHomeHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestHomeHostName'
  end function

  recursive function StoreFrontInterface_jm_getTestHomeHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestHomeHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getTestHostName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestHostName'
  end function

  recursive function StoreFrontInterface_jm_getTestHostNamePath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestHostNamePath'
  end function

  recursive function StoreFrontInterface_jm_getStaticPath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getStaticPath'
  end function

  recursive function StoreFrontInterface_jm_getCategoryPath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getCategoryPath'
  end function

  recursive function StoreFrontInterface_jm_getSubStores_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getSubStores'
  end function

  recursive function StoreFrontInterface_jm_getTagLocation_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTagLocation'
  end function

  recursive function StoreFrontInterface_jm_getPackageLocation_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getPackageLocation'
  end function

  recursive function StoreFrontInterface_jm_getInventoryControl_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getInventoryControl'
  end function

  recursive function StoreFrontInterface_jm_getContextConfigurationInterface_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    class(ContextConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getContextConfigurationInterface'
  end function

  recursive subroutine StoreFrontInterface_jm_setContextConfigurationInterface_1(this, j_contextConfigurationInterface)
    class(StoreFrontInterface), target :: this
    class(ContextConfigurationInterface), target, optional :: j_contextConfigurationInterface
    error stop 'AbstractMethodError: StoreFrontInterface.setContextConfigurationInterface'
  end subroutine

  recursive function StoreFrontInterface_jm_getFtp_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getFtp'
  end function

  recursive function StoreFrontInterface_jm_getFtpPath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getFtpPath'
  end function

  recursive function StoreFrontInterface_jm_getFtpUserName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getFtpUserName'
  end function

  recursive function StoreFrontInterface_jm_getFtpPassword_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getFtpPassword'
  end function

  recursive function StoreFrontInterface_jm_getTestFtp_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestFtp'
  end function

  recursive function StoreFrontInterface_jm_getTestFtpPath_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestFtpPath'
  end function

  recursive function StoreFrontInterface_jm_getTestFtpUserName_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestFtpUserName'
  end function

  recursive function StoreFrontInterface_jm_getTestFtpPassword_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTestFtpPassword'
  end function

  recursive function StoreFrontInterface_jm_getTimeCreated_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getTimeCreated'
  end function

  recursive function StoreFrontInterface_jm_getLastModified_0(this) result(jresult)
    class(StoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreFrontInterface.getLastModified'
  end function

  recursive subroutine StoreFrontInterface_jm_setName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setBasketName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setBasketName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setHomeHostName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setHomeHostName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setHomeHostNamePath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setHomeHostNamePath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setHostName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setHostName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setHostNamePath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setHostNamePath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestHomeHostName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestHomeHostName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestHomeHostNamePath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestHomeHostNamePath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestHostName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestHostName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestHostNamePath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestHostNamePath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setImagePath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setImagePath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setStaticPath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setStaticPath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setCategoryPath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setCategoryPath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setPackageLocation_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setPackageLocation'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setInventoryControl_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setInventoryControl'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setFtp_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setFtp'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setFtpPath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setFtpPath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setFtpUserName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setFtpUserName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setFtpPassword_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setFtpPassword'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestFtp_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestFtp'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestFtpPath_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestFtpPath'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestFtpUserName_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestFtpUserName'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTestFtpPassword_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTestFtpPassword'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setTimeCreated_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setTimeCreated'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_setLastModified_1(this, j_value)
    class(StoreFrontInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontInterface.setLastModified'
  end subroutine

  recursive subroutine StoreFrontInterface_jm_install_2(this, j_current, j_total)
    class(StoreFrontInterface), target :: this
    integer(4), value :: j_current
    integer(4), value :: j_total
    error stop 'AbstractMethodError: StoreFrontInterface.install'
  end subroutine
end module StoreFrontInterface_m

