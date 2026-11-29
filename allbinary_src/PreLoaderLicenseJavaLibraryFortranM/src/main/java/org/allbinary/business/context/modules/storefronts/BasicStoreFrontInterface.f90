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
! package org.allbinary.business.context.modules.storefronts
module BasicStoreFrontInterface_m
  use JR_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: BasicStoreFrontInterface
  contains
    procedure :: jm_getTestHtmlPath_0 => BasicStoreFrontInterface_jm_getTestHtmlPath_0
    procedure :: jm_getCurrentHostName_0 => BasicStoreFrontInterface_jm_getCurrentHostName_0
    procedure :: jm_getCurrentHostNamePath_0 => BasicStoreFrontInterface_jm_getCurrentHostNamePath_0
    procedure :: jm_getCurrentHomeHostName_0 => BasicStoreFrontInterface_jm_getCurrentHomeHostName_0
    procedure :: jm_getCurrentHomeHostNamePath_0 => BasicStoreFrontInterface_jm_getCurrentHomeHostNamePath_0
    procedure :: jm_getName_0 => BasicStoreFrontInterface_jm_getName_0
    procedure :: jm_getUserName_0 => BasicStoreFrontInterface_jm_getUserName_0
    procedure :: jm_getBasketName_0 => BasicStoreFrontInterface_jm_getBasketName_0
    procedure :: jm_getHomeHostName_0 => BasicStoreFrontInterface_jm_getHomeHostName_0
    procedure :: jm_getHomeHostNamePath_0 => BasicStoreFrontInterface_jm_getHomeHostNamePath_0
    procedure :: jm_getHostName_0 => BasicStoreFrontInterface_jm_getHostName_0
    procedure :: jm_getHostNamePath_0 => BasicStoreFrontInterface_jm_getHostNamePath_0
    procedure :: jm_getTestHomeHostName_0 => BasicStoreFrontInterface_jm_getTestHomeHostName_0
    procedure :: jm_getTestHomeHostNamePath_0 => BasicStoreFrontInterface_jm_getTestHomeHostNamePath_0
    procedure :: jm_getTestHostName_0 => BasicStoreFrontInterface_jm_getTestHostName_0
    procedure :: jm_getTestHostNamePath_0 => BasicStoreFrontInterface_jm_getTestHostNamePath_0
    procedure :: jm_getStaticPath_0 => BasicStoreFrontInterface_jm_getStaticPath_0
    procedure :: jm_getCategoryPath_0 => BasicStoreFrontInterface_jm_getCategoryPath_0
    procedure :: jm_getSubStores_0 => BasicStoreFrontInterface_jm_getSubStores_0
    procedure :: jm_getTagLocation_0 => BasicStoreFrontInterface_jm_getTagLocation_0
    procedure :: jm_getPackageLocation_0 => BasicStoreFrontInterface_jm_getPackageLocation_0
    procedure :: jm_getInventoryControl_0 => BasicStoreFrontInterface_jm_getInventoryControl_0
    procedure :: jm_getFtp_0 => BasicStoreFrontInterface_jm_getFtp_0
    procedure :: jm_getFtpPath_0 => BasicStoreFrontInterface_jm_getFtpPath_0
    procedure :: jm_getFtpUserName_0 => BasicStoreFrontInterface_jm_getFtpUserName_0
    procedure :: jm_getFtpPassword_0 => BasicStoreFrontInterface_jm_getFtpPassword_0
    procedure :: jm_getTestFtp_0 => BasicStoreFrontInterface_jm_getTestFtp_0
    procedure :: jm_getTestFtpPath_0 => BasicStoreFrontInterface_jm_getTestFtpPath_0
    procedure :: jm_getTestFtpUserName_0 => BasicStoreFrontInterface_jm_getTestFtpUserName_0
    procedure :: jm_getTestFtpPassword_0 => BasicStoreFrontInterface_jm_getTestFtpPassword_0
    procedure :: jm_getTimeCreated_0 => BasicStoreFrontInterface_jm_getTimeCreated_0
    procedure :: jm_getLastModified_0 => BasicStoreFrontInterface_jm_getLastModified_0
  end type


contains

  function BasicStoreFrontInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicStoreFrontInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicStoreFrontInterface)
      jresult => object
    end select
  end function

  function BasicStoreFrontInterface_jnew_0() result(this)
    class(BasicStoreFrontInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicStoreFrontInterface'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestHtmlPath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestHtmlPath'
  end function

  recursive function BasicStoreFrontInterface_jm_getCurrentHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getCurrentHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getCurrentHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getCurrentHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getCurrentHomeHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getCurrentHomeHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getCurrentHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getCurrentHomeHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getName'
  end function

  recursive function BasicStoreFrontInterface_jm_getUserName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getUserName'
  end function

  recursive function BasicStoreFrontInterface_jm_getBasketName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getBasketName'
  end function

  recursive function BasicStoreFrontInterface_jm_getHomeHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getHomeHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getHomeHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestHomeHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestHomeHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestHomeHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestHostName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestHostName'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestHostNamePath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestHostNamePath'
  end function

  recursive function BasicStoreFrontInterface_jm_getStaticPath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getStaticPath'
  end function

  recursive function BasicStoreFrontInterface_jm_getCategoryPath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getCategoryPath'
  end function

  recursive function BasicStoreFrontInterface_jm_getSubStores_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getSubStores'
  end function

  recursive function BasicStoreFrontInterface_jm_getTagLocation_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTagLocation'
  end function

  recursive function BasicStoreFrontInterface_jm_getPackageLocation_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getPackageLocation'
  end function

  recursive function BasicStoreFrontInterface_jm_getInventoryControl_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getInventoryControl'
  end function

  recursive function BasicStoreFrontInterface_jm_getFtp_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getFtp'
  end function

  recursive function BasicStoreFrontInterface_jm_getFtpPath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getFtpPath'
  end function

  recursive function BasicStoreFrontInterface_jm_getFtpUserName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getFtpUserName'
  end function

  recursive function BasicStoreFrontInterface_jm_getFtpPassword_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getFtpPassword'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestFtp_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestFtp'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestFtpPath_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestFtpPath'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestFtpUserName_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestFtpUserName'
  end function

  recursive function BasicStoreFrontInterface_jm_getTestFtpPassword_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTestFtpPassword'
  end function

  recursive function BasicStoreFrontInterface_jm_getTimeCreated_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getTimeCreated'
  end function

  recursive function BasicStoreFrontInterface_jm_getLastModified_0(this) result(jresult)
    class(BasicStoreFrontInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicStoreFrontInterface.getLastModified'
  end function
end module BasicStoreFrontInterface_m

