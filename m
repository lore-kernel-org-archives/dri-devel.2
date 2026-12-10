Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A324606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wq1YlTfP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C244910EDA9;
	Thu, 10 Dec 2026 19:26:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6493910EDBA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DCF52612C0;
 Thu, 10 Dec 2026 19:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769C01F00936;
 Thu, 10 Dec 2026 19:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930809;
 bh=doOfk8r7dMH1lDmsypefruYcpGsER0lhFRDZubpWvgU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Wq1YlTfPq/rwrh/ylef56SF/J5KKkhVCxafxeL6YoAv9k9XyRUu/nK7fO5ImQDpPA
 OxqfnwtnfJLU9EHmDO7aSa2pLCG81SrCFEvffwqrCxgel6EnncHnFEfh3Hi23HVQ6Y
 611bFRPJBkD0OxEvurZF15lwEhy66iTJWGM1LTbE+qS2RJIM0vDvVlxvKSaT8s48wJ
 Lrd4CZHdXM4ChRi68ZPROVkcm5Hy48uKcH5nnc+tHKg4oqswgOxShpCs3Mwg5Ve3RW
 zx1EuZSZdjNBWeN4yw3nne3ZnWD0n+7TmkD+2LyxjGQv3hi+2x9g1uDXz6lYC2L026
 /wq+WC1hkf7Cg==
Message-ID: <sashiko-outbox-261920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:49 +0000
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
- [Medium] drm/msm/adreno: DMA buffer leak in zap_shader_load_mdt() on
  PAS init error
--

commit e9dd54ce86e2ecc3778d61f50f9da056c7b470a7
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_=
pas_prepare_and_auth_reset()

This commit replaces qcom_mdt_load(), qcom_pas_auth_and_reset(), and
manual memremap/memunmap calls in zap_shader_load_mdt() with
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset() using a
stack-allocated struct qcom_pas_context.

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index f527ea1aaab90..63a572a156204 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c

[ ... ]

> @@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu,=
 const char *fwname,
>  		goto out;
>  	}
> =20
> -	/* Allocate memory for the firmware image */
> -	mem_region =3D memremap(mem_phys, mem_size,  MEMREMAP_WC);
> -	if (!mem_region) {
> -		ret =3D -ENOMEM;
> -		goto out;
> -	}
> +	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
> =20
>  	/*
>  	 * Load the rest of the MDT
>  	 *
>  	 * Note that we could be dealing with two different paths, since
>  	 * with upstream linux-firmware it would be in a qcom/ subdir..
> -	 * adreno_request_fw() handles this, but qcom_mdt_load() does
> +	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
>  	 * not.  But since we've already gotten through adreno_request_fw()
>  	 * we know which of the two cases it is:
>  	 */
>  	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc =3D=3D FW_LOCATION_LEGA=
CY)) {
> -		ret =3D qcom_mdt_load(dev, fw, fwname, pasid,
> -				mem_region, mem_phys, mem_size, NULL);
> +		ret =3D qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
>  	} else {
>  		char *newname;
> =20
>  		newname =3D kasprintf(GFP_KERNEL, "qcom/%s", fwname);
> =20
> -		ret =3D qcom_mdt_load(dev, fw, newname, pasid,
> -				mem_region, mem_phys, mem_size, NULL);
> +		ret =3D qcom_mdt_pas_load(&ctx, fw, newname, NULL);
>  		kfree(newname);
>  	}
>  	if (ret)
>  		goto out;

[Severity: Medium]
Can this leak the coherent DMA metadata buffer allocated in
qcom_scm_pas_init_image() when qcom_mdt_pas_load() fails?

Previously, qcom_mdt_load() passed a NULL ctx, so qcom_scm_pas_init_image()
always freed mdata_buf.  With a non-NULL stack-allocated ctx, if
__qcom_scm_pas_init_image() returns 0 while TrustZone returns a non-zero
status in res.result[0], qcom_scm_pas_init_image() stores mdata_buf in
ctx->ptr and returns res.result[0]:

drivers/firmware/qcom/qcom_scm.c:qcom_scm_pas_init_image() {
	...
	ret =3D __qcom_scm_pas_init_image(dev, pas_id, mdata_phys, &res);
	if (ret < 0 || !ctx) {
		dma_free_coherent(dev, size, mdata_buf, mdata_phys);
	} else {
		ctx->ptr =3D mdata_buf;
		ctx->phys =3D mdata_phys;
		ctx->size =3D size;
	}

	return ret ? : res.result[0];
}

In qcom_pas_init_image(), the automatic qcom_pas_metadata_release(ctx)
when !ctx->keep_mdt_buf is gated on !ret, so it is skipped and
zap_shader_load_mdt() returns with ctx->ptr still allocated.

Because zap_available remains true and adreno_load_gpu() leaves priv->gpu
NULL on this failure, every subsequent open() on the DRM device node
retries zap_shader_load_mdt() and leaks another coherent DMA allocation.

Checking the combined ret ? : res.result[0] before storing ctx->ptr in
qcom_scm_pas_init_image() (or calling qcom_pas_metadata_release(&ctx) on
error here) would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D3
