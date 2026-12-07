Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93455606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jsagmkAR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6BAC10E3C0;
	Mon,  7 Dec 2026 13:27:45 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E44210E3C0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796650057;
 bh=BPnXQX3q4tz9ioodbidJDHU17ibfD+AZCmD0HL3qqJY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=jsagmkAR9k2Qf1igbZaYrvGZKfE30Pfn6k2bO97jWANv8ifsmDsMADxCj9LwgltW2
 N4maWQOQOYagiejpcW335GcOVPrurxoAvurU+upkhpA2e8APd69YI4xaD7VAOye0HA
 Eq3D8MjyZex/1NSsczLznlfJRCAJOsN8XK0QZdNdlKyNoGpIE/aU0QCuUjAF95+dhC
 AFOWEvdKRdKDmtAKFqwF6K3KX5Vsw7YvjkjldnPyvQ6Lxbb1M5un2pJJL8JcfRgrZ7
 IxAQiZX51hBMy0bL4k8eYPMsHKQaGXQcypABhuMkgDAskXTaaFiEyljKmr9Dlntilx
 ylo1udzyTzbsw==
Received: from fedora-25.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 98F2E17E0048;
 Mon, 07 Dec 2026 14:27:36 +0100 (CET)
Date: Mon, 7 Dec 2026 14:27:29 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 dri-devel@lists.freedesktop.org, dwmw2@infradead.org,
 iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org, kevin.tian@intel.com,
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, liviu.dudau@arm.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 28/33] drm/panthor: switch to iova_to_phys_length
Message-ID: <20261207142729.510d95f3@fedora-25.home>
In-Reply-To: <20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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

On Mon,  7 Dec 2026 19:56:46 +0800
Guanghui Feng <guanghuifeng@linux.alibaba.com> wrote:

> Migrate panthor_mmu to use ops->iova_to_phys_length(ops, iova, iova,
> NULL) instead of the deprecated ops->iova_to_phys. Only the translation
> is needed to probe whether a page is still mapped while walking a
> sparsely unmapped region, so pass NULL as mapped_length to skip the
> length accumulation.
> 
> The failure indication changed from a zero return to PHYS_ADDR_MAX, the
> loop condition is updated accordingly. The two loop predicates are pure
> and side effect free, so they are reordered to keep the multi line
> condition within the 80 column limit.
> 
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

As a side note, we have a potential new use-case for this hook
in panthor (see [1]).

[1]https://lore.kernel.org/dri-devel/20261207132852.4caa3843@fedora-25.home/T/#t

> ---
>  drivers/gpu/drm/panthor/panthor_mmu.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
> index 86d0b8f9e7d7..c434e3bf89da 100644
> --- a/drivers/gpu/drm/panthor/panthor_mmu.c
> +++ b/drivers/gpu/drm/panthor/panthor_mmu.c
> @@ -944,8 +944,11 @@ static void panthor_vm_unmap_pages(struct panthor_vm *vm, u64 iova, u64 size)
>  			 * are out-of-sync. This is not supposed to happen, hence the
>  			 * above WARN_ON().
>  			 */
> -			while (!ops->iova_to_phys(ops, iova + unmapped_sz) &&
> -			       unmapped_sz < pgsize * pgcount)
> +			while (unmapped_sz < pgsize * pgcount &&
> +			       ops->iova_to_phys_length(ops,
> +						       iova + unmapped_sz,
> +						       iova + unmapped_sz,
> +						       NULL) == PHYS_ADDR_MAX)
>  				unmapped_sz += SZ_4K;
>  
>  			/* We're passed the point where we can try to fix things,

