Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AE1606A33F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8jmRts0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F68710E671;
	Fri,  4 Dec 2026 10:29:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7225410E671
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:29:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FC0B45C0E;
 Fri,  4 Dec 2026 10:29:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45F81F00A22;
 Fri,  4 Dec 2026 10:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796380158;
 bh=4SuFot38LxMIzqoRPtEoW8LWfYTEtrCXNWB/3hddCNY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S8jmRts0WynSCOCtT+66Hq+9SN9yD7Ypo9Z4xL5cY5uHLfPwjgaVeE6g8o3TUUh61
 UWI96j08pSAoHVOdU4fryrPP/1vykrA8MTDqnrzPHjXWyV7f9X6ElKLh7du6nFLaap
 d+jgtyrdVSAI32hzs87xIYyl0xcvK9oRL9iD3y/oneV902oxvwMjyLRkyTewvwqqfT
 VCKcoxfTUDj3TrX+rTxzlzeXeWAOlRtGzVMFaKQm6/EZ9vc1VCqelhMUebVRbToc7d
 I0zGjox3ZeAcde8tJ4yeOO0LNY6HgHBHEbnxXsT9USJfqJY2TDd4Qnt9FRx/nmDi9L
 T6jSpZynCRHzg==
Message-ID: <sashiko-outbox-249596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/display: bridge_connector: Drop redundant
 drm_edid_valid() check
To: "Fei Shao" <fshao@chromium.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261204-drm-bridge-edid-valid-v1-2-dbce73cc6f00@chromium.org>
References: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
 <20261204-drm-bridge-edid-valid-v1-2-dbce73cc6f00@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:29:17 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: anx7625_edid_read() misses newly required
  drm_edid_valid()
--

commit 90c025bc6b2845c990421730b8b24b3d153ac55e
Author: Fei Shao <fshao@chromium.org>

drm/display: bridge_connector: Drop redundant drm_edid_valid() check

This commit removes the drm_edid_valid() check from
drm_bridge_connector_get_modes_edid() and documents in drm_bridge.h that
bridges using drm_edid_alloc() must validate the EDID with drm_edid_valid().

> diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu=
/drm/display/drm_bridge_connector.c
> index 2202e60444449..c8406050226f0 100644
> --- a/drivers/gpu/drm/display/drm_bridge_connector.c
> +++ b/drivers/gpu/drm/display/drm_bridge_connector.c
> @@ -342,10 +342,8 @@ static int drm_bridge_connector_get_modes_edid(struc=
t drm_connector *connector,
>  		goto no_edid;
> =20
>  	drm_edid =3D drm_bridge_edid_read(bridge, connector);
> -	if (!drm_edid_valid(drm_edid)) {
> -		drm_edid_free(drm_edid);
> +	if (!drm_edid)
>  		goto no_edid;
> -	}
> =20
>  	drm_edid_connector_update(connector, drm_edid);
>  	n =3D drm_edid_connector_add_modes(connector);
> diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
> index 12ca7f6fb5243..80a032cb9b444 100644
> --- a/include/drm/drm_bridge.h
> +++ b/include/drm/drm_bridge.h
> @@ -489,10 +489,11 @@ struct drm_bridge_funcs {
>  	 *
>  	 * RETURNS:
>  	 *
> -	 * An edid structure newly allocated with drm_edid_alloc() or returned
> -	 * from drm_edid_read() family of functions on success, or NULL
> -	 * otherwise. The caller is responsible for freeing the returned edid
> -	 * structure with drm_edid_free().
> +	 * A validated edid structure newly allocated with drm_edid_alloc() or
> +	 * returned from drm_edid_read() family of functions on success, or NULL
> +	 * otherwise. Bridges using drm_edid_alloc() shall validate it with
> +	 * drm_edid_valid(). The caller is responsible for freeing the returned
> +	 * edid structure with drm_edid_free().
>  	 */
>  	const struct drm_edid *(*edid_read)(struct drm_bridge *bridge,
>  					    struct drm_connector *connector);

[Severity: Medium]
Does anx7625_edid_read() need to be updated to call drm_edid_valid() as wel=
l?

In drivers/gpu/drm/bridge/analogix/anx7625.c, anx7625_edid_read() allocates
an uninitialized buffer with kmalloc() and wraps edid_num * ONE_BLOCK_SIZE
bytes via drm_edid_alloc() without calling drm_edid_valid().

If sp_tx_get_edid_block() reports more blocks than Block 0's edid->extensio=
ns
and the Block 1 read fails, sp_tx_edid_read() breaks out leaving up to 128
bytes uninitialized.  Because drm_edid_is_valid() only validates
edid->extensions + 1 blocks, sp_tx_edid_read() still returns blocks_num + 1.

Previously, drm_edid_valid() in drm_bridge_connector_get_modes_edid() rejec=
ted
that size mismatch.  Without it, _drm_edid_connector_property_update() copi=
es
all drm_edid->size bytes into connector->edid_blob_ptr, exposing uninitiali=
zed
heap memory via sysfs and DRM_IOCTL_MODE_GETPROPBLOB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-drm-bridge=
-edid-valid-v1-0-dbce73cc6f00@chromium.org?part=3D2
