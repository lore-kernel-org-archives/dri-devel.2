Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2691F606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YM6JJ6JB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8040E10E8DB;
	Wed,  9 Dec 2026 07:35:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8531D10E8DB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:35:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0809B61EDD;
 Wed,  9 Dec 2026 07:35:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2FD11F0092B;
 Wed,  9 Dec 2026 07:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801748;
 bh=rGqXCnmfqSQX2SLmLoitq7a05ZzV846NZ+4cKQxnI9k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YM6JJ6JBIGaqF9AE9mPIAoJc/9OdqZYVogiuFI5rphU/UeN0ISukt04Sayx1PM4LL
 Quq5yp+t89N/ZIlsTyTabo1qHiKuF5gO22Y+V46/Tg4i/qcr6mNqsGdWXBY632fX7e
 jm28F2928PAre7Ko7PMQj0EnUtw4u9cz9aRvfMa7U4hvsz2RQ9BPwut9sf0T9tjhn4
 HlsMH3qNsDXHDqhDRdkw1LLQEzxEcZ8X0GezbH/B1Y35Qm1T3Qvi4SaN7GSa0FCfcW
 e+mSgGiJQtkgR6P7VR49SQYdPStJcBjxszPEwOj8HGDw0QnUDuSVDaJdBUwS/0vbKw
 9JBByNX34ARAQ==
Message-ID: <sashiko-outbox-258257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] drm/vkms: precompute the gamma LUT for every
 channel value
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-lut-v2-2-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
 <20261209-lut-v2-2-2011a8ad0c5f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:35:48 +0000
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
- [Low] drm/vkms: open-coded drm_property_replace_blob() and kvcalloc()
--

commit d0c5ebf870d959d061c705deff0e3dc06d51bc65
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: precompute the gamma LUT for every channel value

This commit precomputes a 65536-entry lookup table per color channel in
vkms_composer_worker() whenever the CRTC gamma LUT blob changes, allowing
apply_lut() to index the table instead of interpolating each pixel.

> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/=
vkms_composer.c
> index c0c36768ee2e9..6ef98984183d0 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c

[ ... ]

> @@ -740,6 +756,15 @@ void vkms_composer_worker(struct work_struct *work)
>  	if (!crc_pending)
>  		return;
> =20
> +	/* Rebuild only when the LUT differs from the one the table was built f=
rom. */
> +	if (gamma_lut !=3D out->gamma_lut_blob) {
> +		if (crtc_state->gamma_lut.lut_length)
> +			build_lut_table(&crtc_state->gamma_lut, out->gamma_lut_table);
> +
> +		drm_property_blob_put(out->gamma_lut_blob);
> +		out->gamma_lut_blob =3D gamma_lut ? drm_property_blob_get(gamma_lut) :=
 NULL;
> +	}
> +

[Severity: Low]
Can this use drm_property_replace_blob(&out->gamma_lut_blob, gamma_lut)
instead of open-coding the pointer comparison, put, get, and assignment?
Since drm_property_replace_blob() returns true when the blob changed, this
simplifies to checking its return value before calling build_lut_table().

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index 019d7bc90cdcb..ab8ef23d93c40 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c

[ ... ]

> @@ -235,6 +244,21 @@ struct vkms_output *vkms_crtc_init(struct drm_device=
 *dev, struct drm_plane *pri
>  	spin_lock_init(&vkms_out->lock);
>  	spin_lock_init(&vkms_out->composer_lock);
> =20
> +	/*
> +	 * Allocate before composer_workq: drmm frees in reverse order, so the
> +	 * workqueue (and any running worker) is destroyed before this table is
> +	 * freed.
> +	 */
> +	vkms_out->gamma_lut_table =3D kvmalloc_array(LUT_RESERVED * LUT_TABLE_E=
NTRIES,
> +						   sizeof(*vkms_out->gamma_lut_table),
> +						   GFP_KERNEL | __GFP_ZERO);
> +	if (!vkms_out->gamma_lut_table)
> +		return ERR_PTR(-ENOMEM);

[Severity: Low]
Could this use kvcalloc() instead of kvmalloc_array() with __GFP_ZERO?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-lut-v2-0-2=
011a8ad0c5f@gmail.com?part=3D2
