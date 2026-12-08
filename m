Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383CA606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=b+ehIjzJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nPmYOFAp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C35B10E396;
	Tue,  8 Dec 2026 05:03:18 +0000 (UTC)
Received: from fhigh-b8-smtp.messagingengine.com
 (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5B1110E396
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:03:06 +0000 (UTC)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 3A41F7A01C5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 00:03:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 00:03:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796706185;
 x=1796792585; bh=g5YKqhceJACjqIV8Pc9VVaI3I+X9tIYJV9I3ElkHGPE=; b=
 b+ehIjzJfEx2hpdIoayfZpSsnkSdkRhvrqnUI+g5GYwGpCx2WE+6kPZiLOQYHm51
 DFAS/hANEscfXVFqoEIDj+5pBRXCnXRvXtFRRh1Mrc78zymy9zziiCnBfIVxpvjw
 WuSuRO2wVVXOLmqaLPse+PDgT3kNxAbu9GbqlOT97imYJoRMpr7jlS9359hgWPMe
 NFdLkzlsZSi1VFBkLzuGTkaC82NZt7QNR5+DuWNm5pnpotQdvnf7wNi9wMiAqMSh
 gU7TWQMB++ApLMxysOAKN3lm6hUD/Br2yVr+Jy4Bt4ShtgkTfeq2U4pLXi/JOBMI
 YVRxrUYpOjHFKPOqWs7UOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796706185; x=
 1796792585; bh=g5YKqhceJACjqIV8Pc9VVaI3I+X9tIYJV9I3ElkHGPE=; b=n
 PmYOFAp56qPWWWRFHvFe98IX6AjAiyT4r+YO4U836a0/+BNauuFuIeRJdDzibaim
 CGYY4kRI7JEec+XcTX/yhphve+Ook0PFQ3HZrzLIQm/HPaA3F0/0kWFnbXHqPVxY
 KqIJkEqhTLT4p/GEgmkfKJCj9ORU7KMDNhLVda4Cx/KTDksuoP4vKUlNPfh+z7Dn
 syHKFzvfemNelgLTGZ3zw7dUv2iGt2MLy65etK8q6sVZEErx93JxCxZE0zeOBAnh
 EoIE2O2cZmSU0KXq0DlFHK2N8MAU80lUADr5kgmXRmTEoo1LTuINyKdGUjJ5pS+8
 AE8xkQfLF6Jxo+0HuBNMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796706185; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:d0MmJv1prGBXxGckaoMfbn6swOWTYmt3cMhJ0/+ZBIyn1za
 rBgUg8PHN1Rou56g0TqeSbT2/xMnKx7EOxmOlq/PuGn5uunbn9QogG78B+k2YVeg
 CtRtiuvoJRPotlOtQZiRZGp+R72pXVaBo2J8KFSa6COWef0NRzgHeWtI1anVDHQA
 fuZAj1M0jlegifO7hORqHslJrNMc65ML2UfJodb4QFg0vsX31YB0KceSVV7Wi5dJ
 cwjTtAhg4MrJ9tkuGBs1SdSg3ZvBORIdhQ/PK2WiQJkyzpUGVwU/hlTLpVxaPmzH
 LpGW1XgeP3RV3Vx3oumv8Drs8nPN0/rHIjd6t9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:bIciKpCNYlxhxtT07F/zecRmc7akFcwBLcJ2pX5s2NY=:87oyhl3AyCWutqd3E0wDdL00zGWrnktWgBDMoE+jr0c=;
X-ME-Sender: <xms:iI8Xa74dl87RgZaEnBZ73VsWOdKQKu9yoMLXtgJr7qtFtzDzBJJ6AQ>
 <xme:iI8Xa5AvNxWk7MKgnSfPBpWk8VDvQyLd_k2kCXt48yHgqj-NHpOepU7iccqi_o3ck
 yzNlg251RKHGVxN7bwJz59Rt0ZL60hN9Q3oi4D7wPhtXYsdsxzsew>
X-ME-Received: <xmr:iI8Xax-ukx-uIkUX23TB8fX-2F4yKs6c_5n9JsijBt7YDAKgY8o0VBo3cVE8FQ>
X-ME-Proxy-Cause: dmFkZTFpzifrnlzH7JEeBrL2SbQ9ZsFZw9DWEnKTRsZ92dbqZ9RvkYknSHtlncoXgA93R+
 lLlaJZgftjgtgl8FzkUclZc7adtR2+DQAMEicRZUJ/7Fm4y3SL/6rztLZgkGnqi7uzzKd7
 jZSX4Gy7NgAcNYWJKOi3PfIi12GllC9xY2P6//hT0tfEekKZJM7poDsA+kmZoSG0oB9tLT
 tF/OSklk/DjX/KL1QpzgqmEiH2DrSX1rpj/6YSWBpUOIqq2EzLgFj/jQhTPSRBPiAaVSvy
 RzR1T7hNutW+RAVyRd2GXv3CYjYwoi1pw/Y+2WdmtH0Q42bpLM+4DUCJZLb4acGXVn0UOC
 PnM3rH1gEH9W+R9l25ildUNQTqtUCKjLPfXJBbKfGt4jESftHbk8TIam4pSc8NQISrITid
 7n5Em7QcSee41+s3/p7naWqJJ8pvMRRunuhYejbMki2Xfpszuypq57V74485Z/8or9eygJ
 honxNtYOeYAvjHU9FrGwk3NHfuYSfmneRakMR9YVZJE0o+rTCwH5btaPzPC1GPrRbGekTM
 RTHPm95Id+0zGKZ8oaweyWuDlg0/nG9acjOZEOEbFNIpqRxShlimS8CBo7eSA7LoIG8+Be
 h/n/4TC6mUeDzsHEeDTEBb+rtE3WNfJ0xlsegDcHQnwnMk3rGnVqNNhypTDQ
X-ME-Proxy: <xmx:iI8Xa8F7T9nebVT6MleFuZSouPzEa0bsOHRAhLesXTRccxP1XoF0hg>
 <xmx:iI8Xa7Q44-Db0Dhf4Ps-oeS7Cb_Ci4eejBUSSZmfsIXifpkr2rURnw>
 <xmx:iI8XazR8DqlSVTNpzvRXGXXcw_jF6azq8BdAknpwO7XjOVOsKkwp6g>
 <xmx:iI8Xa-2kmy_IjXqtPRkEtBF1C7Ff5scxSiNXxC4JUi1SCowOcAy5TQ>
 <xmx:iY8Xa7UiSpWFvBgkGIrtK8oAfkukDVyp-NwRd8RVCsIMeM6e1-r-kyBA>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 00:03:04 -0500 (EST)
Date: Mon, 7 Dec 2026 22:03:03 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put
 the MSI-X table on them
Message-ID: <20261207220303.1bb8b5b6@shazbot.org>
In-Reply-To: <20261206123843.1727988-9-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 18:08:42 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-cxl will add the HDM decoder registers of a CXL device as a
> second excluded range of a BAR.
> 
> Keep a sorted list of excluded ranges for each standard BAR, built in
> vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
> lists do not change while the device is registered, so readers take no
> lock; a range added after registration gets -EBUSY and a warning. An
> empty or overlapping range, or one past the end of the BAR, gets
> -EINVAL.
> 
> Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
> instead of at each open, and put the table on the list of its BAR,
> clipped to the BAR. A config read error fails the init with -EIO. A
> table whose BIR or offset is outside the standard BARs gets a warning
> and no range. The ROM BAR keeps its list on the stack.

Say why the ROM BAR keeps its list on the stack.

> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 136 +++++++++++++++++++++++++++----
>  drivers/vfio/pci/vfio_pci_rdwr.c |  16 ++--
>  include/linux/vfio_pci_core.h    |   2 +
>  3 files changed, 127 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 92887de0c83c..84d178d72bcf 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -580,7 +580,6 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	struct pci_dev *pdev = vdev->pdev;
>  	int ret;
>  	u16 cmd;
> -	u8 msix_pos;
>  
>  	if (!vdev->disable_idle_d3) {
>  		ret = pm_runtime_resume_and_get(&pdev->dev);
> @@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	if (ret)
>  		goto out_free_zdev;
>  
> -	msix_pos = pdev->msix_cap;
> -	if (msix_pos) {
> -		u16 flags;
> -		u32 table;
> -
> -		pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS, &flags);
> -		pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE, &table);
> -
> -		vdev->msix_bar = table & PCI_MSIX_TABLE_BIR;
> -		vdev->msix_offset = table & PCI_MSIX_TABLE_OFFSET;
> -		vdev->msix_size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> -		vdev->has_dyn_msix = pci_msix_can_alloc_dyn(pdev);
> -	} else {
> -		vdev->msix_bar = 0xFF;
> -		vdev->has_dyn_msix = false;
> -	}
> +	vdev->has_dyn_msix = pdev->msix_cap && pci_msix_can_alloc_dyn(pdev);
>  
>  	if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
>  		vdev->has_vga = true;
> @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
>  					      VGA_RSRC_LEGACY_MEM);
>  }
>  
> +/**
> + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from read and write
> + * @vdev: vfio PCI device
> + * @bar: BAR index, below PCI_STD_NUM_BARS
> + * @start: offset of the range in @bar
> + * @size: length of the range in bytes
> + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> + *
> + * Ranges on one BAR do not overlap and lie inside the BAR.

"Ranges on the BAR do not overlap and are contained within the BAR."?

> + *
> + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once the
> + * device is registered with vfio, or -ENOMEM.
> + */
> +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
> +					    int bar, u64 start, u64 size,
> +					    u32 flags)
> +{
> +	const u32 valid = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
> +	struct vfio_pci_excluded_range *x, *pos;
> +	struct range r, bar_range;
> +	u64 bar_len, end;
> +
> +	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> +		return -EBUSY;

Sashiko notes this is reaching into the vfio core device private data.
It's a bit unusual to guard static functions from this degree of
misuse, but there are already the try_get and put registration helpers
that act on this exact field.  If a try_get succeeds here, we could put
and return error.

> +
> +	if (bar < 0 || bar >= PCI_STD_NUM_BARS || !flags || (flags & ~valid))

int bar is passed from a u8.  If it stayed a u8 we wouldn't need the <0
test.

> +		return -EINVAL;
> +
> +	bar_len = pci_resource_len(vdev->pdev, bar);
> +	if (!bar_len)
> +		return -EINVAL;
> +
> +	bar_range = DEFINE_RANGE(0, bar_len - 1);
> +
> +	if (!size || check_add_overflow(start, size - 1, &end))
> +		return -EINVAL;
> +	r = DEFINE_RANGE(start, end);
> +
> +	if (!range_contains(&bar_range, &r))
> +		return -EINVAL;
> +
> +	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
> +		if (range_overlaps(&pos->range, &r))
> +			return -EINVAL;
> +		if (pos->range.start > start)
> +			break;
> +	}
> +
> +	x = kmalloc_obj(*x);
> +	if (!x)
> +		return -ENOMEM;
> +
> +	x->range = r;
> +	x->flags = flags;
> +	list_add_tail(&x->entry, &pos->entry);
> +
> +	return 0;
> +}
> +
> +static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device *vdev)
> +{
> +	struct vfio_pci_excluded_range *x, *tmp;
> +
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
> +		list_for_each_entry_safe(x, tmp, &vdev->excluded_ranges[bar],
> +					 entry) {
> +			list_del(&x->entry);
> +			kfree(x);
> +		}
> +	}
> +}
> +
> +static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
> +{
> +	struct pci_dev *pdev = vdev->pdev;
> +	u64 offset, size, bar_len;
> +	u32 table;
> +	u16 flags;
> +	u8 bir;
> +
> +	vdev->msix_bar = 0xFF;
> +	if (!pdev->msix_cap)
> +		return 0;
> +
> +	if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS, &flags) ||
> +	    pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE, &table) ||
> +	    PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
> +		return -EIO;
> +
> +	bir = table & PCI_MSIX_TABLE_BIR;
> +	offset = table & PCI_MSIX_TABLE_OFFSET;
> +	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> +	vdev->msix_bar = bir;
> +	vdev->msix_offset = offset;
> +	vdev->msix_size = size;
> +
> +	if (bir >= PCI_STD_NUM_BARS ||
> +	    offset >= pci_resource_len(pdev, bir)) {
> +		pci_warn(pdev, "Invalid MSI-X table location (BIR %u, offset %#llx)\n",
> +			 bir, offset);
> +		return 0;
> +	}
> +
> +	bar_len = pci_resource_len(pdev, bir);
> +	size = min(size, bar_len - offset);

I think this is here to keep the MSI-X excluded range within the BAR
since the old solution would not have caused a device init failure if
the MSI-X table overhangs the BAR.  It deserves a comment.  Thanks,

Alex

> +
> +	return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
> +						VFIO_PCI_EXCLUDE_READ |
> +						VFIO_PCI_EXCLUDE_WRITE);
> +}
> +
>  int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  {
>  	struct vfio_pci_core_device *vdev =
> @@ -2185,6 +2280,12 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  	INIT_LIST_HEAD(&vdev->dmabufs);
>  	init_rwsem(&vdev->memory_lock);
>  	xa_init(&vdev->ctx);
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++)
> +		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
> +
> +	ret = vfio_pci_exclude_msix_table(vdev);
> +	if (ret)
> +		goto err_destroy;
>  
>  	return 0;
>  
> @@ -2200,6 +2301,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
>  	struct vfio_pci_core_device *vdev =
>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>  
> +	vfio_pci_free_excluded_ranges(vdev);
>  	mutex_destroy(&vdev->igate);
>  	mutex_destroy(&vdev->ioeventfds_lock);
>  	kfree(vdev->region);
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 66616dfbe63e..f4654b565da8 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -251,7 +251,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	struct vfio_pci_excluded_range x = {
>  		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
>  	};
> -	LIST_HEAD(excluded);
> +	LIST_HEAD(rom_excluded);
> +	struct list_head *excluded;
>  	resource_size_t end;
>  	void __iomem *io;
>  	struct resource *res = &vdev->pdev->resource[bar];
> @@ -288,7 +289,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  			return -ENOMEM;
>  		if (rom_start < end) {
>  			x.range = DEFINE_RANGE(rom_start, end - 1);
> -			list_add(&x.entry, &excluded);
> +			list_add(&x.entry, &rom_excluded);
>  		}
>  
>  		/*
> @@ -300,23 +301,18 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  		 * worked reliably for years before qword access is enabled.
>  		 */
>  		max_width = VFIO_PCI_IO_WIDTH_4;
> +		excluded = &rom_excluded;
>  	} else {
>  		io = vfio_pci_core_get_iomap(vdev, bar);
>  		if (IS_ERR(io)) {
>  			done = PTR_ERR(io);
>  			goto out;
>  		}
> -	}
> -
> -	if (bar == vdev->msix_bar) {
> -		x.range = DEFINE_RANGE(vdev->msix_offset,
> -				       vdev->msix_offset + vdev->msix_size - 1);
> -		if (list_empty(&excluded))
> -			list_add(&x.entry, &excluded);
> +		excluded = &vdev->excluded_ranges[bar];
>  	}
>  
>  	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
> -				      count, &excluded, iswrite, max_width);
> +				      count, excluded, iswrite, max_width);
>  
>  	if (done >= 0)
>  		*ppos += done;
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index c13d3e5ef6b1..d8e6dd6c6a2c 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -152,6 +152,8 @@ struct vfio_pci_core_device {
>  	struct notifier_block	nb;
>  	struct rw_semaphore	memory_lock;
>  	struct list_head	dmabufs;
> +	/* Set before registration and freed at release: readers take no lock */
> +	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
>  };
>  
>  #define VFIO_PCI_EXCLUDE_READ	BIT(0)

