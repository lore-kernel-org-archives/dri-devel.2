Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973E0606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQCtWsbu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C7310E405;
	Wed,  2 Dec 2026 16:48:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93E9A10E07B;
 Wed,  2 Dec 2026 16:48:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64F4B443D8;
 Wed,  2 Dec 2026 16:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD951F000C1;
 Wed,  2 Dec 2026 16:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796230129;
 bh=WHyr3ju+87WDEiJOs3IrMh7y0eIPWvYP3GgEe9ybqJQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DQCtWsbuf7Ptl5m3QgqD7bfTwV9v7XdRp5h2FR760aGP7eUGYVCFqd2ef0pC3QUkK
 GIy5LJg1ld9b6PpjxzX7N/NL2umXpAYkDk4IwvYdajHgKVkfkb7/kRUpo7N6mMqv52
 W5WvYMCMV2YwdQhzvJafhc8BUNxUPvEA8+iODTeXoPCUq/j/Ztn0BEXCtVWFM1/4FZ
 DX5/H8C+vSKhhIUlmKlrFRT2FbAJHmNRenMKaYORzCJWhOkgpHE/rI+SmOFpv8QH5z
 5aOMqpMNtCWqiwI9hr6AL+TRDUCNvZPj6D02SqdNy/xiCWFv/EkElRDjvKAHKNVcBA
 gXE3Q0ZUxYkgg==
Message-ID: <sashiko-outbox-246253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/3] drm/xe: Expose retired VRAM pages via drm-ras
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261202150056.337399-8-rodrigo.vivi@intel.com>
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
 <20261202150056.337399-8-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:48:48 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: undeclared xe_ras_get_enable_vram_page_offline() call
  breaks build
--

commit fe6d6924e6a6983daf191b8300cdc00db07eaaa0
Author: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

drm/xe: Expose retired VRAM pages via drm-ras

This commit registers a drm-ras retired-pages node to expose offlined and
queued VRAM pages, along with the maximum number of pages that can be
retired, to userspace.

> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_=
ras.c
> index 86c589437a9ff..adc7793ffcd33 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.c
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.c

[ ... ]

> @@ -272,6 +273,83 @@ static int register_nodes(struct xe_device *xe)
>  	return ret;
>  }
> =20
> +static int query_retired_pages(struct drm_ras_node *node, struct drm_ras=
_retired_pages *list)

[ ... ]

> +int xe_drm_ras_register_retired_pages(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!xe->info.has_drm_ras || !xe_ras_get_enable_vram_page_offline(xe))
> +		return 0;

[Severity: High]
Does calling xe_ras_get_enable_vram_page_offline() break the build?

No such function exists in the tree; xe_ras.h declares
xe_ras_get_disable_vram_page_offline(xe), which returns true when VRAM
page offlining is disabled.  Should this check
xe_ras_get_disable_vram_page_offline(xe) without negation instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150056.3373=
99-5-rodrigo.vivi@intel.com?part=3D3
