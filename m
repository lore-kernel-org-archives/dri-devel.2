Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B20A606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfaNQXZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79E0410EE76;
	Fri, 11 Dec 2026 18:26:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3011710EE76
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:26:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C9915448B3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:26:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB1B1F01562;
 Fri, 11 Dec 2026 18:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797013566;
 bh=wQRthrHxd84LPT3ftB1uyMFWN+/knoBJLlSEMTN0VZs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GfaNQXZzk3WMJ+wDL2zjXoRqMnFtFneRySthhluThJPXSGPLIR8HJhAVmLghxbc4i
 veiVWpy9luOVGCID6nMyYbpn4PZfz4I9YfCFsi4bNDH6+a14ED6GUGslLSP+VB937Q
 vD5izcihWh7vbQYlEEHF+ZA48vHTMKn4wFiR/LO510dY6lA7Xs62xVyuXRXcWqR2k2
 epwwAZVLuG3Oj6YUDkPPkwH2jPWjdI4LrurV33Yfh8aliOspM7zUpmpfMZtPVuReeg
 2GpFZh83d59ZYpOyXOVGAcz2XeRVFpv7wonwsXWnCjybe0zje4jc9xb7jZ5Sy+0JB/
 DsOXCeo0kvmFw==
Message-ID: <sashiko-outbox-264286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/30] drm/atomic-helper: Document State Read-Out as
 a state initialization approach
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-13-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-13-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:26:04 +0000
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
- [Low] drm: public kernel-doc references static
  drm_mode_config_create_state()
--

commit 600d68f9886436db7056313061c8c07372a864e3
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic-helper: Document State Read-Out as a state initialization approa=
ch

This commit updates the "atomic state reset and initialization" kernel-doc
section to document State Read-Out alongside the reset approach and to
mention drm_mode_config_create_initial_state().

> diff --git a/drivers/gpu/drm/drm_atomic_state_helper.c b/drivers/gpu/drm/=
drm_atomic_state_helper.c
> index 267f443306295..c5bf70e6ad539 100644
> --- a/drivers/gpu/drm/drm_atomic_state_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_state_helper.c
> @@ -47,13 +47,21 @@
[ ... ]
> + * drm_mode_config_create_initial_state() combines both approaches: it t=
ries
> + * SRO first, and falls back to a hardware reset followed by
> + * drm_mode_config_create_state().

[Severity: Low]
Should this public kernel-doc reference drm_mode_config_create_state()?

drm_mode_config_create_state() is an undocumented static helper in
drivers/gpu/drm/drm_mode_config.c, and Documentation/gpu/drm-kms.rst only
includes exported symbols from that file.  Sphinx automarkup therefore
cannot resolve it, leaving a broken reference to an internal helper.

Describing the fallback in terms of drm_mode_config_funcs.hw_reset() and
the objects' atomic_create_state callbacks, matching the kernel-doc for
drm_mode_config_create_initial_state(), would avoid the broken reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D13
