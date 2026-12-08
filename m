Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A8E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JohgtprA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81C1A10EA73;
	Tue,  8 Dec 2026 19:28:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF34710E802
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:28:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF5D7611F3;
 Tue,  8 Dec 2026 19:28:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCEE1F0092B;
 Tue,  8 Dec 2026 19:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796758109;
 bh=X8BwFJk27hXy0sAAIH0G8vbK6vTw84XC1JAV8+zgKqM=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=JohgtprAst0u8Zv4niN2QA5hHcmlc24cT6tHEUXzj0XS94gK3K9LJ1yLTh6MN/GoQ
 2U7+eo9sHxmRjToCGCNmAtwrl/9WunYqCHKw3DcE7VoqAwqevx3CuSu9pNpZQAwHs2
 WGcrZ0tRcvOK26AeMB1gsZcObz4tLRhkN0zRjXGDVJX261U1pSa/Xsl4uA13bsUGPn
 RrSgcFmzV2pJIzUapjOpCi8GU81wcsX1BiOh3tA3BcuwQBJWX2wAgssE5xUh0y+AL+
 nR0sl7SM0yElu7ORH/lPGwfMhMOY6Cpk2u15w3k1ycRO0qwckBvm45lwSwMa9TwkQw
 ksidBW9XoK++A==
Date: Tue, 8 Dec 2026 19:28:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Message-ID: <20261208192825.443ecdb4@jic23-hlaptop>
In-Reply-To: <20261206123843.1727988-3-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-3-mhonap@nvidia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 18:08:36 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> it has initialized igate and ioeventfds_lock. vfio_init_device() does
> not call .release when .init fails, so the two mutexes are never
> destroyed.
> 
> Destroy them before returning the error.
> 
> Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions by default")

As with previous, to me not a fix given only helps with very
specific type of debugging.

With the tag dropped,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index fcbb2da860e2..92887de0c83c 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -2181,12 +2181,17 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  	INIT_LIST_HEAD(&vdev->sriov_pfs_item);
>  	ret = pcim_p2pdma_init(vdev->pdev);
>  	if (ret && ret != -EOPNOTSUPP)
> -		return ret;
> +		goto err_destroy;
>  	INIT_LIST_HEAD(&vdev->dmabufs);
>  	init_rwsem(&vdev->memory_lock);
>  	xa_init(&vdev->ctx);
>  
>  	return 0;
> +
> +err_destroy:
> +	mutex_destroy(&vdev->ioeventfds_lock);
> +	mutex_destroy(&vdev->igate);
> +	return ret;
>  }
>  EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
>  

