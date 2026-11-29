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
! package org.allbinary.ai
module OptimizedArtificialIntelligenceLayerProcessorForCollid_2a797f16
  use JR_m
  use CollidableCompositeLayer_m
  use AllBinaryLayer_m
  use AllBinaryLayerManager_m
  use LayerProcessor_m
  use OptimizedArtificialIntelligenceLayerManager_m
  use ArtificialIntelligenceInterface_m
  implicit none

  type, extends(LayerProcessor) :: OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
  contains
    procedure :: jm_processAt_3 => OptimizedArtificialIntelligenceLayerProcessorForCollid_a1629531
    procedure :: jm_isProcessorLayer_1 => OptimizedArtificialIntelligenceLayerProcessorForCollid_1600b5c0
  end type


contains

  function OptimizedArtificialIntelligenceLayerProcessorForCollid_44dc38d2(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer)
      jresult => object
    end select
  end function

  recursive function OptimizedArtificialIntelligenceLayerProcessorForCollid_5747c21e() result(this)
    class(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer), pointer :: this
    allocate(this)
    this%jclass = 'OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer'
        continue ! super()
  end function

  recursive subroutine OptimizedArtificialIntelligenceLayerProcessorForCollid_a1629531(this, j_allBinaryLayerManager, j_layerInterface, j_index)
    class(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4), value :: j_index
    class(CollidableCompositeLayer), pointer :: j_artificialIntelligenceCompositeInterface
    class(ArtificialIntelligenceInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_artificialIntelligenceCompositeInterface => CollidableCompositeLayer_jcast(j_layerInterface)
        jtemp1 => j_artificialIntelligenceCompositeInterface%jm_getArtificialIntelligenceInterface_0()
        call jtemp1%jm_processAI_1(j_allBinaryLayerManager)
  end subroutine

  recursive function OptimizedArtificialIntelligenceLayerProcessorForCollid_1600b5c0(this, j_layerInterface) result(jresult)
    class(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer), target :: this
    class(AllBinaryLayer), target, optional :: j_layerInterface
    logical :: jresult
        if (j_layerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0()) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function
end module OptimizedArtificialIntelligenceLayerProcessorForCollid_2a797f16

function OptimizedArtificialIntelligenceLayerProcessorForCollid_61df52f8() result(this)
  use OptimizedArtificialIntelligenceLayerProcessorForCollid_2a797f16, only: JObject, OptimizedArtificialIntelligenceLayerProcessorForCollid_5747c21e
  implicit none
  class(JObject), pointer :: this
  this => OptimizedArtificialIntelligenceLayerProcessorForCollid_5747c21e()
end function

