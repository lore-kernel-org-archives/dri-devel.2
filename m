Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F238B606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFeuS2Yj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33FCC10F7CB;
	Mon, 14 Dec 2026 16:27:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A5CA10F7CF
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 16:26:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6E7642DFD;
 Mon, 14 Dec 2026 16:26:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45521F00936;
 Mon, 14 Dec 2026 16:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265605;
 bh=xf9LbdB0BAz3gocTka3+KqtCN/9l2FMVOR1+AwLU+sA=;
 h=Date:From:To:Cc:Subject;
 b=gFeuS2YjrcVS0wpaiCm4j5ZGKZo8MCo4VHzF5yn/WEa0oZnIk00pl7TLwdDpLz/W7
 i46mx8jVOnd4c+tXJJDs6ygt2wi6fikkcP2LKALWOQiY+LmnMbldc0msVrl0i4kQCm
 LfaIaD3I7d701hxbvqUt3my9IgF5iVfTe/HNZOfcOJlT8gXDaoaqNAq4H+DkkesLuo
 Et6WI482MPAMFL7PiAA1Nub1lADPXyv6RgME2hn2zMxHK/gxGRlk9YY2kzyzS4DgN7
 6IdFPucv/T5mN7bfp3FZz+hr6DQqkg11XhpBX1aOqE+sGHTdcrecDEwZpHuT2QFX0N
 grwjOQ9UI//1A==
Date: Mon, 14 Dec 2026 16:26:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>
Subject: linux-next: manual merge of the drm-tip tree with the rust tree
Message-ID: <ayAYwfckVFsvoKCT@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="NMz/VrCPif7kDDsm"
Content-Disposition: inline
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--NMz/VrCPif7kDDsm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-tip tree got a conflict in:

  drivers/gpu/drm/tyr/vm.rs

between commit:

  9a2099282b6ba ("rust: impl_flags: add conversion functions")

=66rom the rust tree and commit:

  3907aa0c69d4d ("drm/tyr: use VmMapFlags::all_bits() to validate map flags=
")

=66rom the drm-tip tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/tyr/vm.rs
index 0d6e841a31ed5,62d1d37db4139..0000000000000
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@@ -41,16 -41,16 +41,16 @@@ use kernel::
          ARM64LPAES1, //
      },
      new_mutex,
+     num::casts::FromSafeCast,
      prelude::*,
-     sizes::{
-         SZ_1G,
-         SZ_2M,
-         SZ_4K, //
+     ptr::{
+         Alignable,
+         Alignment, //
      },
+     sizes::SizeConstants,
      sync::{
          aref::ARef,
          Arc,
-         ArcBorrow,
          Mutex, //
      },
      uapi, //
@@@ -83,11 -83,13 +83,13 @@@ impl_flags!
      #[derive(Debug, Clone, Copy, PartialEq, Eq)]
      pub(crate) enum VmFlag {
          /// Map as read-only.
-         Readonly =3D uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BI=
ND_OP_MAP_READONLY as u32,
+         Readonly =3D
+             cv!(uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP=
_MAP_READONLY =3D> u32),
          /// Map as non-executable.
-         Noexec =3D uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND=
_OP_MAP_NOEXEC as u32,
+         Noexec =3D cv!(uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_=
BIND_OP_MAP_NOEXEC =3D> u32),
          /// Map as uncached.
-         Uncached =3D uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BI=
ND_OP_MAP_UNCACHED as u32,
+         Uncached =3D
+             cv!(uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP=
_MAP_UNCACHED =3D> u32),
      }
  );
 =20
@@@ -141,20 -143,33 +143,20 @@@ impl fmt::Display for VmMapFlags=20
      }
  }
 =20
 -impl TryFrom<u32> for VmMapFlags {
 -    type Error =3D Error;
 -
 -    fn try_from(value: u32) -> Result<Self, Self::Error> {
 -        let valid =3D Self::all_bits();
 -
 -        if value & !valid !=3D 0 {
 -            return Err(EINVAL);
 -        }
 -        Ok(Self(value))
 -    }
 -}
 -
  /// Arguments for a virtual memory map operation.
- struct VmMapArgs<'drm> {
+ struct VmMapArgs<'res> {
      /// Access permissions and caching behavior for the mapping.
      flags: VmMapFlags,
      /// GEM buffer object registered with the GPUVM framework.
-     vm_bo: ARef<GpuVmBo<GpuVmData<'drm>>>,
+     vm_bo: ARef<GpuVmBo<GpuVmData<'res>>>,
      /// Offset in bytes from the start of the buffer object.
      bo_offset: u64,
  }
 =20
  /// Type of virtual memory operation.
- enum VmOpType<'drm> {
+ enum VmOpType<'res> {
      /// Map a GEM buffer object into the virtual address space.
-     Map(VmMapArgs<'drm>),
+     Map(VmMapArgs<'res>),
      /// Unmap a region from the virtual address space.
      Unmap,
  }
@@@ -164,20 -179,20 +166,20 @@@
  /// VM operations may require allocating new GPUVA objects to track mappi=
ngs.
  /// To avoid allocation failures during the operation, preallocate the
  /// maximum number of GPUVAs that might be needed.
- struct VmOpResources<'drm> {
+ struct VmOpResources<'res> {
      /// Preallocated GPUVA objects for remap operations.
      ///
      /// Partial unmap requests or map requests overlapping existing mappi=
ngs
      /// will trigger a remap call, which needs to register up to three VA
      /// objects (one for the new mapping, and two for the previous and ne=
xt
      /// mappings).
-     preallocated_gpuvas: [Option<GpuVaAlloc<GpuVmData<'drm>>>; 3],
+     preallocated_gpuvas: [Option<GpuVaAlloc<GpuVmData<'res>>>; 3],
  }
 =20
  /// Request to execute a virtual memory operation.
- struct VmOpRequest<'drm> {
+ struct VmOpRequest<'res> {
      /// Request type.
-     op_type: VmOpType<'drm>,
+     op_type: VmOpType<'res>,
 =20
      /// Region of the virtual address space covered by this request.
      region: Range<u64>,
@@@ -205,18 -220,18 +207,18 @@@ enum PtOpType=20
  /// automatically flushes changes when dropped. It ensures that the
  /// Memory Management Unit (MMU) state is properly managed and Translation
  /// Lookaside Buffer (TLB) entries are flushed.
- pub(crate) struct PtUpdateContext<'ctx, 'drm> {
+ pub(crate) struct PtUpdateContext<'a, 'res> {
      /// Device used for DMA-mapping GEM shmem SG tables.
-     dev: &'ctx Device<Bound>,
+     dev: &'a Device<Bound>,
 =20
      /// Page table.
-     pt: &'ctx IoPageTable<'drm, ARM64LPAES1>,
+     pt: &'a IoPageTable<'res, ARM64LPAES1>,
 =20
      /// MMU manager.
-     mmu: &'ctx Mmu<'drm>,
+     mmu: &'a Mmu<'res>,
 =20
      /// Reference to the address space data to pass to the MMU functions.
-     as_data: &'ctx VmAsData<'drm>,
+     as_data: &'a VmAsData<'res>,
 =20
      /// Region of the virtual address space covered by this request.
      region: Range<u64>,
@@@ -225,24 -240,24 +227,24 @@@
      op_type: PtOpType,
 =20
      /// Preallocated resources that can be used when executing the reques=
t.
-     resources: &'ctx mut VmOpResources<'drm>,
+     resources: &'a mut VmOpResources<'res>,
  }
 =20
- impl<'ctx, 'drm> PtUpdateContext<'ctx, 'drm> {
+ impl<'a, 'res> PtUpdateContext<'a, 'res> {
      /// Creates a new page table update context.
      ///
      /// This prepares the MMU for a page table update.
      /// The context will automatically flush the TLB and
      /// complete the update when dropped.
      fn new(
-         dev: &'ctx Device<Bound>,
-         pt: &'ctx IoPageTable<'drm, ARM64LPAES1>,
-         mmu: &'ctx Mmu<'drm>,
-         as_data: &'ctx VmAsData<'drm>,
+         dev: &'a Device<Bound>,
+         pt: &'a IoPageTable<'res, ARM64LPAES1>,
+         mmu: &'a Mmu<'res>,
+         as_data: &'a VmAsData<'res>,
          region: Range<u64>,
          op_type: PtOpType,
-         resources: &'ctx mut VmOpResources<'drm>,
-     ) -> Result<PtUpdateContext<'ctx, 'drm>> {
+         resources: &'a mut VmOpResources<'res>,
+     ) -> Result<PtUpdateContext<'a, 'res>> {
          mmu.start_vm_update(as_data, &region)?;
 =20
          Ok(Self {
@@@ -257,7 -272,7 +259,7 @@@
      }
 =20
      /// Finds one of our pre-allocated VAs.
-     fn preallocated_gpuva(&mut self) -> Result<GpuVaAlloc<GpuVmData<'drm>=
>> {
+     fn preallocated_gpuva(&mut self) -> Result<GpuVaAlloc<GpuVmData<'res>=
>> {
          self.resources
              .preallocated_gpuvas
              .iter_mut()
@@@ -267,7 -282,7 +269,7 @@@
 =20
      /// Returns an unused GPUVA object to the preallocated pool.
      /// If the pool is already full, the unused allocation is simply drop=
ped.
-     fn return_preallocated_gpuva(&mut self, gpuva: GpuVaAlloc<GpuVmData<'=
drm>>) {
+     fn return_preallocated_gpuva(&mut self, gpuva: GpuVaAlloc<GpuVmData<'=
res>>) {
          if let Some(slot) =3D self
              .resources
              .preallocated_gpuvas
@@@ -277,6 -292,22 +279,22 @@@
              *slot =3D Some(gpuva);
          }
      }
+=20
+     /// Widens the AS lock to also cover `region`.
+     ///
+     /// A remap can rebuild fragments beyond the originally locked reques=
t,
+     /// so the lock is grown to the union of the two before those fragmen=
ts
+     /// are torn down. The locked region only ever grows, so several rema=
ps
+     /// in one unmap union onto a single widening lock.
+     fn extend_lock(&mut self, region: Range<u64>) -> Result {
+         let union =3D
+             u64::min(self.region.start, region.start)..u64::max(self.regi=
on.end, region.end);
+         if union !=3D self.region {
+             self.mmu.extend_vm_update(self.as_data, &union)?;
+             self.region =3D union;
+         }
+         Ok(())
+     }
  }
 =20
  impl Drop for PtUpdateContext<'_, '_> {
@@@ -295,88 -326,98 +313,98 @@@
  ///
  /// Implements [`DriverGpuVm`] to provide VM operation callbacks (map, un=
map, remap)
  /// and associated types for buffer objects, virtual addresses, and conte=
xts.
- pub(crate) struct GpuVmData<'drm> {
-     _phantom: PhantomData<&'drm ()>,
+ pub(crate) struct GpuVmData<'a> {
+     _phantom: PhantomData<&'a ()>,
+ }
+=20
+ /// Per-mapping private data stored on each `GpuVa`.
+ ///
+ /// A remap splits an existing mapping and may have to rebuild page-table
+ /// entries for the surviving fragments. Those fragments keep the protect=
ion
+ /// of the original mapping, so the protection flags are recorded here.
+ pub(crate) struct GpuVaData {
+     /// Memory protection flags of this mapping, as passed to `pt_map`.
+     prot: u32,
  }
 =20
  /// GPU virtual address space.
  ///
  /// Each VM can be mapped into a hardware address space slot.
  #[pin_data]
- pub(crate) struct Vm<'drm> {
+ pub(crate) struct Vm<'a, 'res> {
      /// Data referenced by an AS when the VM is active
-     as_data: Arc<VmAsData<'drm>>,
+     as_data: Arc<VmAsData<'res>>,
      /// MMU manager.
-     mmu: Arc<Mmu<'drm>>,
+     mmu: &'a Mmu<'res>,
      /// Parent device used for DMA mapping and page-table operations.
-     dev: &'drm Device<Bound>,
+     dev: &'res Device<Bound>,
      /// DRM GPUVM core for managing virtual address space.
      #[pin]
-     gpuvm_unique: Mutex<UniqueRefGpuVm<GpuVmData<'drm>>>,
+     gpuvm_unique: Mutex<UniqueRefGpuVm<GpuVmData<'res>>>,
      /// Non-core part of the GPUVM. Can be used for stuff that doesn't mo=
dify the
      /// internal mapping tree, like GpuVm::obtain()
-     gpuvm: ARef<GpuVm<GpuVmData<'drm>>>,
+     gpuvm: ARef<GpuVm<GpuVmData<'res>>>,
      /// VA range for this VM.
      va_range: Range<u64>,
  }
 =20
- impl<'drm> Vm<'drm> {
+ impl<'a, 'res> Vm<'a, 'res> {
      /// Creates a new GPU virtual address space.
      ///
      /// The VM is initialized with a page table configured according to t=
he GPU's
      /// address translation capabilities and registered with the GPUVM fr=
amework.
-     pub(crate) fn new(
-         dev: &'drm Device<Bound>,
-         ddev: &TyrDrmDevice,
-         mmu: ArcBorrow<'_, Mmu<'drm>>,
-         gpu_info: &GpuInfo,
-     ) -> Result<Arc<Vm<'drm>>> {
-         let mmu_features =3D MMU_FEATURES::from_raw(gpu_info.mmu_features=
);
-         let va_bits =3D mmu_features.va_bits().get();
-         let pa_bits =3D mmu_features.pa_bits().get();
+     pub(crate) fn new<'b>(
+         dev: &'res Device<Bound>,
+         ddev: &'b TyrDrmDevice,
+         mmu: &'a Mmu<'res>,
+         gpu_info: &'b GpuInfo,
+     ) -> impl PinInit<Self, Error> + 'b
+     where
+         'a: 'b,
+     {
+         pin_init::pin_init_scope(move || {
+             let mmu_features =3D MMU_FEATURES::from_raw(gpu_info.mmu_feat=
ures);
+             let va_bits =3D mmu_features.va_bits().get();
+             let pa_bits =3D mmu_features.pa_bits().get();
 =20
-         let range =3D 0..(1u64 << va_bits);
-         let reserve_range =3D 0..0u64;
+             let range =3D 0..(1u64 << va_bits);
+             let reserve_range =3D 0..0u64;
 =20
-         // dummy_obj is used to initialize the GPUVM tree.
-         let dummy_obj =3D gem::new_dummy_object(ddev).inspect_err(|e| {
-             dev_err!(dev, "Failed to create dummy GEM object: {:?}", e);
-         })?;
+             // dummy_obj is used to initialize the GPUVM tree.
+             let dummy_obj =3D gem::new_dummy_object(ddev).inspect_err(|e|=
 {
+                 dev_err!(dev, "Failed to create dummy GEM object: {:?}", =
e);
+             })?;
 =20
-         let gpuvm_unique =3D GpuVm::new::<Error, _>(
-             c"Tyr::GpuVm",
-             ddev,
-             &*dummy_obj,
-             range.clone(),
-             reserve_range,
-             GpuVmData::<'drm> {
-                 _phantom: PhantomData::<&()>,
-             },
-         )
-         .inspect_err(|e| {
-             dev_err!(dev, "Failed to create GpuVm: {:?}", e);
-         })?;
-         let gpuvm =3D ARef::from(&*gpuvm_unique);
+             let gpuvm_unique =3D GpuVm::new::<Error, _>(
+                 c"Tyr::GpuVm",
+                 ddev,
+                 &*dummy_obj,
+                 range.clone(),
+                 reserve_range,
+                 GpuVmData::<'res> {
+                     _phantom: PhantomData::<&()>,
+                 },
+             )
+             .inspect_err(|e| {
+                 dev_err!(dev, "Failed to create GpuVm: {:?}", e);
+             })?;
+             let gpuvm =3D ARef::from(&*gpuvm_unique);
 =20
-         let as_data =3D Arc::pin_init(VmAsData::new(&mmu, dev, va_bits, p=
a_bits), GFP_KERNEL)?;
+             let as_data =3D Arc::pin_init(VmAsData::new(mmu, dev, va_bits=
, pa_bits), GFP_KERNEL)?;
 =20
-         let vm =3D Arc::pin_init(
-             pin_init!(Self{
+             Ok(try_pin_init!(Self {
                  as_data,
                  dev,
-                 mmu: mmu.into(),
+                 mmu,
                  gpuvm,
                  gpuvm_unique <- new_mutex!(gpuvm_unique),
                  va_range: range,
-             }),
-             GFP_KERNEL,
-         )?;
-=20
-         Ok(vm)
+             }))
+         })
      }
 =20
      /// Returns the parent device used by this VM for DMA mapping and pag=
e-table operations.
-     pub(crate) fn dev(&self) -> &'drm Device<Bound> {
+     pub(crate) fn dev(&self) -> &'res Device<Bound> {
          self.dev
      }
 =20
@@@ -411,11 -452,11 +439,11 @@@
      ///
      /// This handles both map and unmap operations by coordinating betwee=
n the
      /// GPUVM framework and the hardware page table.
-     fn exec_op<'a>(
+     fn exec_op<'b>(
          &self,
-         gpuvm_unique: &mut UniqueRefGpuVm<GpuVmData<'drm>>,
-         req: VmOpRequest<'drm>,
-         resources: &'a mut VmOpResources<'drm>,
+         gpuvm_unique: &mut UniqueRefGpuVm<GpuVmData<'res>>,
+         req: VmOpRequest<'res>,
+         resources: &'b mut VmOpResources<'res>,
      ) -> Result {
          let pt =3D &self.as_data.page_table;
 =20
@@@ -424,7 -465,7 +452,7 @@@
                  let mut pt_upd =3D PtUpdateContext::new(
                      self.dev,
                      pt,
-                     &self.mmu,
+                     self.mmu,
                      &self.as_data,
                      req.region,
                      PtOpType::Map(PtMapArgs {
@@@ -446,7 -487,7 +474,7 @@@
                  let mut pt_upd =3D PtUpdateContext::new(
                      self.dev,
                      pt,
-                     &self.mmu,
+                     self.mmu,
                      &self.as_data,
                      req.region,
                      PtOpType::Unmap,
@@@ -478,9 -519,9 +506,9 @@@
          flags: VmMapFlags,
      ) -> Result {
          if map_size =3D=3D 0
-             || va % SZ_4K as u64 !=3D 0
-             || bo_offset % SZ_4K as u64 !=3D 0
-             || map_size % SZ_4K as u64 !=3D 0
+             || va % u64::SZ_4K !=3D 0
+             || bo_offset % u64::SZ_4K !=3D 0
+             || map_size % u64::SZ_4K !=3D 0
          {
              return Err(EINVAL);
          }
@@@ -511,9 -552,9 +539,9 @@@
          };
          let mut resources =3D VmOpResources {
              preallocated_gpuvas: [
-                 Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                 Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                 Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
+                 Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                 Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                 Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
              ],
          };
          let result =3D {
@@@ -532,7 -573,7 +560,7 @@@
      /// This removes any existing mappings in the specified range, freein=
g the
      /// virtual address space for reuse.
      pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
-         if size =3D=3D 0 || va % SZ_4K as u64 !=3D 0 || size % SZ_4K as u=
64 !=3D 0 {
+         if size =3D=3D 0 || va % u64::SZ_4K !=3D 0 || size % u64::SZ_4K !=
=3D 0 {
              return Err(EINVAL);
          }
 =20
@@@ -564,9 -605,9 +592,9 @@@
                  [None, None, None]
              } else {
                  [
-                     Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                     Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                     Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
+                     Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                     Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                     Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
                  ]
              },
          };
@@@ -582,13 -623,13 +610,13 @@@
      }
  }
 =20
- impl<'drm> DriverGpuVm for GpuVmData<'drm> {
+ impl<'a> DriverGpuVm for GpuVmData<'a> {
      type Driver =3D TyrDrmDriver;
      type Object =3D Bo;
      type VmBoData =3D ();
-     type VaData =3D ();
+     type VaData =3D GpuVaData;
      type SmContext<'ctx>
-         =3D PtUpdateContext<'ctx, 'drm>
+         =3D PtUpdateContext<'ctx, 'a>
      where
          Self: 'ctx;
 =20
@@@ -607,7 -648,7 +635,7 @@@
          // end of the GEM buffer itself.
          let gem_range_end =3D op.gem_offset().checked_add(op.length()).ok=
_or(EINVAL)?;
 =20
-         if gem_range_end > op.obj().size() as u64 {
+         if gem_range_end > u64::from_safe_cast(op.obj().size()) {
              dev_err!(
                  context.dev,
                  "Requested GEM range ends at {} which is beyond the GEM b=
uffer size {}",
@@@ -688,7 -729,7 +716,7 @@@
          }
 =20
          let gpuva =3D context.preallocated_gpuva()?;
-         let op =3D op.insert(gpuva, pin_init::init_zeroed());
+         let op =3D op.insert(gpuva, GpuVaData { prot });
 =20
          Ok(op)
      }
@@@ -736,10 -777,50 +764,50 @@@
              op.va_to_unmap().addr() + op.va_to_unmap().length()
          };
 =20
-         let unmap_length =3D unmap_end - unmap_start;
+         // The surviving fragments inherit the protection of the mapping =
being
+         // split.
+         let prot =3D op.va_to_unmap().data().prot;
 =20
-         if unmap_length > 0 {
-             let region =3D unmap_start..(unmap_start + unmap_length);
+         let block =3D Alignment::SZ_2M;
+         let aligned_start =3D unmap_start.align_down(block);
+         let aligned_end =3D unmap_end.align_up(block).ok_or(EINVAL)?;
+=20
+         // An end may only be expanded if the fragment the expansion swee=
ps and
+         // rebuilds is fully mapped and physically contiguous, because the
+         // rebuild maps it linearly from a single recovered address. A ge=
nuine
+         // 2MB block is always contiguous, so this never misses one and t=
he
+         // partial-block unmap can never reach arm-lpae. A fragmented reg=
ion is
+         // never expanded, so its sub-range unmap stays correct.
+         let head_paddr =3D match op.prev() {
+             Some(prev) if aligned_start < unmap_start && prev.addr() <=3D=
 aligned_start =3D> {
+                 contiguous_phys(context.pt, aligned_start..unmap_start)
+             }
+             _ =3D> None,
+         };
+         let tail_paddr =3D match op.next() {
+             Some(next) if aligned_end > unmap_end && next.addr() + next.l=
ength() >=3D aligned_end =3D> {
+                 contiguous_phys(context.pt, unmap_end..aligned_end)
+             }
+             _ =3D> None,
+         };
+=20
+         let region_start =3D if head_paddr.is_some() {
+             aligned_start
+         } else {
+             unmap_start
+         };
+         let region_end =3D if tail_paddr.is_some() {
+             aligned_end
+         } else {
+             unmap_end
+         };
+=20
+         let prev_va =3D context.preallocated_gpuva()?;
+         let next_va =3D context.preallocated_gpuva()?;
+=20
+         if region_end > region_start {
+             let region =3D region_start..region_end;
+             context.extend_lock(region.clone())?;
              pt_unmap(context.dev, context.pt, region.clone()).inspect_err=
(|e| {
                  dev_err!(
                      context.dev,
@@@ -751,14 -832,29 +819,29 @@@
              })?;
          }
 =20
-         let prev_va =3D context.preallocated_gpuva()?;
-         let next_va =3D context.preallocated_gpuva()?;
+         if let Some(head_paddr) =3D head_paddr {
+             pt_map(
+                 context.dev,
+                 context.pt,
+                 aligned_start,
+                 head_paddr,
+                 unmap_start - aligned_start,
+                 prot,
+             )?;
+         }
+         if let Some(tail_paddr) =3D tail_paddr {
+             pt_map(
+                 context.dev,
+                 context.pt,
+                 unmap_end,
+                 tail_paddr,
+                 aligned_end - unmap_end,
+                 prot,
+             )?;
+         }
 =20
-         let (op_remapped, remap_ret) =3D op.remap(
-             [prev_va, next_va],
-             pin_init::init_zeroed(),
-             pin_init::init_zeroed(),
-         );
+         let (op_remapped, remap_ret) =3D
+             op.remap([prev_va, next_va], GpuVaData { prot }, GpuVaData { =
prot });
 =20
          if let Some(unused_va) =3D remap_ret.unused_va {
              context.return_preallocated_gpuva(unused_va);
@@@ -768,6 -864,42 +851,42 @@@
      }
  }
 =20
+ /// Returns the base physical address of `range` if every 4KB page in it =
is
+ /// mapped and the whole range is physically contiguous, otherwise `None`.
+ ///
+ /// `range` is a sub-block fragment, so its length is below 2MB and the w=
alk
+ /// visits at most 511 pages.
+ fn contiguous_phys(pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>) =
-> Option<u64> {
+     let start_usize =3D usize::try_from(range.start).ok()?;
+=20
+     // SAFETY: The page table is exclusively accessed through the
+     // `&mut UniqueRefGpuVm` held under the `gpuvm_unique` mutex for the =
duration of
+     // the VM update, so no other io-pgtable operation runs concurrently.
+     let base =3D unsafe { pt.iova_to_phys(start_usize) }?;
+     // Expressly convert to u64 to work with arm 32-bit builds.
+     #[allow(clippy::useless_conversion)]
+     let base =3D u64::from(base);
+=20
+     let mut iova =3D range.start + u64::SZ_4K;
+     while iova < range.end {
+         let offset =3D iova - range.start;
+         let iova_usize =3D usize::try_from(iova).ok()?;
+         // SAFETY: The page table is exclusively accessed through the
+         // `&mut UniqueRefGpuVm` held under the `gpuvm_unique` mutex, so =
no
+         // concurrent io-pgtable operation runs.
+         let paddr =3D unsafe { pt.iova_to_phys(iova_usize) }?;
+         // Expressly convert to u64 to work with arm 32-bit builds.
+         #[allow(clippy::useless_conversion)]
+         let paddr =3D u64::from(paddr);
+         if paddr !=3D base + offset {
+             return None;
+         }
+         iova +=3D u64::SZ_4K;
+     }
+=20
+     Some(base)
+ }
+=20
  /// This function selects the largest supported block size (currently 4KB=
 or 2MB)
  /// that can be used for a mapping at the given address and size, respect=
ing alignment constraints.
  ///
@@@ -776,29 -908,36 +895,36 @@@
  /// can be mapped before we hit the 2MB boundary. Or, if mapping 2MB page=
s,
  /// figure out how many pages can be mapped before hitting the 1GB bounda=
ry
  /// Returns the page size (4KB or 2MB) and the number of pages that can b=
e mapped at that size.
- fn get_pgsize(addr: u64, size: u64) -> (u64, u64) {
+ fn get_pgsize(addr: u64, size: u64) -> (usize, usize) {
      // Get the distance to the next boundary of 2MB block
-     let blk_offset_2m =3D addr.wrapping_neg() % (SZ_2M as u64);
+     let blk_offset_2m =3D addr.wrapping_neg() % u64::SZ_2M;
 =20
      // Use 4K blocks if the address is not 2MB aligned, or we have less t=
han 2MB to map
-     if blk_offset_2m !=3D 0 || size < SZ_2M as u64 {
+     if blk_offset_2m !=3D 0 || size < u64::SZ_2M {
          let pgcount =3D if blk_offset_2m =3D=3D 0 {
-             size / SZ_4K as u64
+             size / u64::SZ_4K
          } else {
-             u64::min(blk_offset_2m, size) / SZ_4K as u64
+             u64::min(blk_offset_2m, size) / u64::SZ_4K
          };
-         return (SZ_4K as u64, pgcount);
+         // CAST: This path covers less than one 2MB block, so `pgcount` i=
s below 512.
+         #[expect(clippy::as_conversions)]
+         let pgcount =3D pgcount as usize;
+=20
+         return (usize::SZ_4K, pgcount);
      }
 =20
-     let blk_offset_1g =3D addr.wrapping_neg() % (SZ_1G as u64);
+     let blk_offset_1g =3D addr.wrapping_neg() % u64::SZ_1G;
      let blk_offset =3D if blk_offset_1g =3D=3D 0 {
-         SZ_1G as u64
+         u64::SZ_1G
      } else {
          blk_offset_1g
      };
-     let pgcount =3D u64::min(blk_offset, size) / SZ_2M as u64;
+     let pgcount =3D u64::min(blk_offset, size) / u64::SZ_2M;
+     // CAST: `blk_offset` is at most 1GB, so `pgcount` is at most 512.
+     #[expect(clippy::as_conversions)]
+     let pgcount =3D pgcount as usize;
 =20
-     (SZ_2M as u64, pgcount)
+     (usize::SZ_2M, pgcount)
  }
 =20
  /// Maps a physical address range into the page table at the specified vi=
rtual address.
@@@ -847,22 -986,18 +973,18 @@@ fn pt_map
              }
          };
 =20
+         // CAST: `PhysAddr` is as wide as a DMA address on the platforms =
we care about.
+         #[expect(clippy::as_conversions)]
+         let curr_paddr =3D curr_paddr as PhysAddr;
+=20
          // SAFETY:
          // No other io-pgtable operation can currently access this range =
because Tyr holds
          // the gpuvm_unique mutex for the entire sm_map() operation.
          // The addresses being mapped won't overlap any existing mappings=
 in this
          // page table because drm_gpuvm_sm_map() checks each requested ma=
pping and either unmaps
          // or remaps any overlap before creating the new mapping.
-         let (mapped, result) =3D unsafe {
-             pt.map_pages(
-                 curr_iova,
-                 curr_paddr as PhysAddr,
-                 pgsize as usize,
-                 pgcount as usize,
-                 prot,
-                 GFP_KERNEL,
-             )
-         };
+         let (mapped, result) =3D
+             unsafe { pt.map_pages(curr_iova, curr_paddr, pgsize, pgcount,=
 prot, GFP_KERNEL) };
 =20
          if let Err(e) =3D result {
              // If map_pages fails, mapped will be zero because the ARM LP=
AE backend
@@@ -882,7 -1017,7 +1004,7 @@@
              return Err(ENOMEM);
          }
 =20
-         segment_mapped +=3D mapped as u64;
+         segment_mapped +=3D u64::from_safe_cast(mapped);
      }
 =20
      Ok(segment_mapped)
@@@ -921,15 -1056,16 +1043,16 @@@ fn pt_unmap(dev: &Device, pt: &IoPageTa
          // We know that this page table has one or more consecutive mappi=
ngs
          // starting at `iova` with the total size of `pgcount * pgsize` b=
ecause
          // gpuvm callbacks provide exactly the range that was previously =
mapped.
-         let unmapped =3D unsafe { pt.unmap_pages(iova_usize, pgsize as us=
ize, pgcount as usize) };
+         let unmapped =3D unsafe { pt.unmap_pages(iova_usize, pgsize, pgco=
unt) };
 =20
          if unmapped =3D=3D 0 {
              dev_err!(dev, "Failed to unmap any bytes at iova {:#x}", iova=
_usize);
              return Err(EINVAL);
          }
 =20
-         bytes_left_to_unmap -=3D unmapped as u64;
-         iova +=3D unmapped as u64;
+         let unmapped =3D u64::from_safe_cast(unmapped);
+         bytes_left_to_unmap =3D bytes_left_to_unmap.checked_sub(unmapped)=
=2Eok_or(EINVAL)?;
+         iova +=3D unmapped;
      }
 =20
      Ok(())

--NMz/VrCPif7kDDsm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgGMAACgkQJNaLcl1U
h9Db4Qf/RuLhqVZ5YYFRCcY0pkyyFhgfMR1P4tEKymtvs8naeqj9cDGPI6AMaAon
n0aNnleB4izKAQ1vRcDIunXnPiAm7hUGYp0yLmMxToeGoHK7lj8YKSkoJorJEkf9
3T0RcLyb2PDJjfGXcDKi1/Cv2SMmdXelVGyA1hRgY+guldFYRhmzYIS/a5YDYV+a
h+5zLgx9Ma934l2KGg/sv1nDaxP2JwLXcBliYvv80Pjk3bJfs7nMUMilTcHZkTM2
HKbKEUAtfz9LWaon6WGm08ruS4KDuDFhvAdUS+EDtWC5ITWeYW8G7Ntot0gJzIev
pEr+7XwgwzyVaY3GHD455OaqSFBLrg==
=Y8QI
-----END PGP SIGNATURE-----

--NMz/VrCPif7kDDsm--
