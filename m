Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8B1606A684
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtNltwTL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C3EC10EC2D;
	Mon,  7 Dec 2026 15:16:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FC7910EC2D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:16:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A73C344160;
 Mon,  7 Dec 2026 15:16:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D71B1F00936;
 Mon,  7 Dec 2026 15:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796656565;
 bh=SadEufnR9PYMQiynZHlxBELZd1AuTiSu7fGBi3YP73w=;
 h=Date:From:To:Cc:Subject;
 b=WtNltwTLRpXJXpVlaZHLp+sgSUo/9hdw9GPSmyiRhraEvf5DRkubi7oy6eOR+My6M
 EA9uJE1sV0IxVitkLJeRAT85h1+hkSg9/RjRd6QKGhcXYVtBvkejcV35aHggIHWRIi
 9R0qv90Qujc+JLa8KDyLoLwM2BaqLasOF4EHBhtsG1EqH/bF+CO+CLOxpETFf2F5N9
 GdionUI6hmmg3eiKQOwEqJca97grIsshs5APXPW311fL9dw08fpAJS8s4PQo/DGPf1
 kMhrvM9/GShe/dFP6xWG/tfQMzeYm/Zhie5cPyxm9SJUFW/KfklC12cj+eZ3z9nsYK
 xN+WHG5s4vy/w==
Date: Mon, 7 Dec 2026 15:16:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Andi Shyti <andi.shyti@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Maarten Lankhorst <dev@lankhorst.se>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>,
 Nitin Gote <nitin.r.gote@intel.com>, Raag Jadav <raag.jadav@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 Zongyao Bai <zongyao.bai@intel.com>
Subject: linux-next: manual merge of the drm tree with the origin tree
Message-ID: <axbNsCPsYdCIPwxM@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ZLUJ3PD89lXoizhQ"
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ZLUJ3PD89lXoizhQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got conflicts in:

  drivers/gpu/drm/i915/gem/i915_gem_shmem.c
  drivers/gpu/drm/xe/xe_device.c

between commits:

  30a4416d49b0e ("drm/i915/gem: Count mapped pages in a folio")
  8801081e5991e ("drm/xe/gt: Use GT ordered workqueue for wedging")
  402567ac0875b ("drm/xe: Drop xe_device_set_wedged_method()")
  031cc955b33b0 ("drm/xe: Move xe_device_wedged_fini() registration to xe_d=
evice_probe_early()")
  b828d2b7326b5 ("drm/xe: Make xe_device_declare_wedged() IRQ safe")
  72296e02b46a3 ("drm/xe/hwmon: Unregister hwmon before the device is unplu=
gged")
  4051da01a5331 ("drm/xe: Unplug the drm device on probe failure")

=66rom the origin tree and commits:

  104694b937688 ("drm/i915/gem: Pull out size validation into a separate fu=
nction")
  8e8123ddde3d2 ("drm/i915/gem: Read and shrink memory in a separate functi=
on")
  6f0fc1a75d31f ("drm/i915/gem: Remove iterator and use while loop")
  82f813f7a0de8 ("drm/xe: Introduce xe_wedge")
  84474fbf9ae5a ("drm/xe/ras: Move xe_ras_process_errors() to xe_ras")
  ffa5e5d4e2203 ("drm/xe: Raise gt frequency slightly earlier.")
  344b7ec704ee0 ("drm/xe/vsec: Update VSEC probe order")
  3b4cc31db4407 ("drm/xe/vsec: Support late bind fw information")
  35a1828992b0f ("drm/xe/forcewake: flush delayed release at power and tear=
down boundaries")
  ce5a25e4e36ec ("drm/xe: Register display as the last step of probe")

=66rom the drm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/i915/gem/i915_gem_shmem.c
index 8d0e51f563acd,792996b1e075e..0000000000000
--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@@ -62,23 -62,12 +62,12 @@@ void shmem_sg_free_table(struct sg_tabl
  	sg_free_table(st);
  }
 =20
- int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *=
st,
- 			 size_t size, struct intel_memory_region *mr,
- 			 struct address_space *mapping,
- 			 unsigned int max_segment)
+ static int validate_set_page_count(size_t size, unsigned int *page_count,
+ 				   struct intel_memory_region *mr)
  {
- 	unsigned int page_count; /* restricted by sg_alloc_table */
- 	unsigned long i;
- 	struct scatterlist *sg;
- 	unsigned long next_pfn =3D 0;	/* suppress gcc warning */
- 	struct folio *folio =3D NULL;
- 	gfp_t noreclaim;
- 	int ret;
-=20
- 	if (overflows_type(size / PAGE_SIZE, page_count))
+ 	if (overflows_type(size / PAGE_SIZE, *page_count))
  		return -E2BIG;
 =20
- 	page_count =3D size / PAGE_SIZE;
  	/*
  	 * If there's no chance of allocating enough pages for the whole
  	 * object, bail early.
@@@ -86,6 -75,80 +75,80 @@@
  	if (size > resource_size(&mr->region))
  		return -ENOMEM;
 =20
+ 	*page_count =3D size / PAGE_SIZE;
+ 	return 0;
+ }
+=20
+ static struct folio *shmem_shrink_get_folio(struct address_space *mapping,
+ 					    unsigned long folio_index,
+ 					    gfp_t *gfp, unsigned int page_count,
+ 					    struct drm_i915_private *i915)
+ {
+ 	struct folio *folio;
+=20
+ 	cond_resched();
+ 	folio =3D shmem_read_folio_gfp(mapping, folio_index, *gfp);
+ 	if (IS_ERR(folio)) {
+ 		i915_gem_shrink(NULL, i915, 2 * page_count, NULL,
+ 				I915_SHRINK_BOUND | I915_SHRINK_UNBOUND);
+=20
+ 		/*
+ 		 * We've tried hard to allocate the memory by reaping
+ 		 * our own buffer, now let the real VM do its job and
+ 		 * go down in flames if truly OOM.
+ 		 *
+ 		 * However, since graphics tend to be disposable,
+ 		 * defer the oom here by reporting the ENOMEM back
+ 		 * to userspace.
+ 		 *
+ 		 * Reclaim and warn, but no oom.
+ 		 */
+ 		*gfp =3D mapping_gfp_mask(mapping);
+=20
+ 		/*
+ 		 * Our bo are always dirty and so we require
+ 		 * kswapd to reclaim our pages (direct reclaim
+ 		 * does not effectively begin pageout of our
+ 		 * buffers on its own). However, direct reclaim
+ 		 * only waits for kswapd when under allocation
+ 		 * congestion. So as a result __GFP_RECLAIM is
+ 		 * unreliable and fails to actually reclaim our
+ 		 * dirty pages -- unless you try over and over
+ 		 * again with !__GFP_NORETRY. However, we still
+ 		 * want to fail this allocation rather than
+ 		 * trigger the out-of-memory killer and for
+ 		 * this we want __GFP_RETRY_MAYFAIL.
+ 		 */
+ 		*gfp |=3D __GFP_RETRY_MAYFAIL | __GFP_NOWARN;
+=20
+ 		/* Retry once after shrinking and gfp modification. */
+ 		cond_resched();
+ 		folio =3D shmem_read_folio_gfp(mapping, folio_index, *gfp);
+ 	}
+=20
+ 	return folio;
+ }
+=20
+ int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *=
st,
+ 			 size_t size, struct intel_memory_region *mr,
+ 			 struct address_space *mapping,
+ 			 unsigned int max_segment)
+ {
+ 	unsigned int page_count; /* restricted by sg_alloc_table */
+ 	unsigned long pages_done =3D 0;
+ 	struct scatterlist *sg;
+ 	unsigned long next_pfn =3D 0;	/* suppress gcc warning */
+ 	struct folio *folio =3D NULL;
+ 	gfp_t noreclaim;
+ 	int ret;
+=20
+ 	ret =3D validate_set_page_count(size, &page_count, mr);
+ 	if (ret)
+ 		return ret;
+=20
+ 	if (max_segment < PAGE_SIZE || !PAGE_ALIGNED(max_segment))
+ 		return -EINVAL;
+=20
  	if (sg_alloc_table(st, page_count, GFP_KERNEL | __GFP_NOWARN))
  		return -ENOMEM;
 =20
@@@ -101,61 -164,20 +164,20 @@@
 =20
  	sg =3D st->sgl;
  	st->nents =3D 0;
- 	for (i =3D 0; i < page_count; i++) {
+ 	while (pages_done < page_count) {
  		unsigned long folio_page_index;
  		unsigned long nr_pages;
- 		const unsigned int shrink[] =3D {
- 			I915_SHRINK_BOUND | I915_SHRINK_UNBOUND,
- 			0,
- 		}, *s =3D shrink;
  		gfp_t gfp =3D noreclaim;
 =20
- 		if (!i || (next_pfn >=3D folio_pfn(folio) + folio_nr_pages(folio))) {
+ 		if (!pages_done || (next_pfn >=3D folio_pfn(folio) + folio_nr_pages(fol=
io))) {
  			/* Grab the next folio if we exhausted the current one. */
- 			do {
- 				cond_resched();
- 				folio =3D shmem_read_folio_gfp(mapping, i, gfp);
- 				folio_page_index =3D 0;
- 				if (!IS_ERR(folio))
- 					break;
-=20
- 				if (!*s) {
- 					ret =3D PTR_ERR(folio);
- 					goto err_sg;
- 				}
-=20
- 				i915_gem_shrink(NULL, i915, 2 * page_count, NULL, *s++);
-=20
- 				/*
- 				 * We've tried hard to allocate the memory by reaping
- 				 * our own buffer, now let the real VM do its job and
- 				 * go down in flames if truly OOM.
- 				 *
- 				 * However, since graphics tend to be disposable,
- 				 * defer the oom here by reporting the ENOMEM back
- 				 * to userspace.
- 				 */
- 				if (!*s) {
- 					/* reclaim and warn, but no oom */
- 					gfp =3D mapping_gfp_mask(mapping);
-=20
- 					/*
- 					 * Our bo are always dirty and so we require
- 					 * kswapd to reclaim our pages (direct reclaim
- 					 * does not effectively begin pageout of our
- 					 * buffers on its own). However, direct reclaim
- 					 * only waits for kswapd when under allocation
- 					 * congestion. So as a result __GFP_RECLAIM is
- 					 * unreliable and fails to actually reclaim our
- 					 * dirty pages -- unless you try over and over
- 					 * again with !__GFP_NORETRY. However, we still
- 					 * want to fail this allocation rather than
- 					 * trigger the out-of-memory killer and for
- 					 * this we want __GFP_RETRY_MAYFAIL.
- 					 */
- 					gfp |=3D __GFP_RETRY_MAYFAIL | __GFP_NOWARN;
- 				}
- 			} while (1);
+ 			folio =3D shmem_shrink_get_folio(mapping, pages_done,
+ 						       &gfp, page_count, i915);
+ 			folio_page_index =3D 0;
+ 			if (IS_ERR(folio)) {
+ 				ret =3D PTR_ERR(folio);
+ 				goto err_sg;
+ 			}
  		} else {
  			/*
  			 * Otherwise, we are still inside the same folio,
@@@ -165,12 -187,12 +187,12 @@@
  		}
 =20
  		nr_pages =3D min3(folio_nr_pages(folio) - folio_page_index,
- 				page_count - i, max_segment / PAGE_SIZE);
+ 				page_count - pages_done, max_segment / PAGE_SIZE);
 =20
- 		if (!i ||
+ 		if (!st->nents ||
  		    sg->length >=3D max_segment ||
  		    folio_pfn(folio) !=3D next_pfn) {
- 			if (i)
+ 			if (st->nents)
  				sg =3D sg_next(sg);
 =20
  			st->nents++;
@@@ -187,7 -209,7 +209,7 @@@
  		 * can be merged into the same SG entry.
  		 */
  		next_pfn =3D folio_pfn(folio) + folio_page_index + nr_pages;
- 		i +=3D nr_pages - 1;
+ 		pages_done +=3D nr_pages;
 =20
  		/* Check that the i965g/gm workaround works. */
  		GEM_BUG_ON(gfp & __GFP_DMA32 && next_pfn >=3D 0x00100000UL);
diff --combined drivers/gpu/drm/xe/xe_device.c
index 7f655f824db54,0f3309c7a3f1a..0000000000000
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@@ -8,7 -8,9 +8,9 @@@
  #include <linux/aperture.h>
  #include <linux/delay.h>
  #include <linux/error-injection.h>
+ #include <linux/nodemask.h>
  #include <linux/units.h>
+ #include <linux/workqueue.h>
 =20
  #include <drm/drm_client.h>
  #include <drm/drm_gem_ttm_helper.h>
@@@ -69,6 -71,7 +71,7 @@@
  #include "xe_soc_remapper.h"
  #include "xe_survivability_mode.h"
  #include "xe_sriov.h"
+ #include "xe_sriov_vf_ccs.h"
  #include "xe_svm.h"
  #include "xe_sysctrl.h"
  #include "xe_tile.h"
@@@ -81,6 -84,7 +84,7 @@@
  #include "xe_vsec.h"
  #include "xe_wait_user_fence.h"
  #include "xe_wa.h"
+ #include "xe_wedge.h"
 =20
  #include <generated/xe_device_wa_oob.h>
  #include <generated/xe_wa_oob.h>
@@@ -125,6 -129,8 +129,8 @@@ static int xe_file_open(struct drm_devi
  		put_task_struct(task);
  	}
 =20
+ 	xe_debugfs_client_add(file);
+=20
  	return 0;
  }
 =20
@@@ -238,7 -244,7 +244,7 @@@ static long xe_drm_ioctl(struct file *f
  	struct xe_device *xe =3D to_xe_device(file_priv->minor->dev);
  	long ret;
 =20
- 	if (xe_device_wedged(xe))
+ 	if (xe_wedged(xe))
  		return -ECANCELED;
 =20
  	ACQUIRE(xe_pm_runtime_ioctl, pm)(xe);
@@@ -256,7 -262,7 +262,7 @@@ static long xe_drm_compat_ioctl(struct=20
  	struct xe_device *xe =3D to_xe_device(file_priv->minor->dev);
  	long ret;
 =20
- 	if (xe_device_wedged(xe))
+ 	if (xe_wedged(xe))
  		return -ECANCELED;
 =20
  	ACQUIRE(xe_pm_runtime_ioctl, pm)(xe);
@@@ -373,6 -379,9 +379,9 @@@ bool xe_device_is_admin_only(const stru
  }
  #endif
 =20
+ /* Number of allocated struct xe_device */
+ static atomic_t xe_device_count;
+=20
  static void xe_device_destroy(struct drm_device *dev, void *dummy)
  {
  	struct xe_device *xe =3D to_xe_device(dev);
@@@ -382,6 -391,9 +391,9 @@@
  	if (xe->preempt_fence_wq)
  		destroy_workqueue(xe->preempt_fence_wq);
 =20
+ 	if (xe->rebind_wq)
+ 		destroy_workqueue(xe->rebind_wq);
+=20
  	if (xe->ordered_wq)
  		destroy_workqueue(xe->ordered_wq);
 =20
@@@ -392,6 -404,9 +404,9 @@@
  		destroy_workqueue(xe->destroy_wq);
 =20
  	ttm_device_fini(&xe->ttm);
+=20
+ 	if (atomic_dec_and_test(&xe_device_count))
+ 		wake_up_var(&xe_device_count);
  }
 =20
  /**
@@@ -429,6 -444,10 +444,10 @@@ struct xe_device *xe_device_create(stru
  	if (err)
  		return ERR_PTR(err);
 =20
+ 	xe->userptr_repin_timeout_ms =3D num_online_nodes() > 1 ?
+ 		XE_USERPTR_REPIN_TIMEOUT_MS_NUMA_DEFAULT :
+ 		XE_USERPTR_REPIN_TIMEOUT_MS_DEFAULT;
+=20
  	return xe;
  }
  ALLOW_ERROR_INJECTION(xe_device_create, ERRNO); /* See xe_pci_probe() */
@@@ -462,6 -481,7 +481,7 @@@ int xe_device_init_early(struct xe_devi
  		return err;
 =20
  	xe_bo_dev_init(&xe->bo_device);
+ 	atomic_inc(&xe_device_count);
  	err =3D drmm_add_action_or_reset(&xe->drm, xe_device_destroy, NULL);
  	if (err)
  		return err;
@@@ -507,10 -527,11 +527,11 @@@
 =20
  	xe->preempt_fence_wq =3D alloc_ordered_workqueue("xe-preempt-fence-wq",
  						       WQ_MEM_RECLAIM);
+ 	xe->rebind_wq =3D alloc_workqueue("xe-rebind-wq", WQ_UNBOUND, 0);
  	xe->ordered_wq =3D alloc_ordered_workqueue("xe-ordered-wq", 0);
  	xe->unordered_wq =3D alloc_workqueue("xe-unordered-wq", WQ_PERCPU, 0);
  	xe->destroy_wq =3D alloc_workqueue("xe-destroy-wq", WQ_PERCPU | WQ_MEM_R=
ECLAIM, 0);
- 	if (!xe->ordered_wq || !xe->unordered_wq ||
+ 	if (!xe->ordered_wq || !xe->unordered_wq || !xe->rebind_wq ||
  	    !xe->preempt_fence_wq || !xe->destroy_wq) {
  		/*
  		 * Cleanup done in xe_device_destroy via
@@@ -668,7 -689,7 +689,7 @@@ static void vf_update_device_info(struc
  	xe->info.has_heci_cscfi =3D 0;
  	xe->info.has_heci_gscfi =3D 0;
  	xe->info.has_i2c =3D 0;
- 	xe->info.has_late_bind =3D 0;
+ 	xe->info.late_bind_mask =3D 0;
  	xe->info.skip_guc_pc =3D 1;
  	xe->info.skip_pcode =3D 1;
  	xe->info.has_drm_ras =3D false;
@@@ -690,16 -711,6 +711,6 @@@ static int xe_device_vram_alloc(struct=20
  	return 0;
  }
 =20
- static void wedged_work(struct work_struct *work);
- static void xe_device_wedged_fini(struct drm_device *drm, void *arg);
-=20
- static int xe_device_wedged_init(struct xe_device *xe)
- {
- 	INIT_WORK(&xe->wedged.work, wedged_work);
-=20
- 	return drmm_add_action_or_reset(&xe->drm, xe_device_wedged_fini, xe);
- }
-=20
  /**
   * xe_device_probe_early: Device early probe
   * @xe: xe device instance
@@@ -714,9 -725,6 +725,6 @@@ int xe_device_probe_early(struct xe_dev
  {
  	int err;
 =20
- 	xe_wa_device_init(xe);
- 	xe_wa_process_device_oob(xe);
-=20
  	err =3D xe_mmio_probe_early(xe);
  	if (err)
  		return err;
@@@ -759,16 -767,11 +767,11 @@@
  	 */
  	assert_lmem_ready(xe);
 =20
- 	xe->wedged.mode =3D xe_device_validate_wedged_mode(xe, xe_modparam.wedge=
d_mode) ?
- 			  XE_DEFAULT_WEDGED_MODE : xe_modparam.wedged_mode;
- 	drm_dbg(&xe->drm, "wedged_mode: setting mode (%u) %s\n",
- 		xe->wedged.mode, xe_wedged_mode_to_string(xe->wedged.mode));
-=20
  	err =3D xe_device_vram_alloc(xe);
  	if (err)
  		return err;
 =20
- 	err =3D xe_device_wedged_init(xe);
+ 	err =3D xe_wedge_init(xe);
  	if (err)
  		return err;
 =20
@@@ -776,6 -779,25 +779,25 @@@
  }
  ALLOW_ERROR_INJECTION(xe_device_probe_early, ERRNO); /* See xe_pci_probe(=
) */
 =20
+ static void override_has_cached_pt(struct xe_device *xe)
+ {
+ 	struct xe_gt *gt;
+ 	u8 id;
+=20
+ 	for_each_gt(gt, xe, id) {
+ 		/*
+ 		 * Wa_16029380221: The affected GT will always use
+ 		 * non-coherent access to page tables, so we must do
+ 		 * uncached writes from the CPU.
+ 		 */
+ 		if (XE_GT_WA(gt, 16029380221))
+ 			xe->info.has_cached_pt =3D false;
+=20
+ 		if (XE_GT_WA(gt, 14026539277))
+ 			xe->info.has_cached_pt =3D false;
+ 	}
+ }
+=20
  static int probe_has_flat_ccs(struct xe_device *xe)
  {
  	struct xe_gt *gt;
@@@ -858,14 -880,6 +880,6 @@@ static void detect_preproduction_hw(str
  	}
  }
 =20
- static void xe_device_wedged_fini(struct drm_device *drm, void *arg)
- {
- 	struct xe_device *xe =3D arg;
-=20
- 	if (atomic_read(&xe->wedged.flag))
- 		xe_pm_runtime_put(xe);
- }
-=20
  #ifdef CONFIG_DRM_XE_DEBUG_PAGE_SIZE
  static int xe_debug_page_size_alloc_ctrl_init(struct xe_device *xe)
  {
@@@ -893,6 -907,15 +907,15 @@@ static void xe_uid_probe(struct xe_devi
  		xe->device_uid =3D xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVIC=
E_UID);
  }
 =20
+ static void xe_device_force_wake_stop(struct xe_device *xe)
+ {
+ 	struct xe_gt *gt;
+ 	u8 id;
+=20
+ 	for_each_gt(gt, xe, id)
+ 		xe_force_wake_stop(gt_to_fw(gt));
+ }
+=20
  int xe_device_probe(struct xe_device *xe)
  {
  	struct xe_tile *tile;
@@@ -926,16 -949,13 +949,13 @@@
  			return err;
  	}
 =20
- 	/*
- 	 * Wa_16029380221: The affected GT will always use non-coherent
- 	 * access to page tables, so we must do uncached writes from the
- 	 * CPU.
- 	 */
- 	for_each_gt(gt, xe, id)
- 		if (XE_GT_WA(gt, 16029380221))
- 			xe->info.has_cached_pt =3D false;
+ 	override_has_cached_pt(xe);
 =20
  	for_each_tile(tile, xe, id) {
+ 		err =3D xe_tile_wopcm_init(tile);
+ 		if (err)
+ 			return err;
+=20
  		err =3D xe_ggtt_init_early(tile->mem.ggtt);
  		if (err)
  			return err;
@@@ -983,7 -1003,9 +1003,9 @@@
  	if (err)
  		return err;
 =20
- 	xe_ras_init(xe);
+ 	err =3D xe_ras_init(xe);
+ 	if (err)
+ 		return err;
 =20
  	/*
  	 * Now that GT is initialized (TTM in particular),
@@@ -1069,69 -1091,67 +1091,67 @@@
  	if (err)
  		return err;
 =20
- 	xe_display_register(xe);
+ 	for_each_gt(gt, xe, id)
+ 		xe_gt_sanitize_freq(gt);
 =20
  	err =3D xe_oa_register(xe);
  	if (err)
- 		goto err_unregister_display;
+ 		goto err_unregister_drm;
 =20
  	err =3D xe_pmu_register(&xe->pmu);
  	if (err)
- 		goto err_unregister_display;
+ 		goto err_unregister_drm;
 =20
  	err =3D xe_device_sysfs_init(xe);
  	if (err)
- 		goto err_unregister_display;
+ 		goto err_unregister_drm;
+=20
+ 	xe_vsec_init(xe);
 =20
  	xe_debugfs_register(xe);
 =20
  	err =3D xe_hwmon_register(xe);
  	if (err)
- 		goto err_unregister_display;
+ 		goto err_unregister_vsec;
 =20
  	err =3D xe_i2c_probe(xe);
  	if (err)
  		goto err_unregister_hwmon;
 =20
- 	for_each_gt(gt, xe, id)
- 		xe_gt_sanitize_freq(gt);
-=20
- 	xe_vsec_init(xe);
-=20
  	err =3D xe_sriov_init_late(xe);
  	if (err)
  		goto err_unregister_hwmon;
 =20
  	detect_preproduction_hw(xe);
 =20
- 	/*
- 	 * Process and log any errors detected by hardware. Possible results can
- 	 * include declaring the device as wedged, which must be done only after
- 	 * xe_device_wedged_fini() is registered.
- 	 */
- 	xe_ras_process_errors(xe);
-=20
  	err =3D devm_add_action_or_reset(xe->drm.dev, xe_device_sanitize, xe);
  	if (err)
  		goto err_unregister_hwmon;
 =20
+ 	/* Keep last: audio component bind would capture concurrent devm resourc=
es */
+ 	xe_display_register(xe);
+=20
  	return 0;
 =20
  err_unregister_hwmon:
  	xe_hwmon_unregister(xe);
- err_unregister_display:
- 	xe_display_unregister(xe);
+ err_unregister_vsec:
+ 	xe_vsec_remove(xe);
+ err_unregister_drm:
  	drm_dev_unplug(&xe->drm);
+ 	xe_device_force_wake_stop(xe);
 =20
  	return err;
  }
 =20
  void xe_device_remove(struct xe_device *xe)
  {
- 	xe_hwmon_unregister(xe);
  	xe_display_unregister(xe);
+ 	xe_hwmon_unregister(xe);
+ 	xe_vsec_remove(xe);
 =20
  	drm_dev_unplug(&xe->drm);
+ 	xe_device_force_wake_stop(xe);
 =20
  	xe_bo_pci_dev_remove_all(xe);
  }
@@@ -1143,6 -1163,8 +1163,8 @@@ void xe_device_shutdown(struct xe_devic
 =20
  	drm_dbg(&xe->drm, "Shutting down device\n");
 =20
+ 	xe_hwmon_unregister(xe);
+=20
  	xe_display_shutdown(xe);
 =20
  	xe_irq_suspend(xe);
@@@ -1349,153 -1371,6 +1371,6 @@@ u64 xe_device_uncanonicalize_addr(struc
  	return address & GENMASK_ULL(xe->info.va_bits - 1, 0);
  }
 =20
- /**
-  * DOC: Xe Device Wedging
-  *
-  * Xe driver uses drm device wedged uevent as documented in Documentation=
/gpu/drm-uapi.rst.
-  * When device is in wedged state, every IOCTL will be blocked and GT can=
not
-  * be used. The conditions under which the driver declares the device wed=
ged
-  * depend on the wedged mode configuration (see &enum xe_wedged_mode). The
-  * default recovery method for a wedged state is rebind/bus-reset.
-  *
-  * Another recovery method is vendor-specific. Below are the cases that s=
end
-  * ``WEDGED=3Dvendor-specific`` recovery method in drm device wedged ueve=
nt.
-  *
-  * Case: Firmware Flash
-  * --------------------
-  *
-  * Identification Hint
-  * +++++++++++++++++++
-  *
-  * ``WEDGED=3Dvendor-specific`` drm device wedged uevent with
-  * :ref:`Runtime Survivability mode <xe-survivability-mode>` is used to n=
otify
-  * admin/userspace consumer about the need for a firmware flash.
-  *
-  * Recovery Procedure
-  * ++++++++++++++++++
-  *
-  * Once ``WEDGED=3Dvendor-specific`` drm device wedged uevent is received=
, follow
-  * the below steps
-  *
-  * - Check Runtime Survivability mode sysfs.
-  *   If enabled, firmware flash is required to recover the device.
-  *
-  *   /sys/bus/pci/devices/<device>/survivability_mode
-  *
-  * - Admin/userspace consumer can use firmware flashing tools like fwupd =
to flash
-  *   firmware and restore device to normal operation.
-  */
-=20
- static void wedged_work(struct work_struct *work)
- {
- 	struct xe_device *xe =3D container_of(work, struct xe_device, wedged.wor=
k);
-=20
- 	/* Notify userspace of wedged device */
- 	drm_dev_wedged_event(&xe->drm, xe->wedged.method, NULL);
- }
-=20
- #define WEDGED_URL	"https://docs.kernel.org/gpu/drm-uapi.html#device-wedg=
ing"
- #define XE_BUG_URL	"https://gitlab.freedesktop.org/drm/xe/kernel/issues/n=
ew"
-=20
- /**
-  * xe_device_declare_wedged - Declare device wedged
-  * @xe: xe device instance
-  * @method: method(s) to be used for recovery
-  *
-  * This is a final state that can only be cleared with the recovery method
-  * specified in the drm wedged uevent.
-  *
-  * In this state every IOCTL will be blocked so the GT cannot be used.
-  * In general it will be called upon any critical error such as gt reset
-  * failure or guc loading failure. Userspace will be notified of this sta=
te
-  * through device wedged uevent.
-  * If xe.wedged module parameter is set to 2, this function will be called
-  * on every single execution timeout (a.k.a. GPU hang) right after devcor=
edump
-  * snapshot capture. In this mode, GT reset won't be attempted so the sta=
te of
-  * the issue is preserved for further debugging.
-  */
- void xe_device_declare_wedged(struct xe_device *xe, unsigned long method)
- {
- 	struct xe_gt *gt;
- 	u8 id;
-=20
- 	if (xe->wedged.mode =3D=3D XE_WEDGED_MODE_NEVER) {
- 		drm_dbg(&xe->drm, "Wedged mode is forcibly disabled\n");
- 		return;
- 	}
-=20
- 	if (!atomic_xchg(&xe->wedged.flag, 1)) {
- 		xe->needs_flr_on_fini =3D true;
- 		xe_pm_runtime_get_noresume(xe);
-=20
- 		xe_log_err_fatal(xe, WEDGED, -EIO, "Device declared wedged!\n");
- 		xe_err_once(xe, "IOCTLs and executions are now blocked!\n"
- 			    "For recovery procedure, refer to %s\n"
- 			    "Please file a _new_ bug report at %s\n",
- 			    WEDGED_URL, XE_BUG_URL);
-=20
- 		for_each_initialized_gt(gt, xe, id)
- 			xe_gt_declare_wedged(gt);
-=20
- 		/*
- 		 * XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET is intended for debugging
- 		 * hangs, so wedge the device with 'none' recovery method and have
- 		 * it available to the user for debugging.
- 		 */
- 		if (xe->wedged.mode =3D=3D XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET)
- 			xe->wedged.method =3D DRM_WEDGE_RECOVERY_NONE;
- 		else
- 			xe->wedged.method =3D method;
-=20
- 		schedule_work(&xe->wedged.work);
- 	}
- }
-=20
- /**
-  * xe_device_validate_wedged_mode - Check if given mode is supported
-  * @xe: the &xe_device
-  * @mode: requested mode to validate
-  *
-  * Check whether the provided wedged mode is supported.
-  *
-  * Return: 0 if mode is supported, error code otherwise.
-  */
- int xe_device_validate_wedged_mode(struct xe_device *xe, unsigned int mod=
e)
- {
- 	if (mode > XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET) {
- 		drm_dbg(&xe->drm, "wedged_mode: invalid value (%u)\n", mode);
- 		return -EINVAL;
- 	} else if (mode =3D=3D XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET && (IS_SRIO=
V_VF(xe) ||
- 		   (IS_SRIOV_PF(xe) && !IS_ENABLED(CONFIG_DRM_XE_DEBUG)))) {
- 		drm_dbg(&xe->drm, "wedged_mode: (%u) %s mode is not supported for %s\n",
- 			mode, xe_wedged_mode_to_string(mode),
- 			xe_sriov_mode_to_string(xe_device_sriov_mode(xe)));
- 		return -EPERM;
- 	}
-=20
- 	return 0;
- }
-=20
- /**
-  * xe_wedged_mode_to_string - Convert enum value to string.
-  * @mode: the &xe_wedged_mode to convert
-  *
-  * Returns: wedged mode as a user friendly string.
-  */
- const char *xe_wedged_mode_to_string(enum xe_wedged_mode mode)
- {
- 	switch (mode) {
- 	case XE_WEDGED_MODE_NEVER:
- 		return "never";
- 	case XE_WEDGED_MODE_UPON_CRITICAL_ERROR:
- 		return "upon-critical-error";
- 	case XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET:
- 		return "upon-any-hang-no-reset";
- 	default:
- 		return "<invalid>";
- 	}
- }
-=20
  /**
   * xe_device_asid_to_vm() - Find VM from ASID
   * @xe: the &xe_device
@@@ -1520,3 -1395,189 +1395,189 @@@ struct xe_vm *xe_device_asid_to_vm(stru
 =20
  	return vm;
  }
+=20
+ /**
+  * xe_device_exit() - Device subsystem exit function.
+  *
+  * Exit function to be called at module unload time.
+  */
+ void xe_device_exit(void)
+ {
+ 	/*
+ 	 * Wait for all devices to be freed. 20s is well above the typical
+ 	 * maximum dma_fence signalling time, so warn and keep waiting if
+ 	 * we're still not done by then, since it may indicate a leaked
+ 	 * xe_device reference is stalling module unload.
+ 	 */
+ 	if (!wait_var_event_timeout(&xe_device_count,
+ 				    !atomic_read(&xe_device_count),
+ 				    HZ * 20)) {
+ 		pr_warn("%s: Waiting for %d xe device(s) to be freed before unloading.\=
n",
+ 			DRIVER_NAME, atomic_read(&xe_device_count));
+ 		wait_var_event(&xe_device_count, !atomic_read(&xe_device_count));
+ 	}
+ }
+=20
+ /**
+  * xe_device_suspend() - Common helper for system suspend and FLR prepare
+  * @xe: xe device instance
+  * @hibernate: true if preparing for S4 hibernation, false for < S4 suspe=
nd
+  * @flr: indicate FLR prepare
+  *
+  * Return: 0 on success, negative error code otherwise.
+  */
+ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
+ {
+ 	struct xe_gt *gt;
+ 	u8 id;
+ 	int err;
+=20
+ 	err =3D xe_pxp_pm_suspend(xe->pxp);
+ 	if (err)
+ 		return err;
+=20
+ 	xe_late_bind_pm_suspend(&xe->late_bind);
+=20
+ 	xe_hwmon_suspend(xe, false);
+=20
+ 	for_each_gt(gt, xe, id)
+ 		xe_gt_suspend_prepare(gt);
+=20
+ 	if (flr) {
+ 		for_each_gt(gt, xe, id)
+ 			xe_gt_flr_prepare(gt);
+ 	} else {
+ 		xe_display_pm_suspend(xe);
+=20
+ 		if (xe_pm_needs_bo_evict(xe, hibernate)) {
+ 			/* FIXME: Super racey... */
+ 			err =3D xe_bo_evict_all(xe);
+ 			if (err)
+ 				goto err_display;
+ 		}
+=20
+ 		for_each_gt(gt, xe, id) {
+ 			err =3D xe_gt_suspend(gt);
+ 			if (err)
+ 				goto err_display;
+ 		}
+ 	}
+=20
+ 	for_each_gt(gt, xe, id)
+ 		xe_force_wake_assert_settled(gt_to_fw(gt));
+=20
+ 	xe_irq_suspend(xe);
+=20
+ 	if (flr) {
+ 		unmap_mapping_range(xe->drm.anon_inode->i_mapping, 0, 0, 1);
+ 	} else {
+ 		xe_display_pm_suspend_late(xe);
+=20
+ 		xe_i2c_pm_suspend(xe);
+ 	}
+=20
+ 	return 0;
+=20
+ err_display:
+ 	xe_display_pm_resume(xe);
+ 	xe_pxp_pm_resume(xe->pxp);
+ 	xe_hwmon_suspend_abort(xe);
+ 	return err;
+ }
+=20
+ /**
+  * xe_device_resume() - Common helper for system resume and re-initializa=
tion post FLR
+  * @xe: xe device instance
+  * @flr: indicate re-initialization post FLR
+  *
+  * Return: 0 on success, negative error code otherwise.
+  */
+ int xe_device_resume(struct xe_device *xe, bool flr)
+ {
+ 	struct xe_tile *tile;
+ 	struct xe_gt *gt;
+ 	u8 id;
+ 	int err;
+=20
+ 	err =3D xe_pcode_ready(xe, true);
+ 	if (err)
+ 		return err;
+=20
+ 	assert_lmem_ready(xe);
+=20
+ 	for_each_tile(tile, xe, id)
+ 		xe_wa_apply_tile_workarounds(tile);
+=20
+ 	if (flr) {
+ 		err =3D xe_bo_restore_map(xe);
+ 		if (err)
+ 			return err;
+=20
+ 		for_each_gt(gt, xe, id) {
+ 			err =3D xe_gt_reinit(gt);
+ 			if (err)
+ 				return err;
+ 		}
+=20
+ 		err =3D xe_cpu_bind_reinit(xe);
+ 		if (err)
+ 			return err;
+ 	}
+=20
+ 	for_each_gt(gt, xe, id)
+ 		xe_gt_resume_early(gt);
+=20
+ 	if (!flr) {
+ 		xe_display_pm_resume_early(xe);
+=20
+ 		/*
+ 		 * This only restores pinned memory which is the memory required for the
+ 		 * GT(s) to resume.
+ 		 */
+ 		err =3D xe_bo_restore_early(xe);
+ 		if (err)
+ 			return err;
+ 	}
+=20
+ 	for_each_tile(tile, xe, id)
+ 		xe_ggtt_resume(tile->mem.ggtt);
+=20
+ 	xe_i2c_pm_resume(xe, true);
+=20
+ 	xe_sysctrl_pm_resume(xe);
+=20
+ 	xe_irq_resume(xe);
+=20
+ 	for_each_gt(gt, xe, id) {
+ 		err =3D xe_gt_resume(gt);
+ 		if (err)
+ 			break;
+ 	}
+=20
+ 	if (flr) {
+ 		if (err)
+ 			return err;
+ 	} else {
+ 		/*
+ 		 * Try to bring up display before bailing from GT resume failure,
+ 		 * so we don't leave the user clueless with a blank screen.
+ 		 */
+ 		xe_display_pm_resume(xe);
+ 		if (err)
+ 			return err;
+=20
+ 		err =3D xe_bo_restore_late(xe);
+ 		if (err)
+ 			return err;
+=20
+ 		if (IS_VF_CCS_READY(xe))
+ 			xe_sriov_vf_ccs_register_context(xe);
+ 	}
+=20
+ 	xe_pxp_pm_resume(xe->pxp);
+=20
+ 	xe_late_bind_pm_resume(&xe->late_bind);
+ 	xe_hwmon_resume(xe, false);
+=20
+ 	return 0;
+ }

--ZLUJ3PD89lXoizhQ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWza8ACgkQJNaLcl1U
h9BmzQf/c+yBkRIk/tNM3uifS8urpirKhEgx4mInyyBVmbFZra193hgquQtaeDhM
kMH9L/Wc8WbosmGryyiBTeyf3Tb4Z/rz3obZBljHJCmKLkszpHMnBqrsFb3aAjNS
09ot7K3lvSSiF/oki7Q248qQCfOAoaR5Ti7vTbYqy9axal4RgLC7XWt+AwRIWV+G
CdwP02YJStuFQV+/BAWv7MvrEClYsHjl0WMg2HpuarAnB65K0xyMM4kh2w9u02/B
8kX0nS0MHjvAIc4SSjVpX7bvUwbAIsaCFQzuVBG2nQa3yOXeTPrJImGJWXZ3TOWk
giombiWPVTJT2K6p0gBlmBZ4FDfUNQ==
=+GHl
-----END PGP SIGNATURE-----

--ZLUJ3PD89lXoizhQ--
