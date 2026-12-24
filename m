Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F22B606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9dOPpF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9724F10EC57;
	Thu, 24 Dec 2026 23:45:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C15A10EC57
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:45:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7FA6E600FC;
 Thu, 24 Dec 2026 23:45:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FAC31F000DA;
 Thu, 24 Dec 2026 23:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798155911;
 bh=QgN4LGnIkrgDGX2NkhbOgrGD87zeBG5M67NjiWd9NGI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b9dOPpF6HZbaNch8MwZPr90Z//gq0jyxmmYBaHdGeyPhRZ2B+t3LgZiccganF8tjw
 k3y1jFWwSSvP5bKv7+PRlj0JhSoSF9ipLvhPSNo6bioyRKzyZ8mIKVRDFxZNPUx2IZ
 AipRMR1Wj5ko51bu5bLiVSigif6XepcPkAIImCjS2F7m5nImyYmL0DiSLQEFBfrZcK
 IpkXISGHIc8yFBH+m+BE/k9qESa2VYjkC8+PA6cq/M1HIjCKXyssg6P8SAW5VCB0uj
 6dec+UjRuDjoN3K7jBFi+J2YNXtL6hxndFQf6IEKBpe0JLLCMt5zotMvR4olCWRWoc
 unYTLVmc9tVng==
Message-ID: <sashiko-outbox-287758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] iommu/msm: track a context master per device and
 IOMMU
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-2-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-2-66f5809aaf3d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:45:10 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iommu/msm: single dom_node corrupts lists in
  msm_iommu_attach_dev()
- [Medium] iommu/msm: insert_iommu_master() list_add() races with TLB
  flush walks
- [Medium] iommu/msm: msm_iommu_iova_to_phys() uses wrong master on
  shared IOMMUs
- [Medium] iommu/msm: TLB flush iterates all masters on iommu->ctx_list
- [Low] iommu/msm: second Fixes tag and commit log misattribute bug to
  da33e87bd2bf
- [Low] iommu/msm: open-coded ctx_list lookup duplicates
  find_master_for_dev()
- [Low] iommu/msm: stale dev->iommu->priv breaks start_of_xlate_pass()
  on race
--

commit 9995453d786336be9995f48abf2f560ef523e2fd
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> iommu/msm: track a context master per device and IOMMU
>
> insert_iommu_master() decided whether to allocate a struct
> msm_iommu_ctx_dev by testing whether the IOMMU's ctx_list was empty,
> caching the result in dev_iommu_priv, then unconditionally dereferenced
> the master:
>
>         master =3D dev_iommu_priv_get(dev);
>         if (list_empty(&(*iommu)->ctx_list)) {
>                 master =3D kzalloc_obj(...);
>                 ...
>         }
>         for (sid =3D 0; sid < master->num_mids; sid++)
>
> Neither key is right. A master describes one device on one IOMMU
> instance: the attach and lookup paths find a device on an IOMMU by
> walking that IOMMU's ctx_list for a master whose of_node matches. The
> ctx_list emptiness test is per-IOMMU, and the dev_iommu_priv cache is
> per-device, so the two disagree as soon as one device spans several
> IOMMUs. On apq8064 the GPU uses &gfx3d and &gfx3d1 and the display
> controller uses &mdp_port0 and &mdp_port1, each instance carrying the
> same stream IDs.
>
> The per-device cache also turns into a NULL dereference. When the first
> of a device's IOMMUs registers, iommu_device_register() walks the bus and
> drives ->of_xlate(), which links a master onto that IOMMU's ctx_list. The
> device cannot finish probing because its second IOMMU is not registered
> yet (-EPROBE_DEFER); that tears down dev->iommu and drops the cached
> master, but the master stays linked on the first IOMMU's ctx_list. Once
> the second IOMMU registers, its bus walk replays of_iommu_configure() for
> all of the device's entries, so ->of_xlate() runs again for the first
> IOMMU: dev_iommu_priv is NULL while ctx_list is not empty, allocation is
> skipped and master->num_mids dereferences NULL:
>
>   qcom_iommu_of_xlate from of_iommu_xlate
>   of_iommu_xlate from of_iommu_configure
>   of_iommu_configure from platform_dma_configure
>   platform_dma_configure from __iommu_probe_device
>   __iommu_probe_device from probe_iommu_group
>   probe_iommu_group from bus_for_each_dev
>   bus_for_each_dev from iommu_device_register
>   iommu_device_register from msm_iommu_probe
>
> The faulty guard has been there since the driver gained generic master
> bindings, but it stayed dormant for years because a device's ->of_xlate()
> only ran once all of its IOMMUs were present. It became reachable when
> iommu_fwspec_init() started deferring per instance on the ->ready flag,
> which is what lets a master be stranded on the first IOMMU and then have
> ->of_xlate() replayed with dev_iommu_priv already reset. Hence the two
> Fixes below: the first introduced the guard, the second made it fatal.
>
> Look the master up in the target IOMMU's ctx_list instead, allocating one
> only when that IOMMU has none for the device yet. Each instance now keeps
> its own master and gets programmed with the full set of stream IDs.
>
> That replay also means a master outlives the attempt that built it, so
> the stream IDs it already holds have to be dropped before the next
> attempt collects them again, or every ID is seen twice and the whole set
> is reported as repeated. dev_iommu_priv is now free, and it is allocated
> and cleared together with dev->iommu, so use it to recognise the first
> ->of_xlate() of an attempt and reset the device's masters there.
>
> Fixes: f78ebca8ff3d ("iommu/msm: Add support for generic master bindings")
> Fixes: da33e87bd2bf ("iommu: Handle yet another race around registration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
Is the second Fixes tag accurate?  Commit da33e87bd2bf ("iommu: Handle yet
another race around registration") only added the following check in
iommu_fwspec_init():

  if (!dev->iommu && !READ_ONCE(iommu->ready))
      return -EPROBE_DEFER;

On the crash stack trace quoted above, iommu_init_device() allocates
dev->iommu via dev_iommu_get() before calling dev->bus->dma_configure(), so
the !dev->iommu condition is already false.  Even on a client-probe path
where dev->iommu starts NULL, once the first IOMMU entry succeeds
iommu_fwspec_init() allocates dev->iommu, so ->ready cannot defer on the
second IOMMU entry either.

Deferral on the unregistered second IOMMU comes from the !iommu check, while
bcb81ac6ae3c ("iommu: Get DT/ACPI parsing into the proper probe path") and
3832862eb9c4 ("iommu: Keep dev->iommu state consistent") caused
of_iommu_configure() to run during iommu_device_register() and free
dev->iommu on failure.  Updating the second Fixes tag and the explanation of
->ready would avoid misleading stable backports.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index 3c5e3e4f738d8..70355384616de 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c
> @@ -603,24 +603,51 @@ static void print_ctx_regs(void __iomem *base, int =
ctx)
>  	       GET_SCTLR(base, ctx), GET_ACTLR(base, ctx));
>  }
> =20
> +/*
> + * ->of_xlate() is replayed from scratch every time the client device's =
probe
> + * is retried, so the stream IDs gathered by the previous attempt have t=
o be
> + * dropped before the new set is collected. dev_iommu_priv lives in dev-=
>iommu,
> + * which the IOMMU core frees whenever an attempt fails, so a NULL value=
 marks
> + * the first ->of_xlate() call of a pass. The device itself is stored as=
 the
> + * marker, its value is never used.
> + */
> +static void start_of_xlate_pass(struct device *dev)
> +{
> +	struct msm_iommu_dev *iommu;
> +	struct msm_iommu_ctx_dev *master;
> +
> +	if (dev_iommu_priv_get(dev))
> +		return;
> +
> +	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
> +		list_for_each_entry(master, &iommu->ctx_list, list)
> +			if (master->of_node =3D=3D dev->of_node)
> +				master->num_mids =3D 0;
> +
> +	dev_iommu_priv_set(dev, dev);
> +}

[Severity: Low]
Can dev->iommu->priv remain non-NULL across an unlocked window when
of_iommu_configure() fails?  When iommu_init_device() allocates dev->iommu
and drops iommu_probe_device_lock to call dev->bus->dma_configure(),
of_iommu_configure() sees dev_iommu_present as true.  On error it calls
iommu_fwspec_free(), which clears dev->iommu->fwspec but leaves
dev->iommu->priv set, and drops iommu_probe_device_lock before
iommu_init_device() reacquires it and calls dev_iommu_free():

CPU0                                CPU1
iommu_init_device()
  dev_iommu_get(dev)
  mutex_unlock(&iommu_probe_device_lock)
  of_iommu_configure()
    mutex_lock(&iommu_probe_device_lock)
    qcom_iommu_of_xlate()
      dev_iommu_priv_set(dev, dev)
    /* 2nd IOMMU -> -EPROBE_DEFER */
    iommu_fwspec_free(dev)
    mutex_unlock(&iommu_probe_device_lock)
                                    of_iommu_configure()
                                      mutex_lock(&iommu_probe_device_lock)
                                      qcom_iommu_of_xlate()
                                        start_of_xlate_pass()
                                          dev_iommu_priv_get(dev) !=3D NULL
                                            <-- skips num_mids reset

A concurrent replay in that window skips zeroing master->num_mids, causing
insert_iommu_master() to emit spurious repeated stream ID warnings for all
previously recorded IDs.  The comment above start_of_xlate_pass() also does
not account for this path.

>  static int insert_iommu_master(struct device *dev,
>  				struct msm_iommu_dev **iommu,
>  				const struct of_phandle_args *spec)
>  {
> -	struct msm_iommu_ctx_dev *master =3D dev_iommu_priv_get(dev);
> +	struct msm_iommu_ctx_dev *master;
>  	int sid;
> =20
> -	if (list_empty(&(*iommu)->ctx_list)) {
> -		master =3D kzalloc_obj(*master, GFP_ATOMIC);
> -		if (!master) {
> -			dev_err(dev, "Failed to allocate iommu_master\n");
> -			return -ENOMEM;
> -		}
> -		master->of_node =3D dev->of_node;
> -		list_add(&master->list, &(*iommu)->ctx_list);
> -		dev_iommu_priv_set(dev, master);
> +	/* A master describes one device on one IOMMU instance. */
> +	list_for_each_entry(master, &(*iommu)->ctx_list, list)
> +		if (master->of_node =3D=3D dev->of_node)
> +			goto add_sid;

[Severity: Low]
Both start_of_xlate_pass() and insert_iommu_master() run under
msm_iommu_lock and open-code the ctx_list lookup that find_master_for_dev()
already provides earlier in drivers/iommu/msm_iommu.c.  Reusing
find_master_for_dev() in both functions would avoid the duplication and
drop the goto add_sid label.

> +	master =3D kzalloc_obj(*master, GFP_ATOMIC);
> +	if (!master) {
> +		dev_err(dev, "Failed to allocate iommu_master\n");
> +		return -ENOMEM;
>  	}
> +	master->of_node =3D dev->of_node;
> +	list_add(&master->list, &(*iommu)->ctx_list);

[Severity: High]
Can allowing multiple devices on the same IOMMU corrupt priv->list_attached
and lead to a use-after-free?  msm_iommu_ops sets .device_group to
generic_device_group, so each client device gets its own iommu_group and
its own paging domain (struct msm_priv), yet struct msm_iommu_dev only has
a single embedded dom_node list head.

When a second device sharing an IOMMU attaches to its domain in
msm_iommu_attach_dev(), list_add(&iommu->dom_node, &priv->list_attached)
re-links iommu->dom_node onto the second domain without unlinking it from
the first, corrupting both lists.  When either domain is later freed via
msm_iommu_domain_free(), iommu->dom_node or the surviving domain is left
pointing into freed struct msm_priv memory.

[Severity: Medium]
Does list_add(&master->list, &(*iommu)->ctx_list) now race with unlocked
TLB flush traversals?  Before this patch, list_add() only ran when ctx_list
was empty.  Now a second device probing on the same IOMMU can modify
iommu->ctx_list under msm_iommu_lock while an already-attached device walks
iommu->ctx_list without msm_iommu_lock in __flush_iotlb() and
__flush_iotlb_range() (called unlocked from msm_iommu_sync_map(), or under
priv->pgtlock from map/unmap):

CPU0                                CPU1
qcom_iommu_of_xlate()
  spin_lock(&msm_iommu_lock)
  insert_iommu_master()
    list_add(&master->list,         msm_iommu_sync_map()
             &iommu->ctx_list)        __flush_iotlb_range()
                                        list_for_each_entry(...,
                                          &iommu->ctx_list, list)
                                          <-- data race on ctx_list

On weakly ordered ARMv7, this non-RCU list mutation can expose torn list
links or unsynchronized reads of master->num.

[Severity: Medium]
Will msm_iommu_iova_to_phys() translate through the wrong context bank once
a second device adds its master to iommu->ctx_list?
msm_iommu_iova_to_phys() unconditionally uses
list_first_entry(&iommu->ctx_list, struct msm_iommu_ctx_dev, list) instead
of finding the master attached to the queried domain.

Because insert_iommu_master() prepends each new master to the head of
ctx_list, a second device displaces the first device's master.  Calls to
msm_iommu_iova_to_phys() on the first domain then flush TLBs and run
VA-to-PA translation on the second device's context bank.

[Severity: Medium]
Can __flush_iotlb() and __flush_iotlb_range() now invalidate unrelated
context banks and leave stale TLB entries on the domain's own master?  Both
functions iterate over every master on iommu->ctx_list instead of only the
master attached to the domain, flushing other devices' context banks (or
context bank 0 for an unattached master).

In addition, __flush_iotlb_range() advances iova by granule without
resetting it between masters.  Because list_add() prepends the newer master
to ctx_list, the first iteration consumes [iova, iova + size) on the wrong
master and the domain's own master flushes [iova + size, iova + 2*size),
missing the intended IOVA range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D2
