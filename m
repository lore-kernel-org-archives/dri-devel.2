Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069CB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbXY17LR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72CD410EA77;
	Sun, 27 Dec 2026 17:26:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3374510EAA1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 17:26:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 53DCA609E0;
 Sun, 27 Dec 2026 17:26:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B191F000D9;
 Sun, 27 Dec 2026 17:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798392406;
 bh=ZtMyqCLixC3S/4XAodDShXu5eo58LNzx1wKLCUvdrlE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nbXY17LRpcRb9vt7pVbAP/ycXF+8ZXZUmg14vdSvkhC2djkRaKrH+ltgZozynHSja
 qXWuWHEA+GQVsI5BmOrHVjEbv7yzKm1zBU/8RtXj+Ofuen+0iwrB/Or9TXGoTER7PW
 Pz7zAl1BDItReoVEeE2pZlvf4B6HByzS+0bdQew7oowfvHlCL3/GHukoTJQM+gUtwd
 5Lz/4nwwimjzLP8+UvdIe8LVn6YxaZyG/2O6ufKqLVpdZlt1Wi6If6G41PtqzmxK+F
 5Hwwa2GFK1k1TSCSVgb3Ut072rQBCH9Hscsu6K5Nb5VF0DdFLnwCe/0AZUuhxva28M
 +vwcNRuspKe+Q==
Message-ID: <sashiko-outbox-289703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/verisilicon: use ERR_CAST instead of
 ERR_PTR(PTR_ERR())
To: "Aryan Sinha" <sinha.aryan03@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261226172214.4629-1-sinha.aryan03@gmail.com>
References: <20261226172214.4629-1-sinha.aryan03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:26:42 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/verisilicon: unnecessary ERR_CAST(bridge) in
  vs_bridge_init()
--

commit 9fd0dc06a76891afb43d19c0f840695e4a1ccdd6
Author: Aryan Sinha <sinha.aryan03@gmail.com>

drm/verisilicon: use ERR_CAST instead of ERR_PTR(PTR_ERR())

This commit replaces ERR_PTR(PTR_ERR()) calls with ERR_CAST() in
vs_bridge_init() and vs_crtc_init().

> diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/ve=
risilicon/vs_bridge.c
> index 503a4b3da4de2..9a6df5ad68eb8 100644
> --- a/drivers/gpu/drm/verisilicon/vs_bridge.c
> +++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
> @@ -327,7 +327,7 @@ struct vs_bridge *vs_bridge_init(struct drm_device *d=
rm_dev,
>  				       bridge_funcs);
>  	if (IS_ERR(bridge)) {
>  		drm_bridge_put(next);
> -		return ERR_PTR(PTR_ERR(bridge));
> +		return ERR_CAST(bridge);
>  	}

[Severity: Low]
Can this just return bridge directly?  bridge is already a
struct vs_bridge *, matching the return type of vs_bridge_init(), so
ERR_CAST() needlessly casts through void * and weakens type checking, unlike
vs_primary_plane_init() which returns plane directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226172214.4629=
-1-sinha.aryan03@gmail.com?part=3D1
