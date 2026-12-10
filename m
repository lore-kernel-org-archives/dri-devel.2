Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DCD606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guVxJg8f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C629B10EDB1;
	Thu, 10 Dec 2026 19:26:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01D7110E1C1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 784BB60627;
 Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1275C1F00936;
 Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930810;
 bh=vYo5+NOYptCe4o4cqL17rNjrchutcAU3z0RjltU403Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=guVxJg8flNel5mgozmW26Bx2RWu0lzeVtKty61V+KhdtQlZEklBZwmYcw/2HtzEsG
 sKCSlKOU9mOaM++/ILEuAh/tVxmK1nIM64+vyOqrXFzF40D6fyQk2060CPyXGdqx8C
 wjAOeWcd5XZKuAmj9FsksuC9WdZ18oMRw2cj0qrmPH2QRw/oi9gRTaPleSsCXkYAzt
 D3Z6CSjxblFzaxMuv4EUP6SQLqGzPB3SiwcojVSLzCautC1muLb0Kdg1jMQThz5kQJ
 2ePScFj0WSW+T2GXgcLIqchzWcZNwAu8TbSxYp2M4gE+hSbGxbEdYNaA8v0hyPlJmJ
 5rKTzDh/g+rDw==
Message-ID: <sashiko-outbox-261921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: iris: DMA metadata leak via qcom_mdt_pas_load() on TZ
  init error
- [Low] media: iris: stale qcom_mdt_load() comments in
  iris_detect_firmware()
--

commit b026380e4614e1b4f83782e22301d9ae4d298649
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

media: iris: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_p=
repare_and_auth_reset()

This commit embeds a struct qcom_pas_context in struct iris_core and
migrates iris firmware loading and authentication from qcom_mdt_load()
and qcom_pas_auth_and_reset() to qcom_mdt_pas_load() and
qcom_pas_prepare_and_auth_reset().

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 16e19c65c7ba0..b0f07a9e5a054 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *c=
ore)
>  		goto err_release_fw;
>  	}
> =20
> +	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
> +			      res_size);
> +
>  	mem_virt =3D memremap(mem_phys, res_size, MEMREMAP_WC);
>  	if (!mem_virt) {
>  		ret =3D -ENOMEM;
> @@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *c=
ore)
> =20
>  	memset(mem_virt, 0, res_size);
> =20
> -	ret =3D qcom_mdt_load(dev, firmware, fw_name,
> -			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
> -
> +	ret =3D qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);

[Severity: Medium]
Can this leak the coherent DMA metadata buffer when TrustZone rejects
metadata initialization?

Before this change, qcom_mdt_load() passed a NULL context, so
qcom_scm_pas_init_image() always freed mdata_buf.  With a non-NULL
core->pas_ctx, if the SMC call returns 0 and res.result[0] is non-zero,
mdata_buf is saved in ctx->ptr instead of being freed:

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

qcom_pas_init_image() only calls qcom_pas_metadata_release(ctx) when
!ret, so a non-zero res.result[0] leaves ctx->ptr unreleased
(qcom_scm_pas_prep_and_init_image() has the same bug on the tzmem
path).

iris_load_fw_to_memory() returns without releasing core->pas_ctx, and
the next load attempt from iris_open() -> iris_core_init() zeroes
core->pas_ctx in qcom_pas_context_init(), permanently leaking the DMA
buffer.

Folding res.result[0] into ret before deciding whether to free mdata_buf
in qcom_scm_pas_init_image() and qcom_scm_pas_prep_and_init_image()
would avoid the leak.

>  	if (!ret)
>  		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);

[Severity: Low]
As reported by Konrad Dybcio on v1 [1], the comment block above
iris_detect_firmware() still refers to qcom_mdt_load() in two places
even though this patch replaces the only call in iris_firmware.c with
qcom_mdt_pas_load().

[1] https://lore.kernel.org/r/ce3f58f7-f500-49f8-89cd-611d8e1ac6ac@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D4
