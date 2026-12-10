Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C94606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=St/NmvQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E081E10EDCB;
	Thu, 10 Dec 2026 19:27:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF885112DF2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D55FF43DA0;
 Thu, 10 Dec 2026 19:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73291F0092B;
 Thu, 10 Dec 2026 19:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930812;
 bh=lSH7eNj+vlvzxgmRF+SSzBIWdYmeMx9MJ3O3BEfPas8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=St/NmvQxpPQ+TDE8bN1Gp5+tixc+ofUrV2h6IM2tbgtok5Al3askb9bg2a/TUTZu/
 FoWN7uVddiflD1D2d8mJWRUOzeoRcxSZ7RAMT46f9i2hE0JJt/unt6qHd1GlU84zGV
 mddIfswthEfkYcqKWRRiU2S802CVz4Yc8Y1PaR8ppbSVDBTEYG24dynYW4Q3Z2vebz
 +UWKmM4P1iGHxfYn/uxLfxxvqJywNOzpF6uW8jhQaT/YUgHVa/sZHVbHW669colU28
 LU6lYTF9w/0BJB6w6iYYuJPSLvgy3MBi+HQM/kTcZImxgfWWQiijYAXf41rg3ItswG
 ricSDjf+lwaLA==
Message-ID: <sashiko-outbox-261924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] wifi: ath12k: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-8-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-8-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:51 +0000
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
- [Medium] wifi: ath12k: DMA metadata buffer leak on non-zero SCM PIL
  status
--

commit ba02af4307efaf7c267f7da69c2d82cb88da2067
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_=
prepare_and_auth_reset()

This commit converts ath12k_ahb_power_up() and
ath12k_ahb_load_auth_shared_fw() from qcom_mdt_load() and
qcom_pas_auth_and_reset() to qcom_mdt_pas_load() and
qcom_pas_prepare_and_auth_reset() with a stack-allocated struct
qcom_pas_context.

> diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless=
/ath/ath12k/ahb.c
> index 8a3919675134c..75d3141f968f0 100644
> --- a/drivers/net/wireless/ath/ath12k/ahb.c
> +++ b/drivers/net/wireless/ath/ath12k/ahb.c

[ ... ]

> @@ -451,14 +452,15 @@ static int ath12k_ahb_power_up(struct ath12k_base *=
ab)
>  		ATH12K_AHB_UPD_SWID;
> =20
>  	/* Load FW image to a reserved memory location */
> -	if (ab_ahb->scm_auth_enabled)
> -		ret =3D qcom_mdt_load(dev, fw, fw_name, pasid, rproc_info->mem_region,
> -				    rproc_info->mem_phys, rproc_info->mem_size,
> -				    NULL);
> -	else
> +	if (ab_ahb->scm_auth_enabled) {
> +		qcom_pas_context_init(&ctx, dev, pasid,
> +				      rproc_info->mem_phys, rproc_info->mem_size);
> +		ret =3D qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
> +	} else {
>  		ret =3D qcom_mdt_load_no_init(dev, fw, fw_name, rproc_info->mem_region,
>  					    rproc_info->mem_phys, rproc_info->mem_size,
>  					    NULL);
> +	}
>  	if (ret) {
>  		ath12k_err(ab, "Failed to load MDT segments: %d\n", ret);
>  		goto err_fw;

[Severity: Medium]
Can this leak the coherent DMA metadata buffer allocated in
qcom_scm_pas_init_image() when TrustZone rejects the firmware?

Previously qcom_mdt_load() passed a NULL ctx, so qcom_scm_pas_init_image()
always freed mdata_buf.  With a non-NULL ctx, if
__qcom_scm_pas_init_image() returns 0 with a non-zero res.result[0],
mdata_buf is saved into ctx->ptr instead of being freed:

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

Back in qcom_pas_init_image(), qcom_pas_metadata_release(ctx) only runs
when !ret, so a non-zero res.result[0] skips releasing ctx->ptr:

drivers/firmware/qcom/qcom_pas.c:qcom_pas_init_image() {
    ...
	ret =3D ops_ptr->init_image(ops_ptr->dev, pas_id, metadata, size, ctx);
	if (!ret && ctx && !ctx->keep_mdt_buf)
		qcom_pas_metadata_release(ctx);

	return ret;
}

Because ath12k_ahb_power_up() returns on error without calling
qcom_pas_metadata_release(&ctx), the stack-local ctx goes out of scope
and mdata_buf is permanently leaked.  ath12k_ahb_load_auth_shared_fw()
has the same issue.

Checking res.result[0] before retaining mdata_buf in
qcom_scm_pas_init_image() (and the same pattern in
qcom_scm_pas_prep_and_init_image() on the TZMem path) would avoid the
leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D7
