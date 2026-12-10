Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F740606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow9kNU8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C206C10E1C1;
	Thu, 10 Dec 2026 19:26:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03B2F10E039
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4998761269;
 Thu, 10 Dec 2026 19:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D644E1F0092B;
 Thu, 10 Dec 2026 19:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930809;
 bh=rfUBCm3du3IylW66LfYvcgG3RIMPIV+1DpxKIaUbbII=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ow9kNU8TZuKjKBF+c+wYoAdW03/Y/lZqxeyHloYq8Y7f5T1MgK/xMgApV1kzesz0k
 7YAzWLGhtI1o5NIITguQAP2/8zz3+Q1qumuHpdNLyClaeMXS9va3nQ4nmfUOGyJFUb
 oBGLboK+h0tcQqtQ7GEXvKdrGWnw0wkq3D1B6qBeXwv0fL1QD1IJEfic8t6rCFg25y
 wh7b4upd7y9vDXmPfSU7jNxrIeRFsJNX7wS+Q+ibvsK8sdLDsuaUraEO2CAZn13/AU
 XdGKLYr0tZ30ZWgLq0vcfQnqKkvf9nAPCT9LiucpVqjz4tx08GGil17UcDM2WdTFvF
 EA6hF5AbtHa9w==
Message-ID: <sashiko-outbox-261919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] remoteproc: qcom_wcnss: migrate to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:48 +0000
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
- [Medium] remoteproc: qcom_wcnss: DMA metadata leak on init_image
  res.result[0] error
- [Medium] remoteproc: qcom_wcnss: permanent ioremap_wc() duplicates map
  in wcnss_load()
--

commit 498fdc8516c4dfdf75575ae2f3d0013e92dfb129
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and qcom_pas_prepare=
_and_auth_reset()

This commit allocates a qcom_pas_context in wcnss_probe() and switches
wcnss_load() to qcom_mdt_pas_load() and wcnss_start() to
qcom_pas_prepare_and_auth_reset(), while keeping the existing
devm_ioremap_wc() mapping for wcnss_da_to_va().

> diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wc=
nss.c
> index 02f38fe29f20f..840fa67a6928b 100644
> --- a/drivers/remoteproc/qcom_wcnss.c
> +++ b/drivers/remoteproc/qcom_wcnss.c

[ ... ]

> @@ -157,9 +158,7 @@ static int wcnss_load(struct rproc *rproc, const stru=
ct firmware *fw)
>  	struct qcom_wcnss *wcnss =3D rproc->priv;
>  	int ret;
> =20
> -	ret =3D qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
> -			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
> -			    wcnss->mem_size, &wcnss->mem_reloc);
> +	ret =3D qcom_mdt_pas_load(wcnss->pas_ctx, fw, rproc->firmware, &wcnss->=
mem_reloc);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can this leak the coherent DMA metadata buffer when TrustZone rejects the
firmware metadata?

Previously qcom_mdt_load() passed a NULL PAS context, so
qcom_scm_pas_init_image() always freed mdata_buf.  With a non-NULL pas_ctx,
when the SMC transport succeeds (ret =3D=3D 0) but TrustZone returns a non-=
zero
status in res.result[0], mdata_buf is saved in ctx->ptr instead of freed:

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

qcom_pas_init_image() only calls qcom_pas_metadata_release(ctx) when !ret,
so the error path leaks the coherent buffer and a later wcnss_load()
overwrites ctx->ptr.  Freeing mdata_buf in qcom_scm_pas_init_image() when
ret || res.result[0] || !ctx would avoid the leak.

[Severity: Medium]
Does keeping the permanent devm_ioremap_wc() mapping in
wcnss_alloc_memory_region() double the vmalloc footprint during
wcnss_load()?

qcom_mdt_pas_load() calls qcom_pas_ctx_map() -> ioremap_wc() while
wcnss->mem_region is still mapped.  On 32-bit ARM, each ioremap_wc()
allocates a fresh vmalloc area, doubling peak usage to 20 MB on MSM8974
and risking -ENOMEM under vmalloc pressure during boot or recovery.

Keeping wcnss->mem_region mapped across qcom_pas_prepare_and_auth_reset()
also leaves the carveout in HLOS Stage-1 page tables during execution,
defeating the transient-mapping XPU mitigation from commit 0b0379fcf9ce
("remoteproc: qcom: pas: Map/unmap subsystem region before
auth_and_reset").

Since wcnss_da_to_va() is only used during rproc_coredump(), dropping the
permanent mapping and mapping transiently in a .coredump callback, as
qcom_pas_coredump() does in drivers/remoteproc/qcom_q6v5_pas.c, would avoid
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D2
