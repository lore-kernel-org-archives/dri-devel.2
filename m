Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95289606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VPXSJ7IE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C3F410E2E9;
	Fri, 18 Dec 2026 07:52:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56DF810E2E9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:52:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB9E343FE0;
 Fri, 18 Dec 2026 07:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2301F000D9;
 Fri, 18 Dec 2026 07:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797580335;
 bh=/BgwmnFUCgoQGMrZq0kBOT0lsxbFH5EHvj6f04l8xvg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VPXSJ7IEfgZxc4nZhj9zQdkqhWe7V62MXT05WAtLaQedS7A21ZyMCLceG1CQvcP43
 EeENDj8MBGLfVHzZWG+Eohgm15cCPb7qctL2/uDGG5xOhozVXGVdsiEdAIdcKcigBa
 A3kCiFP8NGv03jgBAB5iOljAVXwWaMWIPDRTYEd8=
Date: Fri, 18 Dec 2026 08:47:40 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jialin Yang <zeshimengxin71453@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM
 assign
Message-ID: <2026121831-upriver-drizzle-1802@gregkh>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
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

Do not line-wrap this.

