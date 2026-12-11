Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39778606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QId5gkNK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BF2F10E9C5;
	Fri, 11 Dec 2026 16:00:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87ABE10E9C5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:00:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9CB442E4D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA41B1F01563;
 Fri, 11 Dec 2026 16:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797004834;
 bh=Yk4v6cS29txQOL5IbcqVjroU2Tu9hjVhzPQWt8/j0EM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QId5gkNK1bvYx0t2Y5rqJb9us9WI/oBnE/C2w0ZD12968wisNzJe2yUoYh9j5ffel
 YCANOhMUywfDIGOFsSPq1pGdYQWfhL7C8YbOMqRlQJL+fphZCP5NAHtRCbTOep5l2g
 KlXKoAg8CCkqWqVCwX4w4ylaDw/n0BLxvQIngiKyl/uoTXhTBaINK9obY/LFXwpNrr
 PHNT85xmcI0myz4GNTW67doxNAL5WDAuhkoIFM2OcCyNFgcHlqmiP8yAOGKc4TF1vv
 hhzWqMGqxXVceYjoFeUbvptLWVA8EM2uXTsfeZzzcN98XSkhLBYOHzetudnByikMay
 JF5MtCDfpn7ow==
Message-ID: <sashiko-outbox-263894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 02/30] drm/atomic_sro: Create kernel parameter to
 force or disable readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-2-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-2-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:00:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/atomic_sro: commit message contradicts cumulative
  atomic_readout modes
- [Low] Documentation: drm.atomic_readout=3D placed out of alphabetical
  order
- [Low] drm: atomic_readout parameter accepts out-of-range values
--

commit 4dc5fb440aacab585761377366827155951a63f3
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Create kernel parameter to force or disable readout

This commit adds the drm.atomic_readout module parameter, documents it in
kernel-parameters.txt, and exports drm_atomic_sro_status along with
drm_atomic_sro_device_can_readout().

> Add a module parameter to control the readout behavior: it can be
> disabled entirely, or the checks for missing compare or readout hooks
> can be skipped independently.

[Severity: Low]
Is this description accurate about skipping the checks independently?

Both kernel-parameters.txt and MODULE_PARM_DESC(atomic_readout) define a
cumulative 0..3 range where 2 skips missing comparison hooks and 3 skips
both missing readout and comparison hooks, with no setting to skip only
missing readout hooks.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 62868c7461439..1a62d258da01a 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -1380,6 +1380,18 @@ Kernel parameters
>  			data set with no connector name will be used for
>  			any connectors not explicitly specified.
> =20
> +	drm.atomic_readout=3D	[DRM]

[Severity: Low]
Should drm.atomic_readout=3D be placed before drm.edid_firmware=3D to keep
kernel-parameters.txt in alphabetical order as described in
Documentation/admin-guide/kernel-parameters.rst?

[ ... ]

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index dc9e1cbfe0d81..dab47fef6672e 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
> @@ -14,6 +14,37 @@
>  #include "drm_internal.h"
>  #include "drm_crtc_internal.h"
> =20
> +unsigned int drm_atomic_sro_status =3D DRM_ATOMIC_SRO_ENABLED;
> +EXPORT_SYMBOL(drm_atomic_sro_status);
> +
> +module_param_named_unsafe(atomic_readout, drm_atomic_sro_status, uint, 0=
400);
> +MODULE_PARM_DESC(atomic_readout,
> +		 "Enable Hardware State Readout (0 =3D disabled, 1 =3D enabled, 2 =3D =
ignore missing compares, 3 =3D ignore missing readouts and compares, defaul=
t =3D 1)");

[Severity: Low]
Can drm.atomic_readout accept out-of-range values (>=3D 4) here?

Because module_param_named_unsafe() uses param_ops_uint without bounds
checking, values outside enum drm_atomic_sro_status_values (0..3) are
silently accepted instead of returning -EINVAL.

Consumers then disagree on values >=3D 4: commit "drm/atomic_sro: Add atomic
state readout infrastructure" checks with =3D=3D (requiring all hooks), whi=
le
commit "drm/bridge: Handle bridges with hardware state readout" uses >=3D in
drm_bridge_attach() (skipping missing readout and compare hooks).

Using module_param_cb_unsafe() with a setter calling
param_set_uint_minmax() would reject invalid values at parse time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D2
