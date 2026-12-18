Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28BC606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E6/Nwrdt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0225710E3F1;
	Fri, 18 Dec 2026 07:52:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAE8A10E3F1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:52:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A4A22458D1;
 Fri, 18 Dec 2026 07:52:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E7D1F000DE;
 Fri, 18 Dec 2026 07:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797580338;
 bh=GuRPwza+T8/LhHwSQ3QuZmlAHq39EJzpapqBqZXdag0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=E6/NwrdtWieAY5fWByDAgWGPfnB//G3mJfwqnfvz47w/JJhz+2+KOSqa7JdXz3LC5
 r4KAXQaRhdQu7adfhWkvqXUTpoDhIH7Ml72QUsa9tgESWassGtGka82SsNTcgLsgRH
 WXLrW3fGEvmFgLd+NgGQcvwQUmYeivwJmcjLwtb8=
Date: Fri, 18 Dec 2026 08:49:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jialin Yang <zeshimengxin71453@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM
 assign
Message-ID: <2026121806-blinked-roamer-eaa0@gregkh>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
 <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:15:34PM -0800, Jialin Yang wrote:
> Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
> memory for Audio PD in probe"), fastrpc assigns the reserved-memory
> region to the DSP at probe time without allocating it from the device's
> DMA pool.  For a reusable shared-dma-pool region, the pages remain free
> in the buddy allocator as MIGRATE_CMA while ownership has already been
> transferred to the DSP.  The HLOS can then allocate, migrate or map
> those pages through CMA, dma-heap or page migration and touch
> XPU-protected memory, which hangs the CPU.
> 
> If the device has a CMA or coherent DMA pool, allocate the entire
> region with dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
> calling qcom_scm_assign_mem(), and verify that the returned DMA address
> matches the reserved-memory range.  Release the region back to the
> HLOS and then free it to the DMA pool on remove and on probe error.
> Regions not backed by a DMA pool (no-map reserved memory) are never in
> the buddy allocator, so keep their previous handling.
> 
> The DMA pool fields in struct device depend on CONFIG_DMA_CMA and
> CONFIG_DMA_DECLARE_COHERENT, so guard their accesses with the matching
> ifdefs to keep randconfig builds working.
> 
> Also set the DMA mask before devm_of_reserved_mem_device_init() so a
> coherent pool is validated against the real mask, and initialize the
> channel lock before the reserved memory is set up so the release path
> can use it.  Keep the devres-managed reserved-memory lifetime instead
> of calling of_reserved_mem_device_release() manually.
> 
> Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
> for Audio PD in probe")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
> ---
>  drivers/misc/fastrpc.c | 156 ++++++++++++++++++++++++++++++++---------
>  1 file changed, 124 insertions(+), 32 deletions(-)
> 
> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ca5af64f3..a0249f101 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -324,6 +324,8 @@ struct fastrpc_channel_ctx {
>  	/* Audio PD reserved remote heap region */
>  	phys_addr_t remote_heap_addr;
>  	u64 remote_heap_size;
> +	void *remote_heap_cookie;
> +	bool remote_heap_assigned;

Why do you need a bool if the pointer can be checked instead?  LLMs love
to use booleans, don't use them when you can obviously determine the
state without them.

Also, this messes up the structure layout a lot, was that intentional?

>  	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
>  	struct fastrpc_device *secure_fdevice;
>  	struct fastrpc_device *fdevice;
> @@ -2625,6 +2627,72 @@ static const struct of_device_id
> fastrpc_poll_supported_machines[] __maybe_unuse
>  	{},
>  };
> 
> +static bool fastrpc_has_dma_pool(struct device *dev)
> +{
> +#ifdef CONFIG_DMA_CMA

No #ifdef in .c files please.

thanks,

greg k-h
