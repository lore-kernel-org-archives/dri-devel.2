Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F5606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mf+/XkfN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D80E410E373;
	Sun,  6 Dec 2026 14:57:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 328BB10E373
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 14:57:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 79744609DC;
 Sun,  6 Dec 2026 14:57:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FBC11F0093B;
 Sun,  6 Dec 2026 14:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796569069;
 bh=QZKPdHjiKgPX1ebf+KdRC1VIdUho2eax6Em9cqFbzqk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mf+/XkfNGE2Y/TWFbjJVzklvnw6+9iOs1+haMZdOmaVwE5j31jTTgnrSWuFYY4c0H
 mVJ0B7KuY4AIhyYbLxyhQp1kmsHSix52tSJRLsEnHHj+3PfZRrOZ+E61lJ0jI8VpyW
 ztHl6lSswQ8Im7pZoWFhkTAXLObtHVxOvRSUs3fIvLMrzggJwcu7Xjwm8xSsNO7a4H
 n6/OZ9F3zAw3lBnwfpLdkegShGhBaxIW2W2aGKvNxrgwf8OUEFG8XNtJ5rSJinCG8E
 +wj9OXfkwE3C5eEIq4PNoquX6VOmmwalTRB2fR5eO40AXcao2nC/WiCHvC5mw8L6tK
 65TmzljsF83CA==
Message-ID: <sashiko-outbox-252496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] drm/nouveau/therm: guard fanboost against PMU
 control and split gv100_therm
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:57:48 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau/therm: gv100_therm_new() placed in gp100.c with dead
  GSP check
--

commit 90f846cf1c9f849ce9e538a349a6d11abce936b8
Author: Jakub Ludera <jakub_ludera@tuta.io>

drm/nouveau/therm: guard fanboost against PMU control and split gv100_therm

This commit skips fanboost fan speed updates when PMU firmware controls the
fan, and splits out gv100_therm_new() for Volta and Turing chipsets.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c b/drivers/=
gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> index 5392833d36148..25de5889119e7 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> @@ -50,6 +50,22 @@ gp100_therm =3D {
>  	.program_alarms =3D nvkm_therm_program_alarms_polling,
>  };
> =20
> +static const struct nvkm_therm_func
> +gv100_therm =3D {
> +	.temp_get =3D gp100_temp_get,
> +	.program_alarms =3D nvkm_therm_program_alarms_polling,
> +};
> +
> +int
> +gv100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type, =
int inst,
> +		struct nvkm_therm **ptherm)
> +{
> +	if (nvkm_gsp_rm(device->gsp))
> +		return -ENODEV;
> +
> +	return nvkm_therm_new_(&gv100_therm, device, type, inst, ptherm);
> +}
> +
>  int
>  gp100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type, =
int inst,
>  		struct nvkm_therm **ptherm)

[Severity: Low]
Should gv100_therm and gv100_therm_new() live in a dedicated gv100.c file
instead of gp100.c?

Across NVKM, chipset constructors live in their own matching files, and
keeping gv100_therm here couples future Volta and Turing work to gp100.c.
Exporting gp100_temp_get() in priv.h and placing gv100_therm_new() in
gv100.c would match the rest of nvkm/subdev/therm/.

Also, now that Volta and Turing use gv100_therm_new(), only Pascal chipsets
(GP100-GP108) call gp100_therm_new().  None of those instantiate a GSP subd=
ev,
so the nvkm_gsp_rm(device->gsp) check remaining in gp100_therm_new() is now
dead code and can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp100-=
hwmon-pwm-v2-0-701cd99b3585@tuta.io?part=3D1
