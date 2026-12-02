Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B844A606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=CoSjUVpQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GIPBOhx6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1135510EAD5;
	Wed,  2 Dec 2026 23:19:53 +0000 (UTC)
Received: from fout-a2-smtp.messagingengine.com
 (fout-a2-smtp.messagingengine.com [103.168.172.145])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D84910EAD5
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:19:42 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfout.phl.internal (Postfix) with ESMTP id 9F4CCEC0361
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:19:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 18:19:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796253581;
 x=1796339981; bh=M0kWpO0xmUA/aLLLky+zUz37HyUUdFOEEtJy5seodeo=; b=
 CoSjUVpQCqJNXEN0FwDUaFPiw3B2sefvEo7lVSE8+zbhGGem4KniBdp2N6HUCPuE
 X1THLog85n9bCmckRgROphfJENJphCMMYWZubmN3I7PzGFJGlgv14fShbDxlwJE1
 aes4SePIEkdAfw7QXrxrgwN94dB4R8MVvmGVgEgr+NcJYVU/RWcfYsmtCNya4NSZ
 /Jrn7eZNcHXIdcefBPFmAfssW0/8IgIyspys99QV9gIEyn10SWlU07zvXiFO5h5G
 MW44BjadTmy1x5P7HP94SUOh5IcLrPAhoprpCYb67jdwmTZt7pgaL4IxLha+2cKe
 cKlrImHJIlQ4+CEYYcLGHg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796253581; x=
 1796339981; bh=M0kWpO0xmUA/aLLLky+zUz37HyUUdFOEEtJy5seodeo=; b=G
 IPBOhx6iWF295jgewMpmQJlLrpwXR1VYiunDs8LKibnzggbDOfE+IJsEliz5NdZI
 hPQ8d/2WxDJEdN50KMOyg+xNZbhIbPdOJILIihLlAwg7SOKlxzVXQXW8pQ7jnoWx
 vh9kgYah7psMUQdX4ujRU3lYiUA5OQ74uFwXPJB2AzSDLPdDNq9yFoxiciy8k+os
 BiPOuz7aQFM1ipmHPgxYyrRCb6J+BRHdXDiN2EnjbrabEiTt27lch8f9tXfXMTsh
 2VCvaOBXOOZGSCLcYC2Z6hdnmwyxLf2hUMGiuyafmJU7QsexHU0rBBKvFsZo2c6S
 Jj+sSa5+2/zI5gXUN4HcA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796253581; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:BqsdraElLSiOgCZdLZa1OPw5NhalZH77kBHi/EqAmDK0jDl
 xb9CwZ1W36wEUDt0l2dA3zakEVUAYZextkIywk0xZiX+9Uy3+JCOJilivE9Hh5iM
 7mJ/+/OZS3zw1c8RVQHweYCTLlhjINmH2HFQF5eSqmAFJPMiY1tL0bW19G9b5Zpd
 JyQNHxrJZGD1KZmqLq/JJc7Hyq8gJOC8dES/e8/AvRYTwNibgn9loPTbgpC8A7M5
 QtLaf7n7DxB/pE7xDyyQeeRlsT3YLKeKUTY+m9F2XZu3ar5nQkaa8tTmbpdwXAGr
 wDbRjk/JWnbGiMc63ZIx1yobNMzyHnqnj16tliw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:EtPPNx1EjygbFezPDbQP3Pz38JHidk8WRLLfNCkDfEE=:XUSBbsYugn43EQPUknnDJWwHDsp6ILuJpzA02y+Jgpg=;
X-ME-Sender: <xms:jacQa3WSr_mEahFCoBPSr5SuM8Qzfs8-HptJZW18-0BYKPJo5iMvRQ>
 <xme:jacQa3tLMbKeWaHt3JvSnxyu-gsBDxIQjg2tWJlrKnDnZ9XFdIRls0DgA-FdkPTJF
 adPkFLhaLMixxEUwZ_YUY04dtDa8VVPcwe3Kp2lOZH4B3pePef6Jnk>
X-ME-Received: <xmr:jacQay6zyjE6PWMoeqUrZPPRCeMzD0O2hyHju3_xRmHl2O0bFccpC5sJSAhZ6A>
X-ME-Proxy-Cause: dmFkZTEXyJb/eDIsSuK7ylBpLNPCpyBiPHtP5oCEDymQX6axQbKaf//wvBpF5DodnHZQmQ
 CPcje2n4s4+jBJlsN5S4zJn5/+3MY94vy8XAJ5zfIVL9vALh9DKVxdzS4+p+FXyDMg3Qq5
 gCv7O1RNVQoPOK2cUfwQx8KrqlLE4ZKVuVahi8OTwdk1v0o4xuAJX32kPNM9Xxlm4sugYa
 hQIMy30wwn1jJAIi93mvI3Mj2yo8Ks3GSQbaVyIrn2V/fXGk345CghTD8xQ3I8y68y1+bp
 bwCW9rFjOYYdIvmp2b3gUCcXkFG16jep2G4r/+dNf77mkLDHUv/rGMo3vDMdWkfP5DoAtH
 nWHXVBgkC9jFb0rAsSNtcJzwGNCr7YS6PRY9x3Pd5MY9LofzPqq6cF0Xc5Jz/EpJV3MXvx
 bUo4eb85Ev9HI5sWbmnzEJMoyPygs17tk9rm15PtWWc5RNC4oUfQAOtXYUYQJQtofyUXTG
 2sgxpFCGJmTUfkkOY5Lx8K7ZNoQrQuxDpsBp7V9oF66zlX2f/eHku/oWH618GM7t6EVnL6
 tDborG6To1zvHVIQJdNUdyAG9HBNpwvscZpmPMoSzSgI48Fm9ernkMM/C1oYRY1hB/o+cW
 rjq8UjwDaT8nCmzgyKMZ5NK6f5kXwAKZDgF8aW0E/RYOJwR5ZD6ANX5pdTyA
X-ME-Proxy: <xmx:jacQayQdHLVS2QwH4ETVlfYacZF8FQC2BF8JikdNs8Wm_tEDXr_WJA>
 <xmx:jacQa9vhRvFyS6uKZAT5V7idncuCa8Idzr4qERy_zKtXwysOwjxBKA>
 <xmx:jacQa8-Lau_39RGvPKV9-ulgmx5MG0kKyBrJuTyOI32RELM3rOH0Gg>
 <xmx:jacQa-yLt6cKmVVFDj47ZLs9H8PIHXPZr0weePyJgHHmEuasEkdHjg>
 <xmx:jacQa0gt4GahztrzA0wBwDaASpZwv7pqt8oQvNNVxiBihEJUUUX6CPsX>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:19:40 -0500 (EST)
Date: Wed, 2 Dec 2026 16:19:11 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH 5/5] vfio/pci: Refuse ioeventfds and dma-buf exports
 over excluded ranges
Message-ID: <20261202161911.1fc80ac4@shazbot.org>
In-Reply-To: <20261202093250.1683744-6-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-6-mhonap@nvidia.com>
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

On Wed, 2 Dec 2026 15:02:50 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_pci_bar_rw() keeps the excluded ranges of a BAR off the device, but
> two other paths can reach BAR MMIO without it.
> 
> An ioeventfd writes the BAR directly when it fires, through
> vfio_pci_core_iowriteN(). Refuse an ioeventfd whose range overlaps a
> write-excluded range. This replaces the open-coded MSI-X test: the MSI-X
> table is a write-excluded range, and the BAR length test already refuses
> the part of a table past the BAR.
> 
> A dma-buf export of a BAR range lets an importer map it for DMA, which
> reaches a range that the BAR keeps off mmap. Refuse an export whose
> ranges overlap an mmap-excluded range in validate_dmabuf_input(), so the
> dma-buf follows the same rule as mmap.

These are different things they fall into different categories.  An
ioeventfd is just a write triggered by an eventfd.  The WRITE exclusion
series is incomplete without it.  MSI-X shouldn't be left open coded
relative to ioeventfds.

dma-buf export is a memory access through DMA.  It's more related to
mmap.  It should be implemented along with VFIO_PCI_EXCLUDE_MMAP.
Thanks,

Alex

> 
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c   |  4 ++--
>  drivers/vfio/pci/vfio_pci_dmabuf.c | 10 ++++++++--
>  drivers/vfio/pci/vfio_pci_priv.h   |  3 +++
>  drivers/vfio/pci/vfio_pci_rdwr.c   |  6 ++----
>  4 files changed, 15 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 0b9da823456e..5d54d624982f 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -988,8 +988,8 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
>  	return walk.ret;
>  }
>  
> -static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
> -					int bar, u64 start, u64 len, u32 flags)
> +bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, int bar,
> +				 u64 start, u64 len, u32 flags)
>  {
>  	struct range r = DEFINE_RANGE(start, start + len - 1);
>  	struct vfio_pci_excluded_range *x;
> diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
> index 7d1d34029b95..6f28cc285e78 100644
> --- a/drivers/vfio/pci/vfio_pci_dmabuf.c
> +++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
> @@ -193,7 +193,8 @@ int vfio_pci_core_get_dmabuf_phys(struct vfio_pci_core_device *vdev,
>  }
>  EXPORT_SYMBOL_GPL(vfio_pci_core_get_dmabuf_phys);
>  
> -static int validate_dmabuf_input(struct vfio_device_feature_dma_buf *dma_buf,
> +static int validate_dmabuf_input(struct vfio_pci_core_device *vdev,
> +				 struct vfio_device_feature_dma_buf *dma_buf,
>  				 struct vfio_region_dma_range *dma_ranges,
>  				 size_t *lengthp)
>  {
> @@ -207,6 +208,11 @@ static int validate_dmabuf_input(struct vfio_device_feature_dma_buf *dma_buf,
>  		if (!len || !PAGE_ALIGNED(offset) || !PAGE_ALIGNED(len))
>  			return -EINVAL;
>  
> +		if (vfio_pci_bar_range_excluded(vdev, dma_buf->region_index,
> +						offset, len,
> +						VFIO_PCI_EXCLUDE_MMAP))
> +			return -EINVAL;
> +
>  		if (check_add_overflow(length, len, &length))
>  			return -EINVAL;
>  	}
> @@ -260,7 +266,7 @@ int vfio_pci_core_feature_dma_buf(struct vfio_pci_core_device *vdev, u32 flags,
>  	if (IS_ERR(dma_ranges))
>  		return PTR_ERR(dma_ranges);
>  
> -	ret = validate_dmabuf_input(&get_dma_buf, dma_ranges, &length);
> +	ret = validate_dmabuf_input(vdev, &get_dma_buf, dma_ranges, &length);
>  	if (ret)
>  		goto err_free_ranges;
>  
> diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
> index 6def038cb213..a969ae3025c9 100644
> --- a/drivers/vfio/pci/vfio_pci_priv.h
> +++ b/drivers/vfio/pci/vfio_pci_priv.h
> @@ -55,6 +55,9 @@ struct vfio_pci_excluded_range {
>  	u32			flags;
>  };
>  
> +bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, int bar,
> +				 u64 start, u64 len, u32 flags);
> +
>  #ifdef CONFIG_VFIO_PCI_VGA
>  ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  			size_t count, loff_t *ppos, bool iswrite);
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 04aed725325c..e620798f9007 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -475,10 +475,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
>  	if (pos + count > pci_resource_len(pdev, bar))
>  		return -EINVAL;
>  
> -	/* Disallow ioeventfds working around MSI-X table writes */
> -	if (bar == vdev->msix_bar &&
> -	    !(pos + count <= vdev->msix_offset ||
> -	      pos >= vdev->msix_offset + vdev->msix_size))
> +	if (vfio_pci_bar_range_excluded(vdev, bar, pos, count,
> +					VFIO_PCI_EXCLUDE_WRITE))
>  		return -EINVAL;
>  
>  	io = vfio_pci_core_get_iomap(vdev, bar);

