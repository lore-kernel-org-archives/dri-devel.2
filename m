Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B321D606A681
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuzhW2Bz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C3001134EB;
	Fri, 11 Dec 2026 15:51:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CCBB1134EB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:51:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3BA2F41A1D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:51:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEE51F01565;
 Fri, 11 Dec 2026 15:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797004297;
 bh=0DK7TPLX8AtEsw5PA/8Xhfbzi18we8ju0rFdwWaAch8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BuzhW2BzrUx1ZW3eKJxfN11cmlsHB9Y8eD/Qt8jNZ/blG1YbBzHOW52vpFy19eCX1
 7Ugtxpf2OkGec2NIrRt3QiQrELmqGizZyOgaAu+X1LoUvzcJsxOsEYo/pdJsVblRHv
 raLkvNV13dNjO3df1X58VFovQBkdqCVnbvWnEN/5k5mVwDg5g799irurAfALLDXXMq
 0j15GOKE5ewBDUZL0wY+MRoVWhL2gsxqSAVMXBMTT9e8/VPDbmRREWxN5T4EueiqTr
 FMAuVFZRN77SfAjRr8FT4BRj5WTTzG51L8faRXJug0DWtSmqzmULYwhtCSnnqDf8iK
 GZUkMWMQzuStw==
Message-ID: <sashiko-outbox-263876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/30] drm/atomic_sro: Create drm_atomic_sro_state
 container
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-1-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-1-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:51:36 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: stray trailing semicolons after SRO getter function
  definitions
--

commit e68613680bb5498cd2ea78c04e317628d7257ff1
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Create drm_atomic_sro_state container

This commit introduces struct drm_atomic_sro_state and its allocation,
printing, and per-object state accessor helpers to hold hardware readout
states for DRM KMS objects.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> new file mode 100644
> index 0000000000000..dc9e1cbfe0d81
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
> @@ -0,0 +1,461 @@

[ ... ]

> +struct drm_plane_state *
> +drm_atomic_sro_get_plane_state(struct drm_atomic_sro_state *state,
> +			       struct drm_plane *plane)
> +{
> +	unsigned int index =3D drm_plane_index(plane);
> +
> +	if (index >=3D state->dev->mode_config.num_total_plane)
> +		return NULL;
> +
> +	return state->planes[index].state;
> +};

[Severity: Low]
There is a stray trailing semicolon after the closing brace of
drm_atomic_sro_get_plane_state(), and the same stray semicolon appears on
drm_atomic_sro_get_crtc_state() and drm_atomic_sro_get_connector_state().
These create empty file-scope declarations that trigger -Wpedantic or
-Wextra-semi warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D1
