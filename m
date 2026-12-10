Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4256606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1FECJ8C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17B1E112DF2;
	Thu, 10 Dec 2026 19:27:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2754A10EDCB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C3426143A;
 Thu, 10 Dec 2026 19:26:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371771F00936;
 Thu, 10 Dec 2026 19:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930811;
 bh=1kPPKM0LGJJS4FcEW/H3I2fbXmJCGWWCPMW9V1NkzwY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n1FECJ8Cq8OdQ/djZl6W2Wspu1p4OyumDdS67YFt00xohPcTQ5THV9r2FJZVQuuQw
 8mkFoE2lYG9fLlVssdVSCPz0y6a0alSC1MJIq8jpT4xtx+vj6mt1d9g1Ga4rVHTJeI
 vAcLSsD4P9W5RlbGDuNVO9+QOnaUtLcv+BDvihvmpZVE57WWdnS/YjcZV+w5LZTbP5
 4Ee44Vpf7TLHIZlY4MeJHNqMnk+ybfeflvKTTqZLzVTNwEdGAd2lFniM33Cj4JBSxD
 9GsDhn/EUYB8cG3xzBK0/pIrS+WZ9H8fs96iIC9C+UOKq2sJbxXENUsYML4F0TVIlh
 DLuvtS6iSxvhQ==
Message-ID: <sashiko-outbox-261923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] net: ipa: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:50 +0000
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
- [Medium] net: ipa: leak metadata buffer on TZ error in
  ipa_firmware_load()
--

commit 922a61fa15fdac3b44b9c8f9ac7330c360956ca8
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

net: ipa: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prep=
are_and_auth_reset()

This commit replaces the open-coded memremap()/qcom_mdt_load()/memunmap()
and qcom_pas_auth_and_reset() calls in ipa_firmware_load() with
qcom_pas_context_init(), qcom_mdt_pas_load(), and
qcom_pas_prepare_and_auth_reset().

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index fa26f36f64e58..883bafbc67bd0 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -615,24 +614,18 @@ static int ipa_firmware_load(struct device *dev)
>  	}
> =20
>  	phys =3D res.start;
> -	size =3D (size_t)resource_size(&res);
> -	virt =3D memremap(phys, size, MEMREMAP_WC);
> -	if (!virt) {
> -		dev_err(dev, "unable to remap firmware memory\n");
> -		ret =3D -ENOMEM;
> -		goto out_release_firmware;
> -	}
> +	qcom_pas_context_init(&ctx, dev, IPA_PAS_ID, phys, resource_size(&res));
> =20
> -	ret =3D qcom_mdt_load(dev, fw, path, IPA_PAS_ID, virt, phys, size, NULL=
);
> +	ret =3D qcom_mdt_pas_load(&ctx, fw, path, NULL);
>  	if (ret) {
>  		dev_err(dev, "error %d loading \"%s\"\n", ret, path);
> -	} else {
> -		ret =3D qcom_pas_auth_and_reset(IPA_PAS_ID);
> -		if (ret)
> -			dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
> +		goto out_release_firmware;
>  	}

[Severity: Medium]
Can this leak the DMA coherent metadata buffer allocated in
qcom_scm_pas_init_image() when TrustZone rejects the firmware metadata?

Previously, qcom_mdt_load() passed a NULL PAS context, so
qcom_scm_pas_init_image() always freed mdata_buf.  With a non-NULL ctx,
when __qcom_scm_pas_init_image() returns 0 with a non-zero res.result[0],
mdata_buf is saved in ctx->ptr instead of freed:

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
so returning non-zero res.result[0] skips cleanup and ipa_firmware_load()
discards ctx on error, leaking the buffer.  The tzmem path in
qcom_scm_pas_prep_and_init_image() has the same issue.

Freeing mdata_buf when res.result[0] is non-zero in the SCM init helpers
(or releasing ctx->ptr in qcom_pas_init_image() regardless of ret when
!ctx->keep_mdt_buf) would prevent the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D6
