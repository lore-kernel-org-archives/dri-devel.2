Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD63606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3w5roTM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BE6910EBAD;
	Tue, 29 Dec 2026 20:31:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56E3610EBAD
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:31:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F039C43932;
 Tue, 29 Dec 2026 20:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F521F000D9;
 Tue, 29 Dec 2026 20:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576263;
 bh=KDpLcrCxJ+d00rvYQIL9F3RYLJIVVFFw9wg9c4nYOf4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R3w5roTM2ZCT+SC4h9vAZbllmeLXHxaLTo9oaH01SAVrs1eXEKxPeL+tL/6LmEs9u
 TldkzCodwn3m+8K00IcopGvheCe9tcSed7n5P8g9yIhSEMQRsJZi2Y+AgZLLLU6YYF
 6nWEvIZiS7/FJTsW6soSDP6fTPAOQFg2z1o11QFJAMHIZGZyoDfgm+Idkh29ZFVWM5
 5lM1vrP5sOkCU1VZhP0c9M2skeczJ4FZZKvzMIW+M0k6pIVJ2Jv6SNmsOUfxUNU08C
 7PffZ2CYVRkFz5JEVo8ac8Z9jftCicavdP29LYmpf/KC7Y26ePEs2nYL7kegzPQ1gj
 6gJLfNuQSEazA==
Message-ID: <sashiko-outbox-292056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] drm/nouveau/gsp: fail control calls whose reply
 went missing
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:31:03 +0000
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau/gsp: wrong-layer NULL check leaves
  r535_gsp_msgq_recv() unfixed
- [Low] drm/nouveau/gsp: Fixes trailer cites 4ae3a20102b2 instead of
  50f290053d79
--

commit 2f848af58dc4c3db134d767cf0801b0ebe9461ef
Author: David R. Hedges <linuxdev844@thelittleman.net>

> drm/nouveau/gsp: fail control calls whose reply went missing
>
> r535_gsp_rpc_rm_ctrl_push() sets *params to NULL and returns
> PTR_ERR(rpc) when nvkm_gsp_rpc_push() returns an error or NULL.  NULL
> is the normal result when no reply was asked for (repc =3D=3D 0), but
> r535_gsp_msgq_recv() also returns NULL, after a WARN, when the message
> at the head of the queue claims to be longer than a message can be.
> PTR_ERR(NULL) is 0, so the caller sees success with a NULL reply:
> nvkm_gsp_rm_ctrl_rd() hands the NULL back as if it were valid, and
> r535_dp_aux_xfer() and r535_dp_train_target() go on to read their
> reply fields.
>
> Return -EIO when a reply was expected and none came back.
>
> Fixes: 4ae3a20102b2 ("nouveau/gsp: don't free ctrl messages on errors")
> Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>

[Severity: Low]
Should the Fixes tag cite 50f290053d79 ("drm/nouveau: support handling the
return of large GSP message") instead?  At 4ae3a20102b2 ("nouveau/gsp: don't
free ctrl messages on errors"), r535_gsp_msgq_recv() never returned NULL on
error; the oversized-message NULL return was added by the later commit.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c b/dri=
vers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
> index 70b9ee911c5e7..ea925a9d0531d 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
> @@ -44,6 +44,9 @@ r535_gsp_rpc_rm_ctrl_push(struct nvkm_gsp_object *objec=
t, void **params, u32 rep
>  	rpc =3D nvkm_gsp_rpc_push(gsp, rpc, NVKM_GSP_RPC_REPLY_RECV, repc);
>  	if (IS_ERR_OR_NULL(rpc)) {
>  		*params =3D NULL;
> +		/* NULL is only a successful reply if none was asked for. */
> +		if (!rpc && repc)
> +			return -EIO;
>  		return PTR_ERR(rpc);
>  	}

[Severity: Medium]
Should this be fixed in r535_gsp_msgq_recv() instead of special-casing NULL
here?

Handling NULL only when repc !=3D 0 leaves other callers broken when an
oversized message arrives.  r535_gsp_get_static_info() and
r570_gsp_get_static_info() call nvkm_gsp_rpc_rd(), check only IS_ERR(rpc),
and dereference rpc->hInternalClient, causing a NULL pointer dereference.

Control and allocation writes such as nvkm_gsp_rm_ctrl_wr() (repc =3D=3D 0)=
 and
nvkm_gsp_rm_alloc_wr() also still silently return 0 instead of an error.

Returning ERR_PTR(-EIO) from r535_gsp_msgq_recv() on WARN_ON(rpc->length >
max_rpc_size) would fix all callers in one place while keeping NULL for
normal zero-length replies in r535_gsp_msg_recv().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-fixes-v2-0-bd8c7074ad9e@thelittleman.net?part=3D1
