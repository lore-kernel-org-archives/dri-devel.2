Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272FC606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/ffO2Lr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93ED5112AC7;
	Thu,  3 Dec 2026 17:05:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C2D112ABC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:05:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BCAD45358;
 Thu,  3 Dec 2026 17:05:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B151F0089A;
 Thu,  3 Dec 2026 17:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796317519;
 bh=8vMdjMY0RpbZceMijaTjVBdrSF/vFKqqgRZEzP+Drz4=;
 h=Date:From:To:Cc:Subject;
 b=c/ffO2Lr9p9+xXug5VvBBP/PSGaIYV4GN5K0rvP7NlS6u+vEzQwP7jWsZyxnSrRd0
 kO928p/J5WUfQKTGrukPwdlE1CzBOqn3hGjXRyfrS9sONNgX59I9lpVAKKiDs0VTMt
 PZr8R/Hr0LhZirGI+dJUHqxw6Jl/w3MCXbVi8aRFg93D2unB3qUKH65fH4CrS+Sl8j
 LIZFkEJxxY0Yx+o4BTuJSya35EAfCJvbL3QClG9SpmeaBzcHMETuKG6FxF8EM9u5ne
 K39amxZDGEz+HK9YPjmPcRs3zwazVQ3KG2xFsU3d609wuxdBtPpP4mGn12p0GeDSxG
 QAZwnslkObpfA==
Date: Thu, 3 Dec 2026 17:05:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Alex Deucher <alexdeucher@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, Bob Zhou <Bob.Zhou@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Christoph Berliner <caberliner@gmail.com>,
 Dave Airlie <airlied@redhat.com>,
 Davey Hughes <davidralphhughes@gmail.com>,
 DRI <dri-devel@lists.freedesktop.org>, Hugo Sales <hugo@hsal.es>,
 James Lin <pinglei.lin@amd.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Ray Wu <ray.wu@amd.com>, Ruijing Dong <ruijing.dong@amd.com>,
 Wayne Lin <Wayne.Lin@amd.com>
Subject: linux-next: manual merge of the amdgpu tree with the drm tree
Message-ID: <axGhSeds_xGtVqhL@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="BdOituZzN2JK7Mkx"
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--BdOituZzN2JK7Mkx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the amdgpu tree got conflicts in:

  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c

between commits:

  6d8e709912753 ("drm/amd: Select the firmware signing scheme the PSP repor=
ts")
  4da6437456f0c ("drm/amdgpu: keep the commit padding when re-emitting subm=
issions")
  1ff6e3264ea63 ("drm/amdgpu: fix cleared PDE/PTE flag generation")
  851fb23c38be5 ("drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2=
 on APUs")
  fff46a322847a ("drm/amd/display: Keep FreeSync flip timing across plane r=
esets")
  988ab04d773ac ("drm/amd/display: Add the AUX backlight minimum once on th=
e custom curve")

=66rom the drm tree and commits:

  5f95ef2cfd208 ("drm/amd/display: Add the AUX backlight minimum once on th=
e custom curve")
  127b26805f62d ("drm/amd/display: Pass linear brightness percent to power =
module")
  4acf82d2a2dcc ("drm/amd/display: Keep FreeSync flip timing across plane r=
esets")
  e2830fb628915 ("drm/amd/display: Test FreeSync flip timing across plane r=
esets")
  09a756064844b ("drm/amd/display: Leave self-refresh before an ABM level u=
pdate")
  af33373b09502 ("drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2=
 on APUs")
  20f26c255b826 ("drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs")
  6250a83427847 ("drm/amdgpu: fix cleared PDE/PTE flag generation")
  3f0d9a1209142 ("drm/amdgpu: keep the address of cleared PDEs with transla=
te further")
  4d5b42281bf89 ("drm/amdgpu: keep the commit padding when re-emitting subm=
issions")
  b9347fa729b64 ("Revert "drm/amdgpu: reemit RLC SPM register in ring reemi=
t"")
  2fe41c5fb704e ("drm/amd: Select the firmware signing scheme the PSP repor=
ts")
  ea17a494b1311 ("drm/amdgpu: move tmz init into early_init()")

=66rom the amdgpu tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 5ad0af8230b3f,1c559074ff137..0000000000000
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@@ -81,6 -81,7 +81,7 @@@
  #include "amdgpu_reset.h"
  #include "amdgpu_virt.h"
  #include "amdgpu_dev_coredump.h"
+ #include "amdgpu_trap.h"
 =20
  #include <linux/suspend.h>
  #include <drm/task_barrier.h>
@@@ -2074,6 -2075,12 +2075,12 @@@ static int amdgpu_device_ip_early_init(
  		break;
  	}
 =20
+ 	if (amdgpu_is_spm_passthrough(adev)) {
+ 		r =3D amdgpu_psp_disable_fb_carveout(adev);
+ 		if (r)
+ 			return r;
+ 	}
+=20
  	/* Check for IP version 9.4.3 with A0 hardware */
  	if (amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(9, 4, 3) &&
  	    !amdgpu_device_get_rev_id(adev)) {
@@@ -2116,6 -2123,9 +2123,9 @@@
  	if (adev->firmware.load_type =3D=3D AMDGPU_FW_LOAD_PSP)
  		amdgpu_psp_init_fw_variant(adev);
 =20
+ 	/* Enable TMZ based on IP_VERSION */
+ 	amdgpu_gmc_tmz_set(adev);
+=20
  	total =3D true;
  	for (i =3D 0; i < adev->num_ip_blocks; i++) {
  		ip_block =3D &adev->ip_blocks[i];
@@@ -2583,6 -2593,11 +2593,11 @@@ static int amdgpu_device_ip_init(struc
  	if (amdgpu_ip_member_of_hwini(adev, AMD_IP_BLOCK_TYPE_SDMA))
  		amdgpu_ttm_enable_buffer_funcs(adev);
 =20
+ 	/* KFD init flushes the GART TLB through SDMA on Navi 1x and waits
+ 	 * for it, so the fence interrupts must already be enabled.
+ 	 */
+ 	amdgpu_fence_driver_hw_init(adev);
+=20
  	/* Don't init kfd if whole hive need to be reset during init */
  	if (adev->init_lvl->level !=3D AMDGPU_INIT_LEVEL_MINIMAL_XGMI) {
  		amdgpu_amdkfd_device_init(adev);
@@@ -2591,6 -2606,14 +2606,14 @@@
  	amdgpu_fru_get_product_info(adev);
 =20
  	r =3D amdgpu_cper_init(adev);
+ 	if (r)
+ 		goto init_failed;
+=20
+ 	r =3D amdgpu_trap_init(adev);
+ 	if (r =3D=3D -EOPNOTSUPP)
+ 		r =3D 0;
+ 	else if (r)
+ 		goto init_failed;
 =20
  init_failed:
 =20
@@@ -2996,6 -3019,7 +3019,7 @@@ static int amdgpu_device_ip_fini(struc
  {
  	int i, r;
 =20
+ 	amdgpu_trap_fini(adev);
  	amdgpu_cper_fini(adev);
 =20
  	if (amdgpu_sriov_vf(adev) && adev->virt.ras_init_done)
@@@ -3533,8 -3557,8 +3557,8 @@@ static void amdgpu_device_detect_sriov_
   * Check if there is DC (new modesetting infrastructre) support for an as=
ic.
   * returns true if DC has support, false if not.
   */
- bool amdgpu_device_asic_has_dc_support(struct pci_dev *pdev,
- 				       enum amd_asic_type asic_type)
+ static bool amdgpu_device_asic_has_dc_support(struct pci_dev *pdev,
+ 					      enum amd_asic_type asic_type)
  {
  	switch (asic_type) {
  #ifdef CONFIG_DRM_AMDGPU_SI
@@@ -3548,15 -3572,36 +3572,36 @@@
  	case CHIP_PITCAIRN:
  	case CHIP_VERDE:
  	case CHIP_OLAND:
- 		return amdgpu_dc !=3D 0 && IS_ENABLED(CONFIG_DRM_AMD_DC_SI);
+ 		if (!IS_ENABLED(CONFIG_DRM_AMD_DC_SI))
+ 			dev_warn_once(&pdev->dev,
+ 				      "Driver built without SI display support!\n");
+ 		return IS_ENABLED(CONFIG_DRM_AMD_DC_SI);
+ 	case CHIP_BONAIRE:
+ 	case CHIP_KAVERI:
+ 	case CHIP_KABINI:
+ 	case CHIP_HAWAII:
+ 	case CHIP_MULLINS:
+ 	case CHIP_TONGA:
+ 	case CHIP_FIJI:
+ 	case CHIP_CARRIZO:
+ 	case CHIP_STONEY:
+ 	case CHIP_POLARIS10:
+ 	case CHIP_POLARIS11:
+ 	case CHIP_POLARIS12:
+ 	case CHIP_VEGAM:
+ 	case CHIP_VEGA10:
+ 	case CHIP_VEGA12:
+ 	case CHIP_VEGA20:
+ 		if (!IS_ENABLED(CONFIG_DRM_AMD_DC_DCE))
+ 			dev_warn_once(&pdev->dev,
+ 				      "Driver built without DCE display support!\n");
+ 		return IS_ENABLED(CONFIG_DRM_AMD_DC_DCE);
  	default:
- 		return amdgpu_dc !=3D 0;
+ 		return true;
  #else
  	default:
- 		if (amdgpu_dc > 0)
- 			dev_info_once(
- 				&pdev->dev,
- 				"Display Core has been requested via kernel parameter but isn't suppo=
rted by ASIC, ignoring\n");
+ 		dev_info_once(&pdev->dev,
+ 			      "Driver built without display support\n");
  		return false;
  #endif
  	}
@@@ -4028,9 -4073,6 +4073,6 @@@ int amdgpu_device_init(struct amdgpu_de
  			return r;
  	}
 =20
- 	/* Enable TMZ based on IP_VERSION */
- 	amdgpu_gmc_tmz_set(adev);
-=20
  	if (amdgpu_sriov_vf(adev) &&
  	    amdgpu_ip_version(adev, GC_HWIP, 0) >=3D IP_VERSION(10, 3, 0))
  		/* VF MMIO access (except mailbox range) from CPU
@@@ -4177,8 -4219,6 +4219,6 @@@ fence_driver_init
  		goto release_ras_con;
  	}
 =20
- 	amdgpu_fence_driver_hw_init(adev);
-=20
  	dev_info(adev->dev,
  		"SE %d, SH per SE %d, CU per SH %d, active_cu_number %d\n",
  			adev->gfx.config.max_shader_engines,
@@@ -4579,6 -4619,12 +4619,12 @@@ void amdgpu_device_complete(struct drm_
  	}
  }
 =20
+ static bool amdgpu_device_has_vkms_modeset(struct amdgpu_device *adev)
+ {
+ 	return adev->enable_virtual_display &&
+ 	       adev->mode_info.mode_config_initialized;
+ }
+=20
  /**
   * amdgpu_device_suspend - initiate device suspend
   *
@@@ -4620,7 -4666,7 +4666,7 @@@ int amdgpu_device_suspend(struct drm_de
  	amdgpu_ras_suspend(adev);
 =20
  	/* VKMS modeset state is saved here, never from the reset path */
- 	if (adev->enable_virtual_display) {
+ 	if (amdgpu_device_has_vkms_modeset(adev)) {
  		r =3D drm_mode_config_helper_suspend(dev);
  		if (r)
  			goto unwind_smartshift;
@@@ -4677,7 -4723,7 +4723,7 @@@ unwind_ip_phase1
  	}
 =20
  unwind_vkms:
- 	if (adev->enable_virtual_display)
+ 	if (amdgpu_device_has_vkms_modeset(adev))
  		drm_mode_config_helper_resume(dev);
 =20
  unwind_smartshift:
@@@ -4779,7 -4825,7 +4825,7 @@@ int amdgpu_device_resume(struct drm_dev
  		goto exit;
  	}
 =20
- 	if (adev->enable_virtual_display) {
+ 	if (amdgpu_device_has_vkms_modeset(adev)) {
  		r =3D drm_mode_config_helper_resume(dev);
  		if (r)
  			goto exit;
diff --combined drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index a6d389c08524f,8f1e0bc7d65ae..0000000000000
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@@ -346,31 -346,26 +346,26 @@@ static void amdgpu_vm_pt_next_dfs(struc
  	     amdgpu_vm_pt_continue_dfs((start), (entry));			\
  	     (entry) =3D (cursor).entry, amdgpu_vm_pt_next_dfs((adev), &(cursor)=
))
 =20
- /* Return the flags used for cleared PDEs/PTES */
- static uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
- 					struct amdgpu_vm *vm,
- 					unsigned int level)
+ /* Set @addr and @flags for cleared PDEs/PTEs */
+ static void amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
+ 				     struct amdgpu_vm *vm,
+ 				     unsigned int level, uint64_t *addr,
+ 				     uint64_t *flags)
  {
- 	uint64_t flags;
-=20
  	if (adev->asic_type < CHIP_VEGA10)
- 		return 0;
+ 		return;
 =20
  	if (level !=3D AMDGPU_VM_PTB) {
- 		uint64_t value =3D 0;
-=20
- 		flags =3D AMDGPU_PDE_PTE_FLAG(adev);
+ 		*flags |=3D AMDGPU_PDE_PTE_FLAG(adev);
  		if (vm->is_npa)
- 			flags |=3D adev->gmc.noretry_flags;
- 		amdgpu_gmc_get_vm_pde(adev, level, &value, &flags);
+ 			*flags |=3D adev->gmc.noretry_flags;
+ 		amdgpu_gmc_get_vm_pde(adev, level, addr, flags);
  	} else if (vm->is_npa) {
- 		flags =3D adev->gmc.noretry_flags;
+ 		*flags |=3D adev->gmc.noretry_flags;
  	} else {
  		/* Workaround for fault priority problem on GMC9 */
- 		flags =3D AMDGPU_PTE_EXECUTABLE | adev->gmc.init_pte_flags;
+ 		*flags |=3D AMDGPU_PTE_EXECUTABLE | adev->gmc.init_pte_flags;
  	}
-=20
- 	return flags;
  }
 =20
  /**
@@@ -395,7 -390,7 +390,7 @@@ int amdgpu_vm_pt_clear(struct amdgpu_de
  	struct amdgpu_bo *ancestor =3D &vmbo->bo;
  	struct amdgpu_bo *bo =3D &vmbo->bo;
  	unsigned int entries;
- 	uint64_t flags;
+ 	uint64_t value =3D 0, flags =3D 0;
  	int r, idx;
 =20
  	/* Figure out our place in the hierarchy */
@@@ -430,8 -425,9 +425,9 @@@
  	if (r)
  		goto exit;
 =20
- 	flags =3D amdgpu_vm_pt_clear_flags(adev, vm, level);
- 	r =3D vm->update_funcs->update(&params, vmbo, 0, 0, entries, 0, flags);
+ 	amdgpu_vm_pt_clear_flags(adev, vm, level, &value, &flags);
+ 	r =3D vm->update_funcs->update(&params, vmbo, 0, 0, entries, value,
+ 				     flags);
  	if (r)
  		goto exit;
 =20
@@@ -724,7 -720,7 +720,7 @@@ static void amdgpu_vm_pte_update_flags(
 =20
  	} else if (!(flags & AMDGPU_PTE_VALID) &&
  		   !(flags & AMDGPU_PTE_PRT_FLAG(params->adev))) {
- 		flags |=3D amdgpu_vm_pt_clear_flags(adev, params->vm, level);
+ 		amdgpu_vm_pt_clear_flags(adev, params->vm, level, &addr, &flags);
  	}
 =20
  	/*
diff --combined drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index 6ff396a3d828d,68282c8a2035d..0000000000000
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@@ -2191,7 -2191,7 +2191,7 @@@ static int gfx_v9_0_compute_ring_init(s
  	hw_prio =3D amdgpu_gfx_is_high_priority_compute_queue(adev, ring) ?
  			AMDGPU_RING_PRIO_2 : AMDGPU_RING_PRIO_DEFAULT;
  	/* type-2 packets are deprecated on MEC, use type-3 instead */
- 	return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_type,
+ 	return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_type,
  				hw_prio, NULL);
  }
 =20
@@@ -4110,7 -4110,8 +4110,8 @@@ static bool gfx_v9_0_deactivate_hqd(str
   * active, because KFD cannot unmap/destroy them while the reset domain is
   * locked. After MODE2 the MEC then resumes with stale HQDs and the HWS no
   * longer answers (qcm fence timeout on the next KFD queue). Deactivate e=
very
-  * active HQD of all MECs except the KIQ, which is reprogrammed on resume.
+  * active HQD of all MECs except the KIQ, which gfx_v9_0_hw_fini() deacti=
vates
+  * separately with the CAIL deinitialize sequence.
   */
  static void gfx_v9_0_deactivate_all_hqd(struct amdgpu_device *adev)
  {
@@@ -4180,9 -4181,15 +4181,15 @@@ static int gfx_v9_0_hw_fini(struct amdg
  		gfx_v9_0_deactivate_all_hqd(adev);
 =20
  	/* Use deinitialize sequence from CAIL when unbinding device from driver,
- 	 * otherwise KIQ is hanging when binding back
+ 	 * otherwise KIQ is hanging when binding back. MODE2 does not reset the
+ 	 * HQD registers on APUs either, so do the same before MODE2: otherwise
+ 	 * the KIQ HQD is still active after the reset, kiq_init_register()
+ 	 * dequeues it while the MEC is halted, and the CPF stays busy, so GFX
+ 	 * never goes idle again until reboot.
  	 */
- 	if (!amdgpu_in_reset(adev) && !adev->in_suspend) {
+ 	if ((!amdgpu_in_reset(adev) && !adev->in_suspend) ||
+ 	    ((adev->flags & AMD_IS_APU) && amdgpu_in_reset(adev) &&
+ 	     amdgpu_asic_reset_method(adev) =3D=3D AMD_RESET_METHOD_MODE2)) {
  		mutex_lock(&adev->srbm_mutex);
  		soc15_grbm_select(adev, adev->gfx.kiq[0].ring.me,
  				adev->gfx.kiq[0].ring.pipe,
@@@ -5272,8 -5279,18 +5279,18 @@@ static void gfx_v9_0_update_spm_vmid_in
  }
 =20
  static void gfx_v9_0_update_spm_vmid(struct amdgpu_device *adev, int xcc_=
id,
- 		unsigned int vmid)
+ 		struct amdgpu_ring *ring, unsigned int vmid)
  {
+ 	if (ring) {
+ 		if ((ring->funcs->type =3D=3D AMDGPU_RING_TYPE_GFX) ||
+ 		    (ring->funcs->type =3D=3D AMDGPU_RING_TYPE_COMPUTE)) {
+ 			u32 reg =3D SOC15_REG_OFFSET(GC, 0, mmRLC_SPM_MC_CNTL);
+ 			u32 data =3D (vmid & RLC_SPM_MC_CNTL__RLC_SPM_VMID_MASK) << RLC_SPM_MC=
_CNTL__RLC_SPM_VMID__SHIFT;
+ 			amdgpu_ring_emit_wreg(ring, reg, data);
+ 		}
+ 		return;
+ 	}
+=20
  	amdgpu_gfx_off_ctrl(adev, false);
 =20
  	gfx_v9_0_update_spm_vmid_internal(adev, vmid);
@@@ -7593,6 -7610,7 +7610,7 @@@ static const struct amdgpu_ring_funcs g
  	.get_wptr =3D gfx_v9_0_ring_get_wptr_gfx,
  	.set_wptr =3D gfx_v9_0_ring_set_wptr_gfx,
  	.emit_frame_size =3D /* totally 242 maximum if 16 IBs */
+ 		5 + /* update_spm_vmid */
  		5 +  /* COND_EXEC */
  		13 +  /* PIPELINE_SYNC */
  		SOC15_FLUSH_GPU_TLB_NUM_WREG * 5 +
@@@ -7649,6 -7667,7 +7667,7 @@@ static const struct amdgpu_ring_funcs g
  	.get_wptr =3D amdgpu_sw_ring_get_wptr_gfx,
  	.set_wptr =3D amdgpu_sw_ring_set_wptr_gfx,
  	.emit_frame_size =3D /* totally 242 maximum if 16 IBs */
+ 		5 + /* update_spm_vmid */
  		5 +  /* COND_EXEC */
  		13 +  /* PIPELINE_SYNC */
  		SOC15_FLUSH_GPU_TLB_NUM_WREG * 5 +
@@@ -7708,6 -7727,7 +7727,7 @@@ static const struct amdgpu_ring_funcs g
  	.get_wptr =3D gfx_v9_0_ring_get_wptr_compute,
  	.set_wptr =3D gfx_v9_0_ring_set_wptr_compute,
  	.emit_frame_size =3D
+ 		5 + /* update_spm_vmid */
  		20 + /* gfx_v9_0_ring_emit_gds_switch */
  		7 + /* gfx_v9_0_ring_emit_hdp_flush */
  		5 + /* hdp invalidate */
diff --combined drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 9c4d94f7f0893,2f4ad6e9a0b68..0000000000000
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@@ -170,6 -170,7 +170,7 @@@ static inline void amdgpu_dm_exit_ips_f
  STATIC_IFN_KUNIT u32 dm_vblank_get_counter(struct amdgpu_device *adev, in=
t crtc)
  {
  	struct amdgpu_crtc *acrtc =3D NULL;
+ 	struct amdgpu_display_manager *dm =3D &adev->dm;
 =20
  	if (crtc >=3D adev->mode_info.num_crtc)
  		return 0;
@@@ -182,7 -183,19 +183,19 @@@
  		return 0;
  	}
 =20
- 	return dc_stream_get_vblank_counter(acrtc->dm_irq_params.stream);
+ 	guard(spinlock_irqsave)(&adev->dm.sw_counter_lock);
+=20
+ 	if (acrtc->otg_inst < 0) {
+ 		drm_err(adev_to_drm(adev), "dm_vblank_get_counter: no otg_inst for crtc=
 '%d'!\n",
+ 			crtc);
+ 		return 0;
+ 	}
+=20
+ 	if (dm->use_sw_vblank_counter)
+ 		return dm->otg_sw_counter[acrtc->otg_inst].frozen;
+=20
+ 	return (dc_stream_get_vblank_counter(acrtc->dm_irq_params.stream) +
+ 		dm->otg_sw_counter[acrtc->otg_inst].offset) & 0xffffff;
  }
  EXPORT_IF_KUNIT(dm_vblank_get_counter);
 =20
@@@ -190,8 -203,8 +203,8 @@@ STATIC_IFN_KUNIT int dm_crtc_get_scanou
  					    u32 *vbl, u32 *position)
  {
  	u32 v_blank_start =3D 0, v_blank_end =3D 0, h_position =3D 0, v_position=
 =3D 0;
+ 	struct amdgpu_display_manager *dm =3D &adev->dm;
  	struct amdgpu_crtc *acrtc =3D NULL;
- 	struct dc *dc =3D adev->dm.dc;
 =20
  	if ((crtc < 0) || (crtc >=3D adev->mode_info.num_crtc))
  		return -EINVAL;
@@@ -204,8 -217,20 +217,20 @@@
  		return 0;
  	}
 =20
- 	if (dc && dc->caps.ips_support && dc->idle_optimizations_allowed)
- 		dc_allow_idle_optimizations(dc, false);
+ 	guard(spinlock_irqsave)(&adev->dm.sw_counter_lock);
+=20
+ 	if (acrtc->otg_inst < 0) {
+ 		drm_err(adev_to_drm(adev), "dm_crtc_get_scanoutpos: no otg_inst for crt=
c '%d'!\n",
+ 			crtc);
+ 		return 0;
+ 	}
+=20
+ 	if (dm->use_sw_vblank_counter) {
+ 		*vbl =3D dm->otg_sw_counter[acrtc->otg_inst].vblank_start |
+ 		       (dm->otg_sw_counter[acrtc->otg_inst].vblank_end << 16);
+ 		*position =3D dm->otg_sw_counter[acrtc->otg_inst].vblank_end;
+ 		return 0;
+ 	}
 =20
  	/*
  	 * TODO rework base driver to use values directly.
@@@ -224,6 -249,61 +249,61 @@@
  }
  EXPORT_IF_KUNIT(dm_crtc_get_scanoutpos);
 =20
+ /* active_vblank_irq_count must be 0 before calling this function */
+ void amdgpu_dm_sw_counter_freeze(struct amdgpu_display_manager *dm)
+ {
+ 	struct dc *dc =3D dm->dc;
+=20
+ 	lockdep_assert_held(&dm->dc_lock);
+=20
+ 	if (!dc->caps.ips_support || dc->config.disable_ips =3D=3D DMUB_IPS_DISA=
BLE_ALL)
+ 		return;
+=20
+ 	guard(spinlock_irqsave)(&dm->sw_counter_lock);
+=20
+ 	if (dm->use_sw_vblank_counter)
+ 		return;
+=20
+ 	for (int i =3D 0; i < MAX_PIPES; i++) {
+ 		u32 hw, h_position, v_position;
+=20
+ 		hw =3D dc_otg_get_vblank_counter(dc, i);
+ 		dm->otg_sw_counter[i].frozen =3D (hw + dm->otg_sw_counter[i].offset + 1=
) & 0xffffff;
+ 		dc_otg_get_scanoutpos(dc, i,
+ 				      &dm->otg_sw_counter[i].vblank_start,
+ 				      &dm->otg_sw_counter[i].vblank_end,
+ 				      &h_position, &v_position);
+ 	}
+=20
+ 	dm->use_sw_vblank_counter =3D true;
+=20
+ }
+=20
+ /* should only be called after IPS exit */
+ void amdgpu_dm_sw_counter_resume(struct amdgpu_display_manager *dm)
+ {
+ 	struct dc *dc =3D dm->dc;
+=20
+ 	lockdep_assert_held(&dm->dc_lock);
+=20
+ 	if (!dc->caps.ips_support || dc->config.disable_ips =3D=3D DMUB_IPS_DISA=
BLE_ALL)
+ 		return;
+=20
+ 	guard(spinlock_irqsave)(&dm->sw_counter_lock);
+=20
+ 	if (!dm->use_sw_vblank_counter)
+ 		return;
+=20
+ 	for (int i =3D 0; i < MAX_PIPES; i++) {
+ 		u32 hw;
+=20
+ 		hw =3D dc_otg_get_vblank_counter(dc, i);
+ 		dm->otg_sw_counter[i].offset =3D (dm->otg_sw_counter[i].frozen - hw) & =
0xffffff;
+ 	}
+=20
+ 	dm->use_sw_vblank_counter =3D false;
+ }
+=20
  STATIC_IFN_KUNIT int dm_wait_for_idle(struct amdgpu_ip_block *ip_block)
  {
  	/* XXX todo */
@@@ -415,6 -495,22 +495,22 @@@ STATIC_IFN_KUNIT void mmhub_read_system
  }
  EXPORT_IF_KUNIT(mmhub_read_system_context);
 =20
+ STATIC_IFN_KUNIT void
+ amdgpu_dm_fill_power_nits_range(const struct amdgpu_dm_backlight_caps *ca=
ps,
+ 				struct mod_power_init_params *init_data)
+ {
+ 	init_data->use_nits_based_brightness =3D false;
+ 	init_data->panel_max_millinits =3D 0;
+ 	init_data->panel_min_millinits =3D 0;
+ 	if (caps->aux_support &&
+ 	    caps->aux_max_input_signal > caps->aux_min_input_signal) {
+ 		init_data->use_nits_based_brightness =3D true;
+ 		init_data->panel_max_millinits =3D caps->aux_max_input_signal * 1000;
+ 		init_data->panel_min_millinits =3D caps->aux_min_input_signal * 1000;
+ 	}
+ }
+ EXPORT_IF_KUNIT(amdgpu_dm_fill_power_nits_range);
+=20
  STATIC_IFN_KUNIT int amdgpu_dm_init_power_module(struct amdgpu_display_ma=
nager *dm)
  {
  	struct mod_power_init_params init_data[MAX_NUM_EDP];
@@@ -439,9 -535,7 +535,7 @@@
  		init_data[i].def_varibright_level =3D 0;
  		init_data[i].abm_config_setting =3D 0;
  		init_data[i].num_backlight_levels =3D 101;
- 		init_data[i].use_nits_based_brightness =3D false;
- 		init_data[i].panel_max_millinits =3D 0;
- 		init_data[i].panel_min_millinits =3D 0;
+ 		amdgpu_dm_fill_power_nits_range(&dm->backlight_caps[i], &init_data[i]);
  		init_data[i].disable_fractional_pwm =3D
  			!(amdgpu_dc_feature_mask & DC_DISABLE_FRACTIONAL_PWM_MASK);
  		init_data[i].use_custom_backlight_caps =3D false;
@@@ -500,6 -594,7 +594,7 @@@ static int amdgpu_dm_init(struct amdgpu
  	mutex_init(&adev->dm.audio_lock);
 =20
  	spin_lock_init(&adev->dm.dmub_lock);
+ 	spin_lock_init(&adev->dm.sw_counter_lock);
 =20
  	if (amdgpu_dm_irq_init(adev)) {
  		drm_err(adev_to_drm(adev), "failed to initialize DM IRQ support.\n");
@@@ -752,8 -847,10 +847,10 @@@
  	if (adev->dm.dc->caps.max_links > 0) {
  		adev->dm.vblank_control_workqueue =3D
  			create_singlethread_workqueue("dm_vblank_control_workqueue");
- 		if (!adev->dm.vblank_control_workqueue)
+ 		if (!adev->dm.vblank_control_workqueue) {
  			drm_err(adev_to_drm(adev), "failed to initialize vblank_workqueue.\n");
+ 			goto error;
+ 		}
  	}
 =20
  	if (adev->dm.dc->caps.ips_support &&
@@@ -1609,6 -1706,23 +1706,23 @@@ STATIC_IFN_KUNIT void dm_destroy_cached
  }
  EXPORT_IF_KUNIT(dm_destroy_cached_state);
 =20
+ static void amdgpu_dm_apple_imac_unlatch(struct dc *dc)
+ {
+ 	const u8 zeros[3] =3D { 0 };
+=20
+ 	for (int i =3D 0; i < dc->link_count; i++) {
+ 		struct dc_link *link =3D dc->links[i];
+=20
+ 		if (link->apple_imac_peer) {
+ 			core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION, zeros, 3);
+ 			core_link_write_dpcd(link, DP_EDP_CONFIGURATION_SET, zeros, 1);
+ 			core_link_write_dpcd(link, 0x4F1, zeros, 1);
+ 			core_link_write_dpcd(link->apple_imac_peer, 0x4F1, zeros, 1);
+ 			break;
+ 		}
+ 	}
+ }
+=20
  static int dm_suspend(struct amdgpu_ip_block *ip_block)
  {
  	struct amdgpu_device *adev =3D ip_block->adev;
@@@ -1676,6 -1790,8 +1790,8 @@@
 =20
  	amdgpu_dm_hpd_rx_irq_work_suspend(dm);
 =20
+ 	amdgpu_dm_apple_imac_unlatch(dm->dc);
+=20
  	dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);
 =20
  	if (dm->dc->caps.ips_support && adev->in_s0ix)
@@@ -2305,7 -2421,6 +2421,7 @@@ STATIC_IFN_KUNIT int amdgpu_dm_mode_con
 =20
  	drm_atomic_private_obj_init(adev_to_drm(adev),
  				    &adev->dm.atomic_obj,
 +				    "amdgpu_dc_state",
  				    &dm_atomic_state_funcs);
 =20
  	r =3D amdgpu_display_modeset_create_props(adev);
@@@ -2729,15 -2844,8 +2845,8 @@@ EXPORT_IF_KUNIT(dm_bandwidth_update)
  static const struct amdgpu_display_funcs dm_display_funcs =3D {
  	.bandwidth_update =3D dm_bandwidth_update, /* called unconditionally */
  	.vblank_get_counter =3D dm_vblank_get_counter,/* called unconditionally =
*/
- 	.backlight_set_level =3D NULL, /* never called for DC */
- 	.backlight_get_level =3D NULL, /* never called for DC */
- 	.hpd_sense =3D NULL,/* called unconditionally */
- 	.hpd_set_polarity =3D NULL, /* called unconditionally */
- 	.hpd_get_gpio_reg =3D NULL, /* VBIOS parsing. DAL does it. */
  	.page_flip_get_scanoutpos =3D
  		dm_crtc_get_scanoutpos,/* called unconditionally */
- 	.add_encoder =3D NULL, /* VBIOS parsing. DAL does it. */
- 	.add_connector =3D NULL, /* VBIOS parsing. DAL does it. */
  };
 =20
  #if defined(CONFIG_DEBUG_KERNEL_DC)
@@@ -3858,7 -3966,7 +3967,7 @@@ EXPORT_IF_KUNIT(dm_arm_vblank_event_pre
   * this at commit time, not in atomic check: by then the previous commit
   * has finished writing it.
   */
- static void
+ STATIC_IFN_KUNIT void
  dm_plane_inherit_flip_time(struct dc_plane_state *dc_plane_state,
  			   struct drm_plane_state *old_plane_state,
  			   struct drm_plane_state *new_plane_state)
@@@ -3870,12 -3978,65 +3979,65 @@@
  	    old_plane_state->crtc =3D=3D new_plane_state->crtc)
  		dc_plane_state->time =3D old_dc_plane_state->time;
  }
+ EXPORT_IF_KUNIT(dm_plane_inherit_flip_time);
+=20
+=20
+ struct dm_sr_hold {
+ 	bool psr;
+ 	bool replay;
+ };
+=20
+ /*
+  * DMUB can hang if an ABM level reaches it while the panel is in
+  * self-refresh. A commit that changes only the ABM level is a fast updat=
e and
+  * skips the hold in amdgpu_dm_mod_power_update_streams(), so hold PSR and
+  * Replay off around the DC update. Holds that something else already set=
 stay
+  * as they are, for their owner to clear. dc_lock keeps the backlight pat=
h,
+  * amdgpu_dm_mod_power_update_streams() and the self-refresh code in
+  * amdgpu_dm_commit_planes() from changing them in between.
+  * amdgpu_dm_mod_power_setup_streams() sets them without dc_lock, but onl=
y for
+  * a modeset stream, earlier in the same commit tail
+  */
+ static struct dm_sr_hold dm_hold_self_refresh(struct amdgpu_display_manag=
er *dm,
+ 					      struct dc_stream_state *stream)
+ {
+ 	struct dm_sr_hold hold;
+=20
+ 	lockdep_assert_held(&dm->dc_lock);
+=20
+ 	hold.psr =3D !amdgpu_dm_psr_event_is_set(dm, stream, psr_event_hw_progra=
mming);
+ 	hold.replay =3D !amdgpu_dm_replay_event_is_set(dm, stream, replay_event_=
hw_programming);
+=20
+ 	if (hold.psr)
+ 		amdgpu_dm_psr_set_event(dm, stream, true, psr_event_hw_programming, tru=
e);
+ 	if (hold.replay)
+ 		amdgpu_dm_replay_set_event(dm, stream, true, replay_event_hw_programmin=
g, true);
+=20
+ 	return hold;
+ }
+=20
+ /*
+  * Nothing else may commit on an idle desktop, so drop the hold right aft=
er the
+  * update rather than leaving it to amdgpu_dm_enable_self_refresh()
+  */
+ static void dm_release_self_refresh(struct amdgpu_display_manager *dm,
+ 				    struct dc_stream_state *stream,
+ 				    struct dm_sr_hold hold)
+ {
+ 	lockdep_assert_held(&dm->dc_lock);
+=20
+ 	if (hold.psr)
+ 		amdgpu_dm_psr_set_event(dm, stream, false, psr_event_hw_programming, fa=
lse);
+ 	if (hold.replay)
+ 		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programmi=
ng, false);
+ }
 =20
  static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
  				    struct drm_device *dev,
  				    struct amdgpu_display_manager *dm,
  				    struct drm_crtc *pcrtc,
- 				    bool wait_for_vblank)
+ 				    bool wait_for_vblank,
+ 				    bool abm_sent)
  {
  	u32 i;
  	u64 timestamp_ns =3D ktime_get_ns();
@@@ -3898,6 -4059,7 +4060,7 @@@
  	bool dirty_rects_changed =3D false;
  	bool updated_planes_and_streams =3D false;
  	bool stream_update_needed =3D false;
+ 	struct dm_sr_hold sr_hold =3D {};
  	struct {
  		struct dc_surface_update surface_updates[MAX_SURFACES];
  		struct dc_plane_info plane_infos[MAX_SURFACES];
@@@ -4229,7 -4391,8 +4392,8 @@@
  		}
 =20
  		acrtc_state->stream->abm_level =3D acrtc_state->abm_level;
- 		if (acrtc_state->abm_level !=3D dm_old_crtc_state->abm_level) {
+ 		/* The connector loop in amdgpu_dm_atomic_commit_tail() may have sent i=
t */
+ 		if (!abm_sent && acrtc_state->abm_level !=3D dm_old_crtc_state->abm_lev=
el) {
  			bundle->stream_update.abm_level =3D &acrtc_state->abm_level;
  			stream_update_needed =3D true;
  		}
@@@ -4259,11 -4422,16 +4423,16 @@@
  			amdgpu_dm_replay_set_event(dm, acrtc_state->stream, true,
  				replay_event_immediate_flip, true);
  		}
+ 		if (bundle->stream_update.abm_level) {
+ 			dc_exit_ips_for_hw_access(dm->dc);
+ 			sr_hold =3D dm_hold_self_refresh(dm, acrtc_state->stream);
+ 		}
  		update_planes_and_stream_adapter(dm->dc,
  					 planes_count,
  					 acrtc_state->stream,
  					 stream_update_needed ? &bundle->stream_update : NULL,
  					 bundle->surface_updates);
+ 		dm_release_self_refresh(dm, acrtc_state->stream, sr_hold);
  		updated_planes_and_streams =3D true;
 =20
  		/**
@@@ -4455,7 -4623,7 +4624,7 @@@ bool amdgpu_dm_crtc_complete_writeback(
  	if (!pending)
  		return false;
 =20
 -	drm_writeback_signal_completion(acrtc->wb_conn, 0);
 +	drm_writeback_signal_completion(drm_writeback_to_connector(acrtc->wb_con=
n), 0);
  	drm_crtc_vblank_put(&acrtc->base);
 =20
  	return true;
@@@ -4951,7 -5119,7 +5120,7 @@@ dm_set_writeback(struct amdgpu_display_
  		 struct drm_connector *connector,
  		 struct drm_connector_state *new_con_state)
  {
 -	struct drm_writeback_connector *wb_conn =3D drm_connector_to_writeback(c=
onnector);
 +	struct drm_writeback_connector *wb_conn =3D &connector->writeback;
  	struct amdgpu_device *adev =3D dm->adev;
  	struct amdgpu_crtc *acrtc;
  	struct dc_writeback_info *wb_info;
@@@ -4965,7 -5133,7 +5134,7 @@@
  		goto cleanup;
  	}
 =20
 -	acrtc =3D to_amdgpu_crtc(wb_conn->encoder.crtc);
 +	acrtc =3D to_amdgpu_crtc(to_amdgpu_dm_wb_connector(connector)->encoder.c=
rtc);
  	if (!acrtc) {
  		drm_err(adev_to_drm(adev), "no amdgpu_crtc found\n");
  		goto cleanup;
@@@ -5044,7 -5212,7 +5213,7 @@@
  	dc_stream_add_writeback(dm->dc, crtc_state->stream, wb_info);
 =20
  	acrtc->wb_conn =3D wb_conn;
 -	drm_writeback_queue_job(wb_conn, new_con_state);
 +	drm_writeback_queue_job(connector, new_con_state);
 =20
  	/*
  	 * Writeback completion is detected in the CRTC vblank IRQ
@@@ -5311,6 -5479,7 +5480,7 @@@ static void amdgpu_dm_atomic_commit_tai
  	struct drm_connector_state *old_con_state =3D NULL, *new_con_state =3D N=
ULL;
  	struct dm_crtc_state *dm_old_crtc_state, *dm_new_crtc_state;
  	int crtc_disable_count =3D 0;
+ 	u32 abm_sent =3D 0;
 =20
  	trace_amdgpu_dm_atomic_commit_tail_begin(state);
 =20
@@@ -5335,6 -5504,8 +5505,8 @@@
  		struct dc_info_packet hdr_packet;
  		struct dc_stream_status *status =3D NULL;
  		bool abm_changed, hdr_changed, scaling_changed, output_color_space_chan=
ged =3D false;
+ 		struct dm_sr_hold sr_hold =3D {};
+ 		bool updated;
 =20
  		memset(&stream_update, 0, sizeof(stream_update));
 =20
@@@ -5421,13 -5592,18 +5593,18 @@@
 =20
  		mutex_lock(&dm->dc_lock);
  		dc_exit_ips_for_hw_access(dm->dc);
- 		dc_update_planes_and_stream(dm->dc,
- 					    dummy_updates,
- 					    status->plane_count,
- 					    dm_new_crtc_state->stream,
- 					    &stream_update);
+ 		if (abm_changed)
+ 			sr_hold =3D dm_hold_self_refresh(dm, dm_new_crtc_state->stream);
+ 		updated =3D dc_update_planes_and_stream(dm->dc,
+ 						      dummy_updates,
+ 						      status->plane_count,
+ 						      dm_new_crtc_state->stream,
+ 						      &stream_update);
+ 		dm_release_self_refresh(dm, dm_new_crtc_state->stream, sr_hold);
  		mutex_unlock(&dm->dc_lock);
  		kfree(dummy_updates);
+ 		if (abm_changed && updated)
+ 			abm_sent |=3D drm_crtc_mask(&acrtc->base);
 =20
  		drm_connector_update_privacy_screen(new_con_state);
  	}
@@@ -5522,7 -5698,8 +5699,8 @@@
  		dm_new_crtc_state =3D to_dm_crtc_state(new_crtc_state);
 =20
  		if (dm_new_crtc_state->stream)
- 			amdgpu_dm_commit_planes(state, dev, dm, crtc, wait_for_vblank);
+ 			amdgpu_dm_commit_planes(state, dev, dm, crtc, wait_for_vblank,
+ 						abm_sent & drm_crtc_mask(crtc));
  	}
 =20
  	/* Enable writeback */
@@@ -6459,9 -6636,22 +6637,22 @@@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_c
  			goto fail;
  		}
 =20
- 		if (dm_old_con_state->abm_level !=3D dm_new_con_state->abm_level ||
- 		    dm_old_con_state->scaling !=3D dm_new_con_state->scaling)
+ 		if (dm_old_con_state->scaling !=3D dm_new_con_state->scaling)
  			new_crtc_state->connectors_changed =3D true;
+=20
+ 		/*
+ 		 * With VRR active, the CRTC check adds only the primary plane,
+ 		 * and DC would drop any other plane from the stream
+ 		 */
+ 		if (dm_old_con_state->abm_level !=3D dm_new_con_state->abm_level) {
+ 			ret =3D drm_atomic_add_affected_planes(state, new_con_state->crtc);
+ 			if (ret) {
+ 				drm_dbg_atomic(dev,
+ 					       "drm_atomic_add_affected_planes() failed: %pe\n",
+ 					       ERR_PTR(ret));
+ 				goto fail;
+ 			}
+ 		}
  	}
 =20
  	if (dc_resource_is_dsc_encoding_supported(dc)) {

--BdOituZzN2JK7Mkx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRoUkACgkQJNaLcl1U
h9DHnQf/XzQgTuTBJUKTENPDSOZKCH6NzmpEgUPuh6EQDZq72HCUQPxng3vg5j2K
CTizdwk9S0vIHHyMmWlZDSp6KHmzJ4woqGY+CVoYKIRCb1/leROX7y6bAqT+HnlM
SIIs5T0XzLl2QshI3/R3sNT8zRKLCEEQbRb5pFmbTLN1vLssKRxxsr3d1BaWEIEX
k8MvSYeNH/ezf7EuEpv6NR6ItavZ1U5m3soR5yAr3Vf+elGfxcr1mET8MBO03Hsx
o3D2782PUJqKHoTTs7+UvRmtbcyk4kkdzzrnomJkHwZRlaUV/VAWza1HP3Sg5EY7
2NzM0g+PWgkJ3UEDwrMNY5PCXKpFcw==
=5xzF
-----END PGP SIGNATURE-----

--BdOituZzN2JK7Mkx--
