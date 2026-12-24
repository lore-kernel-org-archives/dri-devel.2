Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE73606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Azi4GYkj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E2F310E8C0;
	Thu, 24 Dec 2026 23:47:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4ACCF10E8C0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:47:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E2F7C42A20;
 Thu, 24 Dec 2026 23:47:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F2B1F000DC;
 Thu, 24 Dec 2026 23:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798156058;
 bh=+klLZMI3XZ4jvX1rZJErzunb1jVTQXJEblafBN2nlMY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Azi4GYkjAbamv9SUA04K5X9nAxFV3YwA/4zm/L2QoAWWW7TsP9Qz9ujvIfd7k8TYu
 f2dJH8hxrDFiaynq02U16oUWIWn+yCS++KhGkHt42AzSjXP+AOvimq+AYqkyckMlnz
 I31RYAXirrBQp67BHo8eOkgkvMqtfTRdnVA614bxv3d0f7Wvxgo8EZDur1FxmDP3h9
 Yn9fhErHnMCo1tDF377dYWAc/Mv+Z7rNIae4gI3vPqJnOPNiN8CWNvDOEi/YlbzHSB
 h0GibTvLSRbaatXYgRPMytXU7DJn+9No4DqnXl2l5EOKvpr1MYRwp2HQhYRmQmymTe
 /g0x9hBLK+qjA==
Message-ID: <sashiko-outbox-287760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:47:38 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] iommu/msm: msm_iommu_domain_free() triggers list corruption in
  __flush_iotlb()
- [High] iommu/msm: multi-device attach double-adds dom_node forming a
  list self-loop
- [High] iommu/msm: direct domain switch leaves context bank 0 on freed
  page tables
- [Medium] iommu/msm: unlocked priv->iop check in msm_iommu_attach_dev()
  races on init
- [Medium] iommu/msm: partial multi-IOMMU attach failure leaves active
  TTBR0 on free
- [Medium] iommu/msm: __flush_iotlb() and __flush_iotlb_range() lack
  msm_iommu_lock
--

commit 8e703b344b37e452a3b0ba86a34a06a949a67d10
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/msm: tie the page table lifetime to the domain

This commit moves page table teardown from msm_iommu_identity_attach() to
msm_iommu_domain_free() and guards msm_iommu_domain_config() in
msm_iommu_attach_dev() so page tables are allocated only on the first
attach.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index ece7b2d4913e5..31eae65abdbf0 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c
> @@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_=
paging(struct device *dev)
> =20
>  static void msm_iommu_domain_free(struct iommu_domain *domain)
>  {
> -	struct msm_priv *priv;
> +	struct msm_priv *priv =3D to_msm_priv(domain);
>  	unsigned long flags;
> =20
> +	free_io_pgtable_ops(priv->iop);
> +
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
> -	priv =3D to_msm_priv(domain);
>  	kfree(priv);
>  	spin_unlock_irqrestore(&msm_iommu_lock, flags);
>  }

[Severity: High]
Can free_io_pgtable_ops() walk a corrupted priv->list_attached here and
crash in __flush_iotlb()?

msm_iommu_identity_attach() never unlinks iommu->dom_node on detach.  Once
a device attaches to another domain on the same IOMMU, list_add() moves
iommu->dom_node onto the new domain while the old domain's list_attached
still points to it.

free_io_pgtable_ops() calls io_pgtable_tlb_flush_all() -> __flush_iotlb(),
which follows iommu->dom_node.next onto the other domain's list head and
passes an out-of-bounds msm_iommu_dev pointer to __enable_clocks().
kfree(priv) also leaves iommu->dom_node pointing at freed memory.

[Severity: High]
Does freeing the page tables here cause a hardware page-table walker
use-after-free after a direct domain switch?

msm_iommu_attach_dev() ignores its old domain parameter and checks
if (master->num) to detect an existing attachment.  Because context bank 0
is falsy, moving a device directly to another paging domain allocates a
new context bank without freeing or resetting context bank 0.

When the old domain is then freed, free_io_pgtable_ops() releases its page
tables while hardware context bank 0 still has translation enabled and
TTBR0 pointing to them, and context bank 0 is leaked.  If master->num is
non-zero, the direct switch fails with -EEXIST instead.

[Severity: Medium]
Can __flush_iotlb() race with concurrent attach or master registration
when called from msm_iommu_domain_free()?

CPU0                              CPU1
msm_iommu_domain_free()
  free_io_pgtable_ops()
    __flush_iotlb()               msm_iommu_attach_dev()
                                    spin_lock_irqsave(&msm_iommu_lock)
      walk priv->list_attached      list_add(&iommu->dom_node, ...)
      walk iommu->ctx_list            <-- data race on lists/master->num

Moving free_io_pgtable_ops() here runs __flush_iotlb() outside both
group->mutex and msm_iommu_lock, while writers to priv->list_attached,
iommu->ctx_list, and master->num hold msm_iommu_lock.  __flush_iotlb_range()
has the same missing lock during map/unmap TLB flushes.

Acquiring msm_iommu_lock inside __flush_iotlb() and __flush_iotlb_range()
would serialize these traversals with attach, detach, and of_xlate.

[ ... ]

> @@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain =
*domain, struct device *dev,
>  	if (!iommu)
>  		return -ENODEV;
> =20
> -	ret =3D msm_iommu_domain_config(priv, iommu);
> -	if (ret)
> -		return ret;
> +	if (!priv->iop) {
> +		ret =3D msm_iommu_domain_config(priv, iommu);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Will attaching a second device on the same IOMMU to this domain corrupt
priv->list_attached into a self-loop?

struct msm_iommu_dev embeds a single dom_node.  Once the first device
attaches, iommu->dom_node is already at priv->list_attached.next, so the
second attach falling through to list_add(&iommu->dom_node,
&priv->list_attached) points iommu->dom_node.next at itself.

Any subsequent walk of priv->list_attached in __flush_iotlb(),
__flush_iotlb_range(), or msm_iommu_identity_attach() then loops forever
with IRQs disabled.

[Severity: Medium]
Is this unlocked priv->iop check safe against concurrent attaches of two
devices in different IOMMU groups to the same domain?

Because generic_device_group puts each device in its own group,
iommu_attach_group() only holds per-group group->mutex.  Two concurrent
attaches can both see !priv->iop and sleep inside alloc_io_pgtable_ops(),
overwriting priv->iop and re-initializing priv->pgtlock while in use.

That leaks the first page table and its l2_tables slab cache and leaves
the first device's TTBR0 on the leaked PGD.  Without barriers, a reader
seeing a non-NULL priv->iop can also observe stale priv->cfg fields on
ARM.

Allocating priv->iop and initializing priv->pgtlock in
msm_iommu_domain_alloc_paging(), or serializing lazy init with a
per-domain mutex, would avoid this race.

> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

[Severity: Medium]
If this loop fails on a second IOMMU for a multi-IOMMU device, does
msm_iommu_domain_free() free page tables still active in hardware?

Devices such as apq8064 mdp4 span multiple msm_iommu_dev instances.  When
the first iteration programs TTBR0 and enables translation and a later
iteration jumps to fail:, the earlier IOMMU's context bank is never reset
or freed and its dom_node stays linked.

Callers such as msm_iommu_new() immediately call iommu_domain_free() on
attach failure, so free_io_pgtable_ops() now releases the page tables while
the first IOMMU's context bank still points to them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D4
