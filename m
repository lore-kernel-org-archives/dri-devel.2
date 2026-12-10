Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F1F606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUkH3JOa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1FFE10ED1B;
	Thu, 10 Dec 2026 17:36:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183C810ED1B;
 Thu, 10 Dec 2026 17:35:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ECFBE605CF;
 Thu, 10 Dec 2026 17:35:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888B41F00936;
 Thu, 10 Dec 2026 17:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924157;
 bh=4XVyHLeY1NN+RLv6rALCLlVcwglBYo68DIN7pzmw5VA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QUkH3JOa4Qrw4wX+L0Au3iP2/J/ewK2lsq8cqggJoqt9Q1jk7wbcIet7uinz1/t7i
 eJinfB1GwnT4iK678/OBpfBLQD72PLyOoX0AIn4ERLAw/3LCgNsEcB4aHkwKnR0WOs
 lNqmI+yRzb80o9gF6bNXS5mihn04RMBYASncUA2U1l3aKTWPTk87HtZjB5T9cj2vuM
 EAjTZKVJUNCJqzwNG8h1JdePx9bXw937OlYRAYlEFdA+Meq9m0goNebZL+KCkihKQu
 kBw8r2l9baSNTCRsdJYQJ2UzAxsv/q+GS82Tlzd3BMjdGISwaUwY+PU6PpqqUhvD8Q
 OQhVVQ0AJG/pA==
Message-ID: <sashiko-outbox-261758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16
To: "Jonathan Cavitt" <jonathan.cavitt@intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261210172424.1280627-2-jonathan.cavitt@intel.com>
References: <20261210172424.1280627-1-jonathan.cavitt@intel.com>
 <20261210172424.1280627-2-jonathan.cavitt@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:35:57 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/gpusvm: build failure in amdxdna_gem.c after converting
  flags to u16
- [Low] drm/gpusvm: stale flags.inline_dma_mapping doc and dropped
  locking note
--

commit e9e77df69b911ff3e6269ae7ce4dc66ad61abb02
Author: Jonathan Cavitt <jonathan.cavitt@intel.com>

drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16

This commit replaces struct drm_gpusvm_pages_flags with a u16 field and
DRM_GPUSVM_PAGES_FLAGS_* bitmask macros, updating drm_gpusvm and xe_svm
callers to use bitwise operations instead of bitfields.

> diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
> index b43432af56377..a78fec1cd3f5b 100644
> --- a/include/drm/drm_gpusvm.h
> +++ b/include/drm/drm_gpusvm.h
> @@ -106,27 +106,10 @@ struct drm_gpusvm_notifier {
>  	} flags;
>  };
> =20
> -/**
> - * struct drm_gpusvm_pages_flags - Structure representing a GPU SVM page=
s flags
> - *
> - * @unmapped: Flag indicating if the pages has been unmapped
> - * @has_devmem_pages: Flag indicating if the pages has devmem pages
> - * @has_dma_mapping: Flag indicating if the pages has a DMA mapping
> - * @inline_dma_mapping: Flag indicating if the pages have an inline DMA =
mapping
> - * @__flags: Flags for pages in u16 form (used for READ_ONCE)
> - */
> -struct drm_gpusvm_pages_flags {
> -	union {
> -		struct {
> -			/* All flags below must be set / cleared under notifier lock */
> -			u16 unmapped : 1;
> -			u16 has_devmem_pages : 1;
> -			u16 has_dma_mapping : 1;
> -			u16 inline_dma_mapping : 1;
> -		};
> -		u16 __flags;
> -	};
> -};
> +#define DRM_GPUSVM_PAGES_FLAGS_UNMAPPED			BIT(0)
> +#define DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES		BIT(1)
> +#define DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING		BIT(2)
> +#define DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING	BIT(3)
> =20
>  /**
>   * struct drm_gpusvm_pages - Structure representing a GPU SVM mapped pag=
es
> @@ -141,11 +124,16 @@ struct drm_gpusvm_pages_flags {
>   * @state: DMA IOVA state for mapping.
>   * @state_offset: DMA IOVA offset for mapping.
>   * @notifier_seq: Notifier sequence number of the range's pages
> - * @flags: Flags for the range; see &struct drm_gpusvm_pages_flags
> + * @flags: Flags for the range; The flags are
> + * - DRM_GPUSVM_PAGES_FLAGS_UNMAPPED: Flag indicating if the pages has b=
een unmapped
> + * - DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES: Flag indicating if the pag=
es has devmem pages
> + * - DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING: Flag indicating if the page=
s has a DMA mapping
> + * - DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING: Flag indicating if the p=
ages have an inline
> + *   						DMA mapping
>   *
>   * @dma_addr and @inline_addr share storage, discriminated by
> - * @flags.inline_dma_mapping. Driver should use drm_gpusvm_pages_first_d=
ma()
> - * to access the correct DMA address.
> + * flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING. Driver should use
> + * drm_gpusvm_pages_first_dma() to access the correct DMA address.
>   */

[Severity: Low]
Should the @dma_addr and @inline_addr kernel-doc entries in struct
drm_gpusvm_pages also be updated from @flags.inline_dma_mapping to
DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING?

Removing struct drm_gpusvm_pages_flags also dropped the comment noting that
all flags must be set or cleared under the notifier lock; preserving that
note on the DRM_GPUSVM_PAGES_FLAGS_* definitions or @flags doc would keep
the locking requirement documented.

>  struct drm_gpusvm_pages {
>  	struct drm_device *drm;
> @@ -157,7 +145,7 @@ struct drm_gpusvm_pages {
>  	struct dma_iova_state state;
>  	unsigned long state_offset;
>  	unsigned long notifier_seq;
> -	struct drm_gpusvm_pages_flags flags;
> +	u16 flags;
>  };

[Severity: High]
Does converting struct drm_gpusvm_pages::flags to a u16 break compilation of
drivers/accel/amdxdna/amdxdna_gem.c?

struct amdxdna_umap embeds struct drm_gpusvm_pages, and five functions in
amdxdna_gem.c still access mapp->pages.flags.unmapped:
amdxdna_hmm_invalidate(), amdxdna_umap_match(), amdxdna_umap_stale(),
amdxdna_hmm_unreg_umaps(), and amdxdna_gem_umap_populate().  With
CONFIG_DRM_ACCEL_AMDXDNA enabled, those sites fail to compile and need to be
updated to check mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210172424.1280=
627-1-jonathan.cavitt@intel.com?part=3D1
