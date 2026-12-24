Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2737D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJmFeFD2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F24210EB95;
	Thu, 24 Dec 2026 01:51:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD63010EB95
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95A0C41122;
 Thu, 24 Dec 2026 01:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635961F000D9;
 Thu, 24 Dec 2026 01:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798077110;
 bh=LHHcNSxr9UtvgYG1sUnqvO7MMMFgjl+1nHVhM3WRFSs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fJmFeFD2WkLTZPL3K1sY8m4cp5jRjN19dWDnRMFppACndqXgUAiEu+iL2AWQ0PPQ/
 /H7VIKEr7771Lny3V8VK7o3cPZnRofspJGvnoHDE8Ip8x5C/UQOxhFQ2Ci4MKrHLge
 zm70vn1kFbQIeP9hAV5wxQdBP13Hg7cA5PqL+8qoyz9zOk7ThuqwhcLKiu/xZUfYP9
 BdCog5dk5/H9s+au73Sr/3+y36NE14oeLeoNzm/LDJVNWJNAue1xXgJpkyZvYQ4wo6
 9BNwwQsJ5wiL0wqZ8d8K7bucAG/Z1yrBMVyLH5q5z3pU+GM/t1iUoRQJ1sBxdBlFgR
 H4P/pZWw2rTQA==
Message-ID: <sashiko-outbox-286741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/nouveau/gsp/r535: validate ACPI backlight DSM
 return type and bounds
To: "Tristan Madani" <tristmd@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261224014221.2569290-1-tristmd@gmail.com>
References: <20261024205749.4045480-1-tristmd@gmail.com>
 <20261224014221.2569290-1-tristmd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:51:49 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: r535_disp_oneinit() sets status=3D0 after ACPI
  validation break
--

commit 506bd51312449334aad15a4c296c0e393547f9cc
Author: Tristan Madani <tristan@talencesecurity.com>

drm/nouveau/gsp/r535: validate ACPI backlight DSM return type and bounds

This patch checks that the ACPI backlight _DSM returns a package of integers
and verifies backLightData bounds before copying each element in
r535_disp_oneinit().

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/dri=
vers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> index f5f22173fc2c1..1dec4aaebbb69 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> @@ -1556,22 +1556,30 @@ r535_disp_oneinit(struct nvkm_disp *disp)
>  								0x00000102, 0x14, &argv4);
>  					if (!obj) {
>  						acpi_handle_info(handle, "failed to evaluate _DSM\n");
> -					} else {
> +					} else if (obj->type =3D=3D ACPI_TYPE_PACKAGE) {
>  						for (int i =3D 0; i < obj->package.count; i++) {
>  							union acpi_object *elt =3D &obj->package.elements[i];
>  							u32 size;
> =20
> +							if (elt->type !=3D ACPI_TYPE_INTEGER)
> +								break;
> +
>  							if (elt->integer.value & ~0xffffffffULL)
>  								size =3D 8;
>  							else
>  								size =3D 4;
> =20
> +							if (ctrl->backLightDataSize + size > sizeof(ctrl->backLightData))
> +								break;
> +
>  							memcpy(&ctrl->backLightData[ctrl->backLightDataSize], &elt->integ=
er.value, size);
>  							ctrl->backLightDataSize +=3D size;
>  						}
> =20
>  						ctrl->status =3D 0;

[Severity: Medium]
Does breaking out of this loop on a non-integer element or a size overflow
still fall through and set ctrl->status =3D 0?

When the loop aborts early (or the package is empty), nvkm_gsp_rm_ctrl_wr()
sends empty or truncated backLightData to GSP RM marked as NV_OK instead of
the initial 0x56 (NV_ERR_NOT_SUPPORTED).  If GSP RM rejects that payload,
nvkm_gsp_rm_ctrl_wr() returns an error and fails display initialization.

Similar to r535_gsp_acpi_dod() in nvkm/subdev/gsp/rm/r535/gsp.c, resetting
ctrl->backLightDataSize to 0 and leaving ctrl->status at 0x56 on validation
failure would avoid sending partial data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224014221.2569=
290-1-tristmd@gmail.com?part=3D1
