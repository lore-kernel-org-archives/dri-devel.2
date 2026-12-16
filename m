Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CD9606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J09+z3We
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86A8A1125B6;
	Wed, 16 Dec 2026 08:46:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C71C31125B7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 017BE6023E;
 Wed, 16 Dec 2026 08:46:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA4C1F01566;
 Wed, 16 Dec 2026 08:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410797;
 bh=dppYkF/Plp4u8jY5CAIZIDAYvuCi9tJOAU5AGDOxou4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=J09+z3WeZ2fyPE1CYLd3krpwPn4S/v+SqIMTRWYrwpFevQUouBpL3Jw/wpHULJcyW
 zB4fDnC/joE3JZANbN0acbxuf5/h/Rf2h5Qe7RXQ6yMpoy/XOzhxe+o80rLl3nvK4N
 2enFexKQ1JzcBebp2P/L7jMqs3lsIqsoq7oWdm8Q6jQbBNBVtLWbYY/FGD3Cftk9Zn
 GMiOWWbehPZ7Em7kFRh5V3mD7pdItABYLBTU6ZE1//7dyhytucNpqwLVzCXVNjrPHf
 C2YkJRwuQW4Imo9Gm353X9PJUy2JacbQmLVMUnIkSnQLvXQfmj+tm46G3ta6lXoJB9
 nqlndifwWKU3A==
Message-ID: <sashiko-outbox-272561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/kms/nv50-: Reject linear framebuffers with
 a pitch not aligned to 256 bytes
To: "Mateus Seiboth" <mateusseiboth@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215152402.1115225-1-mateusseiboth@gmail.com>
References: <20261215152402.1115225-1-mateusseiboth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:46:37 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: missing 64-byte linear pitch check for GV100+
  window planes
--

commit 0759ded84abfef8d25ce5ab6cef0f55d0aaae481
Author: Mateus Seiboth <mateusseiboth@gmail.com>

drm/nouveau/kms/nv50-: Reject linear framebuffers with a pitch not aligned =
to 256 bytes

This commit rejects linear framebuffers whose pitch is not a multiple of
256 bytes during atomic check for non-cursor planes on display classes
before GV100.

Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/340

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/wndw.c b/drivers/gpu/drm/no=
uveau/dispnv50/wndw.c
> index 74eb1dfcc0437..f0e4bb2d2106e 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/wndw.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
> @@ -309,6 +309,19 @@ nv50_wndw_atomic_check_acquire(struct nv50_wndw *wnd=
w, bool modeset,
>  			asyw->image.blocks[0] =3D fb->pitches[0] / 64;
>  			asyw->image.pitch[0] =3D 0;
>  		} else {
> +			/* Base and overlay channels before GV100 take the pitch
> +			 * of a linear surface in units of 256 bytes, any other
> +			 * pitch is cut short and the channel stops with an
> +			 * INVALID_STATE error. The cursor has its own pitch
> +			 * rule, see curs507a_acquire().
> +			 */
> +			if (wndw->plane.type !=3D DRM_PLANE_TYPE_CURSOR &&
> +			    nv50_disp(wndw->plane.dev)->disp->object.oclass < GV100_DISP &&
> +			    fb->pitches[0] % 256) {
> +				NV_ATOMIC(drm, "%s: linear pitch %u is not a multiple of 256\n",
> +					  wndw->plane.name, fb->pitches[0]);
> +				return -EINVAL;
> +			}

[Severity: Medium]
Should this check also enforce 64-byte pitch alignment for GV100_DISP and
newer display classes?

The commit message assumes nouveau_framebuffer_new() enforces 64-byte
alignment, but its 64-byte pitch check only runs for pre-Tesla
(NV_DEVICE_INFO_V0_TESLA) YUV formats.  Linear framebuffers on NV50+ have
no pitch alignment check during framebuffer creation.

On GV100+, wndwc37e_image_set() and its successors program linear pitch
with pitch[0] >> 6.  Scanning out a linear buffer with a non-64-byte
aligned pitch (such as a 1366x768 XRGB8888 buffer at 5464 bytes) passes
atomic check and truncates the pitch, wedging the display channel.

Checking for 256-byte alignment when oclass < GV100_DISP and 64-byte
alignment otherwise, and updating the commit message, would cover GV100+
as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152402.1115=
225-1-mateusseiboth@gmail.com?part=3D1
