Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AE4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CmF8J/PU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EA9E10F82E;
	Mon, 14 Dec 2026 17:03:48 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 3F7D410F82F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:03:42 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 072C61476;
 Mon, 14 Dec 2026 09:03:39 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DA2943F632;
 Mon, 14 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797267821; bh=VHuPna/E04PzxPf9dTWZEaGC0XYzjx1/3Cotpw9kJ30=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=CmF8J/PUtmzLZ6bvq468V4BN6yRjGiWewmvBYojsqeTpGeWanQgHg70j4aAE+pyOK
 QR2e2zL12rPP4UfL8SXq+bX3PvsOjxKk2JUZ4F5Jf9SQgcCWrjPv4JCZnU/+9HGVG3
 cAMttLtMzhQ4LKqN4+1LuGeOT7TCJjHPGcmN9Su8=
Message-ID: <7c2fc5d9-53bb-49e5-82a5-ba541dc82446@arm.com>
Date: Mon, 14 Dec 2026 17:03:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] drm/panfrost: Refuse to export WB_MMAP BOs
To: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/11/2026 22:14, Maíra Canal wrote:
> When a buffer is shared through dma-buf, clients are expected to bracket
> their CPU accesses with DMA_BUF_IOCTL_SYNC, but there's no way to ensure
> they do. With WC mappings, there are no CPU cache lines to maintain, so
> waiting on fences is enough. With WB mappings, a missed sync can leave
> dirty cache lines behind, which may later be written back over data the
> GPU produced for another client.
> 
> To avoid this, don't allow WB_MMAP BOs to be shared. PanVK already keeps
> WB_MMAP BOs private, so this makes the kernel follow the same policy.
> 
> Suggested-by: Faith Ekstrand <faith.ekstrand@collabora.com>
> Suggested-by: Boris Brezillon <boris.brezillon@collabora.com>
> Signed-off-by: Maíra Canal <mcanal@igalia.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panfrost/panfrost_gem.c | 4 ++++
>  include/uapi/drm/panfrost_drm.h         | 1 +
>  2 files changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_gem.c b/drivers/gpu/drm/panfrost/panfrost_gem.c
> index 8c0facd498d7..e5546b5755f8 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gem.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gem.c
> @@ -391,6 +391,10 @@ panfrost_gem_prime_export(struct drm_gem_object *obj, int flags)
>  		.resv = obj->resv,
>  	};
>  
> +	/* WB_MMAP BOs can't be shared. */
> +	if (to_panfrost_bo(obj)->wb_mmap)
> +		return ERR_PTR(-EINVAL);
> +
>  	return drm_gem_dmabuf_export(dev, &exp_info);
>  }
>  
> diff --git a/include/uapi/drm/panfrost_drm.h b/include/uapi/drm/panfrost_drm.h
> index 7831c48c59c0..2cc44591e82b 100644
> --- a/include/uapi/drm/panfrost_drm.h
> +++ b/include/uapi/drm/panfrost_drm.h
> @@ -126,6 +126,7 @@ struct drm_panfrost_wait_bo {
>  
>  /* Valid flags to pass to drm_panfrost_create_bo.
>   * PANFROST_BO_WB_MMAP can't be set if PANFROST_BO_HEAP is.
> + * Also, PANFROST_BO_WB_MMAP BOs can't be exported.
>   */
>  #define PANFROST_BO_NOEXEC	1
>  #define PANFROST_BO_HEAP	2
> 

