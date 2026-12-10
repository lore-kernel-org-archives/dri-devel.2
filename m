Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7642606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cM5D8XYa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3976410EDBA;
	Thu, 10 Dec 2026 19:27:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 082DF10EDB1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6DFE41153;
 Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F53C1F0092B;
 Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930810;
 bh=NM+MQtTZp+sjKLL/9rhN4Uhr8SnyIi8wY6551C52FC0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cM5D8XYatOK8Q5Vcy9cBwvwkmxmYRuGjl4g4d85FkYt/eRKu82cKA5d81ZXHc8vzp
 TnHOAE3W6zOiEWC+sCR10dvVHPdeW+jz/fgnsnVGGBw10qz6Ft9KWJSGvusxTq9iGA
 IUCWhY4Gf37LjxtoNyMNIsIMKLZf71240SrkCM4x6NtA73QQjVN0PSM/OBskiKhIrL
 Rf9b0N8+2IyqqH0XZJoJu7pxC49x1nLd6WI3VbGqScLPkCJvTcK9ln06Om+DJ2p8k9
 /87TlCoLNXwTDsfzwylDB3x0CVAqikfWUMT5KHhc023CweQtTB7E8/Xlxud2K18nNW
 /mVjoCBd2qn0Q==
Message-ID: <sashiko-outbox-261922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] media: venus: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-6-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-6-mukesh.ojha@oss.qualcomm.com>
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
- [Medium] firmware: qcom: PAS metadata leak on res.result[0] error via
  venus_load_fw()
--

commit 1915f02748ccdf65650074fbaee08a9e78710c59
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

media: venus: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_=
prepare_and_auth_reset()

This commit embeds a struct qcom_pas_context in struct video_firmware and
switches the TrustZone firmware loading and boot paths in venus_load_fw()
and venus_boot() from qcom_mdt_load() and qcom_pas_auth_and_reset() to
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index bf830d7d06cf9..5547a342d2c7c 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -116,21 +116,22 @@ static int venus_load_fw(struct venus_core *core, c=
onst char *fwname,
>  		goto err_release_fw;
>  	}
> =20
> -	mem_va =3D memremap(*mem_phys, *mem_size, MEMREMAP_WC);
> -	if (!mem_va) {
> -		dev_err(dev, "unable to map memory region %pa size %#zx\n", mem_phys, =
*mem_size);
> -		ret =3D -ENOMEM;
> -		goto err_release_fw;
> -	}
> -
> -	if (core->use_tz)
> -		ret =3D qcom_mdt_load(dev, mdt, fwname, VENUS_PAS_ID,
> -				    mem_va, *mem_phys, *mem_size, NULL);
> -	else
> +	if (core->use_tz) {
> +		qcom_pas_context_init(&core->fw.pas_ctx, dev, VENUS_PAS_ID,
> +				      *mem_phys, *mem_size);
> +		ret =3D qcom_mdt_pas_load(&core->fw.pas_ctx, mdt, fwname, NULL);
> +	} else {

[Severity: Medium]
Can this leak the PAS metadata buffer when TrustZone returns a non-zero
res.result[0]?

Previously qcom_mdt_load() passed a NULL ctx, so qcom_scm_pas_init_image()
always freed mdata_buf.  With qcom_mdt_pas_load(), venus_load_fw() passes
a non-NULL ctx with keep_mdt_buf false into qcom_pas_init_image() ->
qcom_scm_pas_init_image():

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

When __qcom_scm_pas_init_image() returns 0 with a non-zero res.result[0],
qcom_scm_pas_init_image() stores mdata_buf in ctx->ptr instead of freeing
it, and qcom_scm_pas_prep_and_init_image() has the same issue on the
use_tzmem path via no_free_ptr(mdata_buf).

qcom_pas_init_image() then checks if (!ret && ctx && !ctx->keep_mdt_buf)
and skips qcom_pas_metadata_release(ctx) because ret is non-zero, leaving
mdata_buf leaked.

During error recovery, venus_sys_error_handler() retries venus_boot()
every 10 ms on failure, and each retry zeroes core->fw.pas_ctx via
qcom_pas_context_init(), leaking another coherent DMA (or TZMem) buffer.

Checking both ret and res.result[0] before keeping mdata_buf in
qcom_scm_pas_init_image() and qcom_scm_pas_prep_and_init_image() would
prevent the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D5
