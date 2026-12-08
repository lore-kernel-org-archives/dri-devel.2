Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B47B606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI+zDK0h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A24D410FA9E;
	Tue,  8 Dec 2026 13:44:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 690AC10FA9E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:43:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1F75611AD;
 Tue,  8 Dec 2026 13:43:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275981F00A04;
 Tue,  8 Dec 2026 13:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737433;
 bh=GHvC9WaX6hJC4VewlKOol6bwcA4wDo1rZ5vlEr/rm8E=;
 h=Date:From:To:Cc:Subject;
 b=YI+zDK0h66AQItMQVT/YWQS0sYD1Q0quj6e1V//r+VrQ9jFiR1lAnzUnB5+0UzBBy
 ltnFmfgfaARRPJrjmQA6ywVE32hTUkUKaxeMSSV0EbuuUAHyzLEQwXVtzOOBwVqZ5R
 YdiT05+raF0tVWpQs1cUaFFAX3qhE/dTOCNlNyVnPB4dFLNHAe0DwwauCPvPVTzkDA
 jN+mZBfyPr3BaGSsEuiTa6nLAcQlU9WBWIbX3tWeJjlVU9onx0o3LtyfV0n6Zw14UL
 PbpE/mKH8CurEPexNzMP0bKYLg4syLvnWIEErvcJtz6neHyMIOFJfj1C1qQBAVOxTx
 1ibGat0AD6ReQ==
Date: Tue, 8 Dec 2026 13:43:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Aveline Noir <jm5905938@gmail.com>,
 Benjamin Cheng <benjamin.cheng@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Horatio Zhang <hongkun.zhang@amd.com>,
 Ian Rogers <irogers@google.com>, Jesse Zhang <Jesse.Zhang@amd.com>,
 John Fisher <jfisher84@gmail.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 Sunil Khatri <sunil.khatri@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: linux-next: manual merge of the drm tree with the origin tree
Message-ID: <axgJk_jmwZad3j_t@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ZLZ/9d/I7DHApo67"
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ZLZ/9d/I7DHApo67
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got a conflict in:

  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c

between commits:

  2fb5a4572c769 ("drm/amdgpu: remove the now-redundant runtime SPM VMID upd=
ate")
  5d4a24ec3ba55 ("drm/amdgpu: fix amdgpu_vm_bo_insert_map to let bo gets up=
date")
  f64ad63b551bf ("drm/amdgpu: identify the root PD by pointer in amdgpu_vm_=
bo_needs_update")
  ba56c52af8fd8 ("drm/amdgpu: bind the SPM VMID's page table to the reservi=
ng VM")
  3ea615c8dc434 ("drm/amdgpu: rename amdgpu_vmid_alloc/free_reserved to _sp=
m")
  9ec91b35baba4 ("drm/amdgpu: wait for pending page table updates before sw=
itching a VM to CPU updates")
  e419e52cad769 ("drm/amdgpu: skip the PASID TLB fence for the UALink NPA V=
M")
  22763a52e0894 ("drm/amdgpu: keep PRT mappings off the VM state lists agai=
n")
  55ca06a52a091 ("drm/amdgpu: don't wait for the SPM VMID's jobs under the =
VMID manager lock")
  d6048b741ad18 ("drm/amdgpu: clear vm pts upon a vm->generation mismatch")
  d397f95f63cc0 ("drm/amdgpu: rewrite all PTEs of the BOs after a VM reset")
  892f46c7ae709 ("drm/amdgpu: fix TLB invalidation fence handling v4")
  2f538f57501a7 ("drm/amdgpu: fix the error handling of amdgpu_vm_init_enti=
ties()")
  75cf2be28b95d ("drm/amdgpu: don't take a per VM kernel BO for a page tabl=
e")
  3940c19c6371c ("drm/amdgpu: clear the entire mapping when partially unmap=
ping")
  1686421350c18 ("drm/amdkfd: preserve the byte address when removing retry=
 faults")
  b03a5b1e3cce7 ("drm/amdgpu: fix NULL deref in error path")
  d2a44d97c3c68 ("drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_l=
ock_pd")
  74cbb11c96b95 ("drm/amdgpu/vm: stop using amdgpu_bo_fence")
  8c0cb48e0ce27 ("drm/amdgpu: initialize r in amdgpu_vm_bo_update()")
  2d5be782e120d ("drm/amdgpu: unlink userptr bo_vas under the notifier_lock=
")
  549d9688bf8f1 ("drm/amdgpu: clear root PT after setting vm->is_npa =3D tr=
ue")
  d4d073a5b61e7 ("drm/amdgpu: Unbind SPM VMID before freeing VM page tables=
")
  c3645daaf2668 ("drm/amdgpu: Make first-level trap state GPUVM-owned")

=66rom the drm tree and commits:

  e441fff5cfd47 ("drm/amdgpu: clear root PT after setting vm->is_npa =3D tr=
ue")
  07b8608a4c356 ("drm/amdgpu: unlink userptr bo_vas under the notifier_lock=
")
  a66d93ac6e1cc ("drm/amdgpu: initialize r in amdgpu_vm_bo_update()")
  27612b9588d38 ("drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_l=
ock_pd")
  677cb870c2be3 ("drm/amdgpu: fix NULL deref in error path")
  f37d2c36832eb ("drm/amdkfd: preserve the byte address when removing retry=
 faults")
  8b899b15cb3f2 ("drm/amdgpu: clear the entire mapping when partially unmap=
ping")
  566ed98e48be7 ("drm/amdgpu: fix TLB invalidation fence handling v4")
  de0f2a6eabd01 ("drm/amdgpu: fix the error handling of amdgpu_vm_init_enti=
ties()")

=66rom the origin tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 3a3c101d32f38,1a90f1b057ce8..0000000000000
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@@ -45,6 -45,7 +45,7 @@@
  #include "amdgpu_xgmi.h"
  #include "amdgpu_dma_buf.h"
  #include "amdgpu_res_cursor.h"
+ #include "amdgpu_trap.h"
  #include "kfd_svm.h"
 =20
  /**
@@@ -162,7 -163,7 +163,7 @@@ amdgpu_vm_bo_lock_lists(struct amdgpu_v
  		/* No extra locking needed, protected by the root PD resv lock */
  		amdgpu_vm_assert_locked(vm);
 =20
- 		if (bo->tbo.type =3D=3D ttm_bo_type_kernel)
+ 		if (amdgpu_bo_is_vm_bo(bo))
  			return &vm->kernel;
 =20
  		return &vm->always_valid;
@@@ -230,7 -231,7 +231,7 @@@ static void amdgpu_vm_bo_needs_update(s
  	 * idle state.
  	 */
  	lists =3D amdgpu_vm_bo_lock_lists(vm_bo);
- 	if (bo && bo->tbo.type =3D=3D ttm_bo_type_kernel && !bo->parent) {
+ 	if (bo =3D=3D vm_bo->vm->root.bo) {
  		vm_bo->moved =3D false;
  		list_move(&vm_bo->vm_status, &lists->idle);
  	} else {
@@@ -584,6 -585,41 +585,41 @@@ uint64_t amdgpu_vm_generation(struct am
  	return result;
  }
 =20
+ /**
+  * amdgpu_vm_spm_update - bind the SPM VMID's page table base to @vm
+  *
+  * @adev: amdgpu device pointer
+  * @vm: vm to check against the SPM reservation
+  *
+  * The SPM VMID is fixed (adev->vm_manager.spm_vmid), so its page-table-b=
ase
+  * register must track whichever VM currently holds the reservation inste=
ad
+  * of being set per-job like a normal VMID. Bind it to @vm's real root PD
+  * address if @vm holds the reservation; otherwise do nothing, since @vm =
is
+  * not the one that could legitimately change the current binding.
+  *
+  * @vm's root PD must be locked by the caller.
+  */
+ void amdgpu_vm_spm_update(struct amdgpu_device *adev, struct amdgpu_vm *v=
m)
+ {
+ 	struct amdgpu_kq_vmid_mgr *id_mgr =3D
+ 		&adev->vm_manager.id_mgr[AMDGPU_GFXHUB(0)];
+ 	uint64_t pd_addr;
+=20
+ 	if (!adev->vm_manager.spm_vmid || !adev->gfxhub.funcs)
+ 		return;
+=20
+ 	mutex_lock(&id_mgr->lock);
+ 	if (vm->reserved_vmid[AMDGPU_GFXHUB(0)] !=3D
+ 	    &id_mgr->ids[adev->vm_manager.spm_vmid] || !amdgpu_vm_ready(vm)) {
+ 		mutex_unlock(&id_mgr->lock);
+ 		return;
+ 	}
+=20
+ 	pd_addr =3D amdgpu_gmc_pd_addr(vm->root.bo);
+ 	amdgpu_gmc_bind_vmid(adev, AMDGPU_GFXHUB(0), adev->vm_manager.spm_vmid, =
pd_addr);
+ 	mutex_unlock(&id_mgr->lock);
+ }
+=20
  /**
   * amdgpu_vm_validate - validate evicted BOs tracked in the VM
   *
@@@ -611,7 -647,6 +647,6 @@@ int amdgpu_vm_validate(struct amdgpu_de
 =20
  	dma_resv_assert_held(vm->root.bo->tbo.base.resv);
  	if (vm->generation !=3D new_vm_generation) {
- 		vm->generation =3D new_vm_generation;
  		amdgpu_vm_bo_reset_state_machine(vm);
  		amdgpu_vm_fini_entities(vm);
  		r =3D amdgpu_vm_init_entities(adev, vm);
@@@ -626,9 -661,18 +661,18 @@@
 =20
  		vm->update_funcs->map_table(to_amdgpu_bo_vm(bo_base->bo));
  		bo_base->moved =3D true;
+=20
+ 		if (vm->generation !=3D new_vm_generation) {
+ 			r =3D amdgpu_vm_pt_clear(adev, vm, to_amdgpu_bo_vm(bo_base->bo), false=
);
+ 			if (r)
+ 				return r;
+ 		}
+=20
  		amdgpu_vm_bo_needs_update(bo_base);
  	}
 =20
+ 	vm->generation =3D new_vm_generation;
+=20
  	/*
  	 * As soon as all page tables are in place we can start updating them
  	 * again.
@@@ -782,14 -826,12 +826,12 @@@ bool amdgpu_vm_need_pipeline_sync(struc
   * @ring: ring to use for flush
   * @job:  related job
   * @need_pipe_sync: is pipe sync needed
-  * @emit_spm_needed: does the caller need to emit spm
   * @emit_gds_needed: does the caller need to emit gds
   *
   * Emit a VM flush when it is necessary.
   */
  void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
- 		     bool *need_pipe_sync, bool *emit_spm_needed,
- 		     bool *emit_gds_needed)
+ 		     bool *need_pipe_sync, bool *emit_gds_needed)
  {
  	struct amdgpu_device *adev =3D ring->adev;
  	struct amdgpu_isolation *isolation =3D
@@@ -798,8 -840,6 +840,6 @@@
  	unsigned vmhub =3D ring->vm_hub;
  	struct amdgpu_kq_vmid_mgr *id_mgr =3D &adev->vm_manager.id_mgr[vmhub];
  	struct amdgpu_vmid *id =3D &id_mgr->ids[job->vmid];
- 	bool spm_update_needed =3D adev->gfx.rlc.funcs->update_spm_vmid &&
- 		job->spm_update_needed;
  	bool gds_switch_needed =3D ring->funcs->emit_gds_switch &&
  		job->gds_switch_needed;
  	bool vm_flush_needed =3D job->vm_needs_flush;
@@@ -813,7 -853,6 +853,6 @@@
  		gds_switch_needed =3D true;
  		vm_flush_needed =3D true;
  		pasid_mapping_needed =3D true;
- 		spm_update_needed =3D true;
  	}
 =20
  	mutex_lock(&id_mgr->lock);
@@@ -823,7 -862,6 +862,6 @@@
  	mutex_unlock(&id_mgr->lock);
 =20
  	gds_switch_needed &=3D !!ring->funcs->emit_gds_switch;
- 	spm_update_needed &=3D !!adev->gfx.rlc.funcs->update_spm_vmid;
  	vm_flush_needed &=3D !!ring->funcs->emit_vm_flush  &&
  			job->vm_pd_addr !=3D AMDGPU_BO_INVALID_OFFSET;
  	pasid_mapping_needed &=3D adev->gmc.gmc_funcs->emit_pasid_mapping &&
@@@ -837,10 -875,6 +875,6 @@@
  	emit_fence =3D vm_flush_needed || pasid_mapping_needed ||
  		cleaner_shader_needed;
 =20
- 	*emit_spm_needed =3D spm_update_needed;
- 	if (spm_update_needed && emit_fence)
- 		*emit_spm_needed =3D false;
-=20
  	*emit_gds_needed =3D gds_switch_needed;
  	if (gds_switch_needed && emit_fence)
  		*emit_gds_needed =3D false;
@@@ -880,9 -914,6 +914,6 @@@
  	if (pasid_mapping_needed)
  		amdgpu_gmc_emit_pasid_mapping(ring, job->vmid, job->pasid);
 =20
- 	if (spm_update_needed)
- 		adev->gfx.rlc.funcs->update_spm_vmid(adev, ring->xcc_id, ring, job->vmi=
d);
-=20
  	if (gds_switch_needed)
  		amdgpu_ring_emit_gds_switch(ring, job->vmid, job->gds_base,
  						    job->gds_size, job->gws_base,
@@@ -1189,7 -1220,8 +1220,8 @@@ int amdgpu_vm_update_range(struct amdgp
  	if (!unlocked && !dma_fence_is_signaled(vm->last_unlocked)) {
  		struct dma_fence *tmp =3D dma_fence_get_stub();
 =20
- 		amdgpu_bo_fence(vm->root.bo, vm->last_unlocked, true);
+ 		dma_resv_add_fence(vm->root.bo->tbo.base.resv, vm->last_unlocked,
+ 				   DMA_RESV_USAGE_BOOKKEEP);
  		swap(vm->last_unlocked, tmp);
  		dma_fence_put(tmp);
  	}
@@@ -1815,7 -1847,6 +1847,6 @@@ static void amdgpu_vm_bo_insert_map(str
  				    struct amdgpu_bo_va_mapping *mapping)
  {
  	struct amdgpu_vm *vm =3D bo_va->base.vm;
- 	struct amdgpu_bo *bo =3D bo_va->base.bo;
 =20
  	mapping->bo_va =3D bo_va;
  	list_add(&mapping->list, &bo_va->invalids);
@@@ -1824,7 -1855,8 +1855,8 @@@
  	if (mapping->flags & AMDGPU_VM_PAGE_PRT)
  		amdgpu_vm_prt_get(adev);
 =20
- 	if (amdgpu_vm_is_bo_always_valid(vm, bo) && !bo_va->base.moved)
+ 	/* PRT mappings have no BO and are kept off the state lists */
+ 	if (bo_va->base.bo && !bo_va->base.moved)
  		amdgpu_vm_bo_needs_update(&bo_va->base);
 =20
  	trace_amdgpu_vm_bo_map(bo_va, mapping);
@@@ -2623,6 -2655,7 +2655,7 @@@ void amdgpu_vm_set_task_info(struct amd
  int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
  		   int32_t xcp_id)
  {
+ 	struct amdgpu_bo_va_mapping *mapping, *tmp;
  	struct amdgpu_bo *root_bo;
  	struct amdgpu_bo_vm *root;
  	int r, i;
@@@ -2631,6 -2664,8 +2664,8 @@@
  	for (i =3D 0; i < AMDGPU_MAX_VMHUBS; i++)
  		vm->reserved_vmid[i] =3D NULL;
 =20
+ 	vm->trap_obj =3D NULL;
+=20
  	amdgpu_vm_bo_status_init(&vm->kernel);
  	amdgpu_vm_bo_status_init(&vm->always_valid);
  	spin_lock_init(&vm->individual_lock);
@@@ -2698,10 -2733,28 +2733,28 @@@
  		dev_dbg(adev->dev, "Failed to create task info for VM\n");
 =20
  	amdgpu_bo_unreserve(vm->root.bo);
+=20
+ 	if (amdgpu_trap_is_enabled(adev)) {
+ 		r =3D amdgpu_trap_alloc(adev, vm, &vm->trap_obj);
+ 		if (r)
+ 			goto error_free_trap;
+ 	}
+=20
  	amdgpu_bo_unref(&root_bo);
 =20
  	return 0;
 =20
+ error_free_trap:
+ 	amdgpu_bo_reserve(root_bo, true);
+=20
+ 	list_for_each_entry_safe(mapping, tmp, &vm->freed, list) {
+ 		list_del(&mapping->list);
+ 		amdgpu_vm_free_mapping(adev, vm, mapping, NULL);
+ 	}
+=20
+ 	amdgpu_vm_put_task_info(vm->task_info);
+ 	dma_fence_put(vm->last_update);
+=20
  error_free_root:
  	amdgpu_vm_pt_free_root(adev, vm);
  	amdgpu_bo_unreserve(root_bo);
@@@ -2867,8 -2920,21 +2920,21 @@@ void amdgpu_vm_fini(struct amdgpu_devic
 =20
  	amdgpu_amdkfd_gpuvm_destroy_cb(adev, vm);
 =20
+ 	/*
+ 	 * Free trap state before reserving root. amdgpu_trap_free()
+ 	 * uses drm_exec to lock the page directory internally; calling
+ 	 * it after amdgpu_bo_reserve(root) would deadlock on the same
+ 	 * ww_mutex.
+ 	 */
+ 	if (vm->trap_obj)
+ 		amdgpu_trap_free(adev, vm, &vm->trap_obj);
+=20
  	root =3D amdgpu_bo_ref(vm->root.bo);
  	amdgpu_bo_reserve(root, true);
+ 	/* Wait for the jobs which might still use the reserved VMID */
+ 	if (vm->reserved_vmid[AMDGPU_GFXHUB(0)])
+ 		dma_resv_wait_timeout(root->tbo.base.resv, DMA_RESV_USAGE_READ,
+ 				      false, MAX_SCHEDULE_TIMEOUT);
  	dma_fence_wait(vm->last_unlocked, false);
  	dma_fence_put(vm->last_unlocked);
  	dma_fence_wait(vm->last_seq_flush, false);
@@@ -2878,6 -2944,13 +2944,13 @@@
  	dma_fence_put(vm->last_seq_flush);
  	dma_fence_put(vm->last_tlb_inv);
 =20
+ 	/*
+ 	 * Unbind the fixed SPM VMID before freeing the root page table.
+ 	 * This also invalidates translations cached for that VMID.
+ 	 */
+ 	for (i =3D 0; i < AMDGPU_MAX_VMHUBS; i++)
+ 		amdgpu_vmid_free_spm(adev, vm, i);
+=20
  	list_for_each_entry_safe(mapping, tmp, &vm->freed, list) {
  		if (mapping->flags & AMDGPU_VM_PAGE_PRT && prt_fini_needed) {
  			amdgpu_vm_prt_fini(adev, vm);
@@@ -2909,10 -2982,6 +2982,6 @@@
 =20
  	dma_fence_put(vm->last_update);
 =20
- 	for (i =3D 0; i < AMDGPU_MAX_VMHUBS; i++) {
- 		amdgpu_vmid_free_reserved(adev, vm, i);
- 	}
-=20
  	ttm_lru_bulk_move_fini(&adev->mman.bdev, &vm->lru_bulk_move);
 =20
  	if (!amdgpu_vm_stats_is_zero(vm)) {
@@@ -3009,12 -3078,30 +3078,30 @@@ int amdgpu_vm_ioctl(struct drm_device *
  		return -EINVAL;
 =20
  	switch (args->in.op) {
- 	case AMDGPU_VM_OP_RESERVE_VMID:
+ 	case AMDGPU_VM_OP_RESERVE_VMID: {
+ 		int r;
+=20
  		/* We only have requirement to reserve vmid from gfxhub */
- 		return amdgpu_vmid_alloc_reserved(adev, vm, AMDGPU_GFXHUB(0));
- 	case AMDGPU_VM_OP_UNRESERVE_VMID:
- 		amdgpu_vmid_free_reserved(adev, vm, AMDGPU_GFXHUB(0));
+ 		r =3D amdgpu_vmid_alloc_spm(adev, vm, AMDGPU_GFXHUB(0));
+ 		if (!r && !amdgpu_bo_reserve(vm->root.bo, true)) {
+ 			amdgpu_vm_spm_update(adev, vm);
+ 			amdgpu_bo_unreserve(vm->root.bo);
+ 		}
+ 		return r;
+ 	}
+ 	case AMDGPU_VM_OP_UNRESERVE_VMID: {
+ 		struct amdgpu_bo *root =3D vm->root.bo;
+=20
+ 		amdgpu_bo_reserve(root, true);
+ 		/* Wait for the jobs which might still use the reserved VMID */
+ 		if (vm->reserved_vmid[AMDGPU_GFXHUB(0)])
+ 			dma_resv_wait_timeout(root->tbo.base.resv,
+ 					      DMA_RESV_USAGE_READ, false,
+ 					      MAX_SCHEDULE_TIMEOUT);
+ 		amdgpu_vmid_free_spm(adev, vm, AMDGPU_GFXHUB(0));
+ 		amdgpu_bo_unreserve(root);
  		break;
+ 	}
  	default:
  		return -EINVAL;
  	}

--ZLZ/9d/I7DHApo67
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYCZIACgkQJNaLcl1U
h9Aiowf7B3fiMbJaZPWukoc8Z3kr1GxY2QydxKCIe5usTKGy8IUpGU7dlbGvhs/X
rS1vaLIPa1YzFVG0Ke60zrWSgJOYSZZOWEFG+LRM7fR4c/LawZD3jeJUJB+9zi4Q
22r9+E8LuJNrlEhGG0f/HXSRNA+pNNGbj+KUcP36+9/h4mNTWrbgIb/il4TbYfdN
5Up+vMOdOIpDdTK7QNH6XkjnbshEuleY/rCnRZrkMNy2ZxTO5FYZSzl5ndEit/Jv
kLMh4suTC56vYfNe+PHqVSaubKap0ymTPc9HrUuM4PPt/AOFUPV+3UkXfGcVC/5P
yD/dDZOSsryW8aVECkYWcSttYSst7A==
=IvAv
-----END PGP SIGNATURE-----

--ZLZ/9d/I7DHApo67--
