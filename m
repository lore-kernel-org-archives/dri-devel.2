Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C903D606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=OTywNUrw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cgoXGOBB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2757E10EA9E;
	Wed,  2 Dec 2026 23:19:58 +0000 (UTC)
Received: from fhigh-a8-smtp.messagingengine.com
 (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6434A10EA9E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:19:45 +0000 (UTC)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id AA39B140013E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:19:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 18:19:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796253584;
 x=1796339984; bh=gMB/eur3H0zWEb0gFX1y/nLAshvnzLpKISsE7j+byQ8=; b=
 OTywNUrw/Hg71ztJQL4gjzE6W9OIm5SrfxbA+dQy3XBFfmV9SLoX4HiC5irKUn3W
 o7MArV1muUOZmrGWAti29zXv3CX6QctG51Yv2BFvNXutCZQ0bNt6fLvBn22AL6PS
 vFmRpehVfgNNpxpLJoZ6A2RpjmJdeaEQ8qIN+/ojs/dOEL/9ZGdrlcSlpmpUy9bg
 9NV9MqMq2pAScTrRRbLMQwCxMtKANZHe9dC534bnNeLbHr8zTGPuRJJGmDSJsG29
 eV4dIDyHEZaZhDOVQdjzOgswmQNS15Z/piy7b0nnuZEr7GKjwjT3YqY2TK3gD1TW
 bwAciZg6+uX/zs7FH/9IkQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796253584; x=
 1796339984; bh=gMB/eur3H0zWEb0gFX1y/nLAshvnzLpKISsE7j+byQ8=; b=c
 goXGOBB5JlXHxHrjY9r6EbR0w6zdDuXf18fC8S+/LDNlMGLIXjA9T8rDpI9NUgqH
 Tc+Tz+/qvvUe04R1a4UqWwzrJmBUiliN/uInrWqyihY9ZKUBGS1h0yQlC+OHgxfT
 rhYTVdqsi6v0jWg1/6eLFPA+36xfLN2eGQSUXgSHiyFIGDvLI2HZRl0x3h03XtjP
 BU1UypaKyXVaRUiB2nl/cVomZPJ/xat4fR6vM3WzK3q0xRI3oEgfbwQmXdXdGLPU
 i94ODnmZziP1c2FYeUJ4vCeSVXK6FXxR8DqW/cwZnSeVHkV2HW28SBKm7ogX43Ut
 KiZnfazLdalabrXfV0hKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796253584; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:a6+G1C2cu2/cM6lc9cfpdbFF+dPJ9axGh9YryzjU4xSjBeO
 eAEyc76hcNFuDZmtMhlJcX+FhdRed1itjiYKoNB8tm6HEEVKHwkaK2YWAbCKcQUU
 PuAHOSIOX0VEkQzyK1eFdiPa+iA7W0WpVGVQoma/dlTEFPZGVkJCU1/ON/1rCfAq
 dXvd29tYCMLeTvLFcLJMekP9xojk5/2+Y1ni048DzEY4FcnTicAy8Z3XScBuy+0V
 cVQxIc2THHgnNa6cadgE5+i/juNL9g/DbBOSMqD1OKvQnmsB7Q6Juic5grr8RG/f
 S6mriLDCblUangA7bEa5VJh7b2WDPSk91qjVhrg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:9q45v4GcBhJaXWAyziq9kJDgJ5zrNsB+T+tt4cRua+k=:bUczQmUQfPKx3SyJaVwdwefIoKUbIlV6pAFpBY1foMg=;
X-ME-Sender: <xms:kKcQa_48IgmbBc2VL4pIFI3zfR4L5ibEPzfS_PM9uuYxjuxF5F9ZPw>
 <xme:kKcQa9D9hk9qhcSwVXh8HEicj-5kIScp7U0-XiXqZeSFTleueNyXMN-K3IQM9xVQG
 2x27Z4L1pXy9he82FoDhOuq07KnB5Ahao5f9d6CAP4VtJaLKiK8kZt8>
X-ME-Received: <xmr:kKcQa1__20lM0FwyLq4eJ1sLDZrtqtnh0-MO_1_saY7UsY9iThz0oAGn-l27Jw>
X-ME-Proxy-Cause: dmFkZTEXyJb/eDIsSuK7ylBpLNPCpyBiPHtP5oCEDymQX6axQbKaf//wvBpF5DodnHZQmQ
 CPcje2n4s4+jBJlsN5S4zJn5/+3MY94vy8XAJ5zfIVL9vALh9DKVxdzS4+p+FXyDMg3Qq5
 gCv7O1RNVQoPOK2cUfwQx8KrqlLE4ZKVuVahi8OTwdk1v0o4xuAJX32kPNM9Xxlm4sugYa
 hQIMy30wwn1jJAIi93mvI3Mj2yo8Ks3GSQbaVyIrn2V/fXGk345CghTD8xQ3I8y68y1+bp
 bwCW9rFjOYYdIvmp2b3gUCcXkFG16jep2G4r/+dNf77mkLDHUv/rGMo3vDMdWkfP5DoAkb
 0sa9Mpv8RIXsGVuJ07q5x067h4F50NUEIq8ElK0I98rbBUY7QnOero3R/tETQeORzuLZfL
 PHEW3ypU9PhCdaVp2qQao9iSsLSFz1iCjg/4obkSHJuq8YwEgo8i8yNOyWYM8flF/wW7Pi
 eG4QrG5NqwgYQ06T+OpjwuwSE7cJTQB9idDD9FrnE0doOMSjWx2IYIAytGTQu1UTl3MlFg
 qbectdbl7dzGdI71I72mAEfypMf2C+l+0NuR3w0+QrN+qkfWT1ZKAsIg/m/x04n6ADPe7a
 N7UPn0NJl6PbTfLU4xUL9Stc72uRJ0CdEI5OkV6lmVX4Lohsr3Bwkeu/mWVA
X-ME-Proxy: <xmx:kKcQawGUGTp-6oPDkLAWcb-Or6bBaCyRRsP7W6INpKFcj4h9YR8VFQ>
 <xmx:kKcQa_QLuYMR2Ar2VEOseI1zZvY_Y_VNhhJaQoKWGxNlETHFJ6rhuw>
 <xmx:kKcQa3Tu5FithRlA-H8xz1YUGNqSgCfHXAH5hxQZqqyLKHbw2q05DA>
 <xmx:kKcQay3Kj4vzMWJnjOT8wWE3gRokTF9Z8grrHLkUKxaWfJnec4UDzQ>
 <xmx:kKcQa_X-oa3OvHhVouF46hCM_a6Mb97EkZsLXaNya3RWANQT3AFSKm3g>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:19:43 -0500 (EST)
Date: Wed, 2 Dec 2026 16:19:17 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH 4/5] vfio/pci: Advertise the mmap areas around excluded
 ranges
Message-ID: <20261202161917.49291c15@shazbot.org>
In-Reply-To: <20261202093250.1683744-5-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-5-mhonap@nvidia.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 15:02:49 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> A range excluded from mmap must not be reachable through an mmap of its
> BAR. Refuse an mmap that overlaps such a range, and advertise the BAR
> with a sparse mmap capability that lists the areas between the excluded
> ranges, so a VMM maps those and traps the rest.
> 
> Commit a32295c612c5 ("vfio-pci: Allow mapping MSIX BAR") removed such a
> hole around the MSI-X table, because with pages larger than 4KB it also
> hid the registers next to the table. The hole comes back only for ranges
> excluded from mmap. VFIO_REGION_INFO_CAP_MSIX_MAPPABLE is not reported
> when such a range covers the pages of the MSI-X table.
> 
> A BAR without mmap-excluded range does not get new capability. The MSI-X
> table is excluded from read and write only, so the MSI-X BAR is
> unchanged.

Why are we rehashing MSI-X here?

This should really go in with a series that actually defines an mmap
exclusion, otherwise it's dead code.  We also shouldn't preemptive
define VFIO_PCI_EXCLUDE_MMAP in the previous patch without the support
here.  Thanks,

Alex

> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 72 ++++++++++++++++++++++++++++++++
>  1 file changed, 72 insertions(+)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index ec09d58405fd..0b9da823456e 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -988,17 +988,81 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
>  	return walk.ret;
>  }
>  
> +static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
> +					int bar, u64 start, u64 len, u32 flags)
> +{
> +	struct range r = DEFINE_RANGE(start, start + len - 1);
> +	struct vfio_pci_excluded_range *x;
> +
> +	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> +		if ((x->flags & flags) && range_overlaps(&x->range, &r))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static int msix_mmappable_cap(struct vfio_pci_core_device *vdev,
>  			      struct vfio_info_cap *caps)
>  {
> +	u64 start = ALIGN_DOWN(vdev->msix_offset, PAGE_SIZE);
> +	u64 end = ALIGN((u64)vdev->msix_offset + vdev->msix_size, PAGE_SIZE);
>  	struct vfio_info_cap_header header = {
>  		.id = VFIO_REGION_INFO_CAP_MSIX_MAPPABLE,
>  		.version = 1
>  	};
>  
> +	if (vfio_pci_bar_range_excluded(vdev, vdev->msix_bar, start,
> +					end - start, VFIO_PCI_EXCLUDE_MMAP))
> +		return 0;
> +
>  	return vfio_info_add_capability(caps, &header, sizeof(header));
>  }
>  
> +static int vfio_pci_excluded_sparse_cap(struct vfio_pci_core_device *vdev,
> +					int bar, struct vfio_info_cap *caps)
> +{
> +	u64 bar_len = pci_resource_len(vdev->pdev, bar);
> +	struct vfio_pci_excluded_range *x;
> +	u32 count = 0, i = 0;
> +	u64 pos = 0;
> +
> +	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> +		if (x->flags & VFIO_PCI_EXCLUDE_MMAP)
> +			count++;
> +	}
> +	if (!count)
> +		return 0;
> +
> +	struct vfio_region_info_cap_sparse_mmap *sparse __free(kfree) =
> +		kzalloc_flex(*sparse, areas, count + 1);
> +	if (!sparse)
> +		return -ENOMEM;
> +
> +	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> +		u64 hole = ALIGN_DOWN(x->range.start, PAGE_SIZE);
> +
> +		if (!(x->flags & VFIO_PCI_EXCLUDE_MMAP))
> +			continue;
> +		if (hole > pos) {
> +			sparse->areas[i].offset = pos;
> +			sparse->areas[i++].size = hole - pos;
> +		}
> +		pos = max(pos, ALIGN(x->range.end + 1, PAGE_SIZE));
> +	}
> +	if (pos < bar_len) {
> +		sparse->areas[i].offset = pos;
> +		sparse->areas[i++].size = bar_len - pos;
> +	}
> +
> +	sparse->header.id = VFIO_REGION_INFO_CAP_SPARSE_MMAP;
> +	sparse->header.version = 1;
> +	sparse->nr_areas = i;
> +
> +	return vfio_info_add_capability(caps, &sparse->header,
> +					struct_size(sparse, areas, i));
> +}
> +
>  int vfio_pci_core_register_dev_region(struct vfio_pci_core_device *vdev,
>  				      unsigned int type, unsigned int subtype,
>  				      const struct vfio_pci_regops *ops,
> @@ -1147,6 +1211,10 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
>  				if (ret)
>  					return ret;
>  			}
> +			ret = vfio_pci_excluded_sparse_cap(vdev, info->index,
> +							   caps);
> +			if (ret)
> +				return ret;
>  		}
>  
>  		break;
> @@ -1840,6 +1908,10 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
>  	if (req_start + req_len > phys_len)
>  		return -EINVAL;
>  
> +	if (vfio_pci_bar_range_excluded(vdev, index, req_start, req_len,
> +					VFIO_PCI_EXCLUDE_MMAP))
> +		return -EINVAL;
> +
>  	/*
>  	 * Ensure the BAR resource region is reserved for use.
>  	 */

