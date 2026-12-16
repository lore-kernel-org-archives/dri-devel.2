Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9959A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q9mJv1cD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB8A81123FF;
	Wed, 16 Dec 2026 00:16:26 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E435310E33F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:16:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797380175; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=MT0V5ajvWxrXmv/0FFifYXC8vI1drW11Ds1rf9+lMbpW7yHs+g02WjFyyqR5GPHrKAoW+s8yVZrDxhj00TT+ABYF/IamyLiltuyE8x7mboZYkGvR2+4khvd0y6E7mfHbQhWPdnWcAa0+HgNjzQoFYPcerd1h3vT8V/xK9u73wNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797380175;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=M7KIjNVaY4reuiZMGxfOR2REQqy91qbF3eKMkeHJW7o=; 
 b=TpBi5QJTYt08J7N5ycftRhhZDEfIQUdw8KQMuH2y80jFlTsqx2T+ZSc7iS87rkNYtuYzsodKWxdTYteAtup60q/I5I6tUrSGKDMiLzhbzE8eAS3CvXwuVNcYXH8SZrATEFTLWHHzRhkETYED9jcb2LioW05X64tDpRfgMnXs2Fk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
 dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Q9mJv1cDsz0YidYwY6m2I3rtGh3E+35pvFI7ozruKBExilTdDnWC2BQ6O2Pb77T2M+bQxa/vjxYwZ5pHyaD4C2XVqf72p5Tr7cELk6uAr0svzo0V85SVKxKUZFZuL3ytOBzUEjPuWuHMcUlV272wd40BhxN/eEa0kg9wy9UChCo=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=M7KIjNVaY4reuiZMGxfOR2REQqy91qbF3eKMkeHJW7o=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797380173603510.6988584667673;
 Tue, 15 Dec 2026 16:16:13 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:07 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 Liviu Dudau <liviu.dudau@arm.com>, Akash Goel <akash.goel@arm.com>, 
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2 3/4] drm/panfrost: Refuse to export WB_MMAP BOs
Message-ID: <ayHYPtW2lyIVhBb-@sobremesa>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 22.11.2026 19:14, Maíra Canal wrote:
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
> -- 
> 2.56.0

Adrian Larumbe
