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
! package org.allbinary.business.advertisement.area
module AdvertisementAreaConstraints_m
  use JR_m
  use DomSearchHelper_m
  use DisplayInBrowserContraints_m
  use DisplayInBrowserContraintsInterface_m
  use TwoDimensionalConstraint_m
  use TwoDimensionalConstraintInterface_m
  use Document_m
  use Node_m
  use AdvertisementAreaConstraintsInterface_m
  use AdvertisementAreaData_m
  implicit none

  type, extends(AdvertisementAreaConstraintsInterface) :: AdvertisementAreaConstraints
    class(DisplayInBrowserContraintsInterface), pointer :: f_displayInBrowserContraintsInterface => null()
    class(TwoDimensionalConstraintInterface), pointer :: f_twoDimensionConstraintsInterface => null()
  contains
    procedure :: jm_setDisplayInBrowserContraints_1 => AdvertisementAreaConstraints_jm_setDisplayInBrowserContraints_1
    procedure :: jm_getTwoDimensionContraints_1 => AdvertisementAreaConstraints_jm_getTwoDimensionContraints_1
    procedure :: jm_getDisplayInBrowserContraints_0 => AdvertisementAreaConstraints_jm_getDisplayInBrowserContraints_0
    procedure :: jm_getTwoDimensionContraints_0 => AdvertisementAreaConstraints_jm_getTwoDimensionContraints_0
  end type


contains

  function AdvertisementAreaConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreaConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreaConstraints)
      jresult => object
    end select
  end function

  recursive function AdvertisementAreaConstraints_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(AdvertisementAreaConstraints), pointer :: this
    class(Node), pointer :: j_node
    class(AdvertisementAreaData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AdvertisementAreaConstraints'
    
    
        jtemp1 => AdvertisementAreaData_jm_getInstance_0()
        j_node => DomSearchHelper_jm_getNode_2(jtemp1%f_NAME, j_document%jm_getChildNodes_0())
        this%f_displayInBrowserContraintsInterface => DisplayInBrowserContraints_jnew_1(j_node)
        this%f_twoDimensionConstraintsInterface => TwoDimensionalConstraint_jnew_1(j_node)
  end function

  recursive subroutine AdvertisementAreaConstraints_jm_setDisplayInBrowserContraints_1(this, j_displayInBrowserContraintsInterface)
    class(AdvertisementAreaConstraints), target :: this
    class(DisplayInBrowserContraintsInterface), target, optional :: j_displayInBrowserContraintsInterface
        this%f_displayInBrowserContraintsInterface => j_displayInBrowserContraintsInterface
  end subroutine

  recursive subroutine AdvertisementAreaConstraints_jm_getTwoDimensionContraints_1(this, j_twoDimensionConstraintsInterface)
    class(AdvertisementAreaConstraints), target :: this
    class(TwoDimensionalConstraintInterface), target, optional :: j_twoDimensionConstraintsInterface
        this%f_twoDimensionConstraintsInterface => j_twoDimensionConstraintsInterface
  end subroutine

  recursive function AdvertisementAreaConstraints_jm_getDisplayInBrowserContraints_0(this) result(jresult)
    class(AdvertisementAreaConstraints), target :: this
    class(DisplayInBrowserContraintsInterface), pointer :: jresult
        jresult => this%f_displayInBrowserContraintsInterface
        return
  end function

  recursive function AdvertisementAreaConstraints_jm_getTwoDimensionContraints_0(this) result(jresult)
    class(AdvertisementAreaConstraints), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
        jresult => this%f_twoDimensionConstraintsInterface
        return
  end function
end module AdvertisementAreaConstraints_m

