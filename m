Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D3606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVNjIWpv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2140B10E9C6;
	Sat, 28 Nov 2026 17:28:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9093F10E9BA
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:27:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4BBD144E70;
 Sat, 28 Nov 2026 17:27:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E741F0092B;
 Sat, 28 Nov 2026 17:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795886863;
 bh=f0yrH4dHBI0XwnbH2Vx5TQ84TM0K7AdwrWpTrAlLZKw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TVNjIWpvgYyVtBjqK+eUU0Prk5f+JqQzGVbl6rJiseWJD+IMqjH4b3TvQWbDhu86Y
 cSoAaoMl+qfhugCTLUNmaVfBXtRC6cNylgEIa0MtsiJyORQPpPL1T4Tcu4zyYKmVLB
 /Arwb1LOHrxIywYl61ptzxsz39Wm+SG7D/49KrzyrpbMZezg63TRmkPoOm18q4qK42
 8QWN6FC5/qiKsBepmT08eI8lsg2Y/ZFwIUPwQDWOXw5dBUEFhh5+HG8mGz2Rf1LvMI
 DBAxkrtGPBgW8noG+/qtv1y4Njnlw3FXZk6Dwk0Wp5ICvaB+yP0pxaCGO+9IWMDKl3
 qFdi9hwWi7LxA==
Message-ID: <sashiko-outbox-238879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drm/vkms: free the colorop whose initialization failed
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261128-colorop-v1-2-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
 <20261128-colorop-v1-2-dd79919f822b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 17:27:42 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vkms: NULL dereference in drm_colorop_cleanup() on failed
  colorop init
--

commit 19fa2bf1e8d2d6f8cce50424490f5da439214e86
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: free the colorop whose initialization failed

This commit extends the error cleanup loop in
vkms_initialize_color_pipeline() to include ops[i] so that a colorop
whose initialization fails is cleaned up and freed.

> diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/v=
kms_colorop.c
> index 9424b1994239a..ed557a1c6a056 100644
> --- a/drivers/gpu/drm/vkms/vkms_colorop.c
> +++ b/drivers/gpu/drm/vkms/vkms_colorop.c
> @@ -126,7 +126,7 @@ static int vkms_initialize_color_pipeline(struct drm_=
plane *plane, struct drm_pr
>  	return 0;
> =20
>  cleanup:
> -	for (j =3D 0; j < i; j++) {
> +	for (j =3D 0; j <=3D i && j < ARRAY_SIZE(ops); j++) {
>  		if (ops[j]) {
>  			drm_colorop_cleanup(ops[j]);
>  			kfree(ops[j]);

[Severity: Medium]
Can calling drm_colorop_cleanup(ops[i]) after a failed
drm_plane_colorop_*_init() cause a NULL pointer dereference?

Each drm_plane_colorop_*_init() helper delegates to
drm_plane_colorop_init(), which can fail in drm_mode_object_add() before
initializing colorop->dev or linking colorop->head:

drivers/gpu/drm/drm_colorop.c:drm_plane_colorop_init() {
	ret =3D drm_mode_object_add(dev, &colorop->base, DRM_MODE_OBJECT_COLOROP);
	if (ret)
		return ret;

	colorop->base.properties =3D &colorop->properties;
	colorop->dev =3D dev;
	...
	list_add_tail(&colorop->head, &config->colorop_list);
	colorop->index =3D config->num_colorop++;

When drm_mode_object_add() fails, ops[i]->dev and ops[i]->head are still
zeroed, so drm_colorop_cleanup(ops[i]) dereferences NULL in
list_del(&colorop->head) and config->num_colorop--.  Freeing ops[i] with
kfree() without calling drm_colorop_cleanup() on the failed entry avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-colorop-v1=
-0-dd79919f822b@gmail.com?part=3D2
