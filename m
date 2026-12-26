Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC892606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtZojDRD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3300C10E32A;
	Sat, 26 Dec 2026 11:56:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72CBD10E32A
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:56:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8890660605;
 Sat, 26 Dec 2026 11:56:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE131F000D9;
 Sat, 26 Dec 2026 11:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286203;
 bh=I9Z8nSLdZ/pJ8sCaCXT4SxalFgM3+YZ9uDzBTrrXlrc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mtZojDRDwnpGfHiW7vTG8L0SdZ2sUd/kuPdZXSkwTnVX+tpBX/yhh8johLa86orzl
 TmDyQpNX5GGB2oxEukkxDU/tvIGlYYLCBTs11OxagryohKE2AbNYDD60wjZFvAdf78
 cF5CCk9x/iXTNel7Mkvtg5vM7Hpk49+yUfJpswmXlqCV2vgBbonLMZRX8DvN1oN8/N
 7sqIthYeucZq/pdX3QHaV3R4r5SCM1zdWYj2zaqER6J7UlopIpI8BEkj7kwptTnicm
 +Y4RhVWzi1fH5HEQMR0bWK5KyjB00f4NrY7XiedHC6o3hhXcd4cAsV5KA0fa/APX3u
 ysxkrVHBWHikw==
Message-ID: <sashiko-outbox-288874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/exynos: dpi: Clean up encoder on possible_crtcs
 failure
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-3-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
 <20261226-drm-exynos-decon7-fixes-v1-3-96addf831c89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:56:42 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/exynos: missing Fixes trailer for exynos_dpi_bind() cleanup
  fix
--

commit 9b88fc54de97b1ab1cf3b5212af4df71c6cb7e62
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: dpi: Clean up encoder on possible_crtcs failure
>
> In exynos_dpi_bind(), if exynos_drm_set_possible_crtcs() fails after
> drm_encoder_init() succeeds, exynos_dpi_bind() returns the error
> without calling drm_encoder_cleanup(). If a caller ignores the return
> value (as fimd_bind() currently does), the encoder stays registered
> with possible_crtcs =3D=3D 0 and no connector until DRM teardown.
>
> Match the exynos_dpi_create_connector() error path immediately below by
> calling drm_encoder_cleanup(encoder) before returning.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes an error-path cleanup bug introduced when
exynos_drm_set_possible_crtcs() was moved after drm_encoder_init().
Should this include:

  Fixes: 1ca582f10e21 ("drm/exynos: use helper to set possible crtcs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-decon7-fixes-v1-0-96addf831c89@gmail.com?part=3D3
