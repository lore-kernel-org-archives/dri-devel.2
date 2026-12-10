Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CA9606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIF3igb5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03ED111304E;
	Thu, 10 Dec 2026 23:49:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05D3911305D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:48:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6AEB942EB2;
 Thu, 10 Dec 2026 23:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9131F0092B;
 Thu, 10 Dec 2026 23:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946537;
 bh=7us35nPSSvCog30IIT9bkGbiv7uBDIe/CSQ21OXCeXA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KIF3igb5Sjx8OnDiM1I5OlMwWDMb+ircIj2KPDOkaKzcxt/TVC/8KzKAy8YJ9yQBW
 Pi2EqobFBSmx1fZcNCbXo7zkl93Fm1GPieEDjuhs2ERVXcJ3HR8+P/aTSgCzXh99tP
 iatcsPgEM6ZMmtiNDwxXRC5K1wZ0LfHeF040MhCNFuNO6ik1TFIl48VhD5rgB7ffSt
 5KvhQ9V537liv2pSicvvlgGtOQss9UE7HV0SxtXTSXOVMCH2X88uCOlT+VVZb3IJsz
 EgbgXT1FePVwIOmJX7+CFk4d5FTEoKV6pshWoUT/tLxd21phVslyImMGmcjvp7M0Il
 hDMLcA42ui05w==
Message-ID: <sashiko-outbox-262208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] drm/client: Use cleanup helpers
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:48:56 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/client: drm_client_buffer_create() mixes goto with __free()
  helpers
- [Low] drm/client: drm_client_buffer_create() declares __free() vars as
  NULL
--

commit 13028ed8cdbc5ef9c2a57db1ebf0677d64147cc1
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/client: Use cleanup helpers

This commit converts buffer and obj in drm_client_buffer_create() to use
__free() cleanup helpers on the error paths.

> diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
> index 46c465bce98c7..268566ee339d4 100644
> --- a/drivers/gpu/drm/drm_client.c
> +++ b/drivers/gpu/drm/drm_client.c
> @@ -220,8 +220,8 @@ drm_client_buffer_create(struct drm_client_dev *clien=
t, u32 width, u32 height,
>  		},
>  	};
>  	struct drm_device *dev =3D client->dev;
> -	struct drm_client_buffer *buffer;
> -	struct drm_gem_object *obj;
> +	struct drm_client_buffer *buffer __free(kfree) =3D NULL;
> +	struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
>  	struct drm_framebuffer *fb;
>  	int ret;

[Severity: Low]
Can buffer and obj be defined and initialized at their kzalloc_obj() and
drm_gem_object_lookup() calls instead of declaring them as NULL at the top
of the function?  include/linux/cleanup.h recommends single-statement
definition and initialization so cleanup order always matches acquisition.

[ ... ]

> @@ -252,17 +250,13 @@ drm_client_buffer_create(struct drm_client_dev *cli=
ent, u32 width, u32 height,
> =20
>  	strscpy(fb->comm, client->name, TASK_COMM_LEN);
> =20
> -	buffer->gem =3D obj;
> +	buffer->gem =3D no_free_ptr(obj);
>  	buffer->fb =3D fb;
> =20
> -	return buffer;
> +	return no_free_ptr(buffer);
> =20
>  err_drm_mode_rmfb:
>  	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
> -err_drm_gem_object_put:
> -	drm_gem_object_put(obj);
> -err_delete:
> -	kfree(buffer);
>  	return ERR_PTR(ret);
>  }

[Severity: Low]
Can drm_mode_rmfb() and return ERR_PTR(-ENOENT) be inlined into the
drm_WARN_ON(dev, !fb) branch to remove the remaining goto?
include/linux/cleanup.h expects functions not to mix goto-based unwinding
with __free() helpers, and err_drm_mode_rmfb now has only that one caller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D4
