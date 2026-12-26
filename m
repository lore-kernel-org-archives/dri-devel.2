Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2720C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2QPkxRL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 506CD10E314;
	Sat, 26 Dec 2026 11:54:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CECE910E314
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:54:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F5BE41637;
 Sat, 26 Dec 2026 11:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E671F000D9;
 Sat, 26 Dec 2026 11:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286088;
 bh=ycG+iLflaty43FmMGgJoAMN0Xs6pdv6t+s52+e6FkpQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S2QPkxRLoynsyV8IHTN1+p18m1fLo3eFpAUz+5ptPRQGppFNIkfLw9UwtxzCaTWrX
 wjIrBA9+TWV3o2g4s8cUgoNuWBheYAt1iAn0Dzgf6IAzEb8EuQu1SpIkw7o0ejos4z
 iewMF246KDDQ5IeNGA2wRvaAaOBXa5JTAuzd4GyqmUvQiSwJ/e2K5vFpV+k7O0de/T
 SUglEJ+pCLLA0hJ8mgbvFsKpe/a+3qoO7OKbdZV0ukLzJ1Fxn3+XFZsC9/GuAcjE51
 kgxISuppw/qljkI6C6wolxTpd659h1F1AR5j1i/BkfnPLdAV3YKaEDwHsPHe9cjBla
 HQ0ra+wPZasqA==
Message-ID: <sashiko-outbox-288869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/exynos: dpi: Tie panel reference lifetime to
 device probe
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-dpi-lifecycle-v1-2-caa6323f5202@gmail.com>
References: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
 <20261226-drm-exynos-dpi-lifecycle-v1-2-caa6323f5202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:54:48 +0000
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
- [Low] drm/exynos: dpi: missing Fixes trailer for panel reference
  lifetime fix
--

commit 38e086be2ddd5691e334f6e7809e969e5c8cf677
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: dpi: Tie panel reference lifetime to device probe
>
> exynos_dpi_probe() acquires a panel reference via of_drm_find_panel()
> (which calls drm_panel_get()), but releases it in exynos_dpi_remove(),
> which is called from fimd_unbind() and decon_unbind() rather than the
> platform driver's remove path.
>
> This lifetime mismatch causes two bugs:
> 1. If component_add() fails or the device is removed without binding,
>    exynos_dpi_remove() never runs and the panel reference leaks.
> 2. If the component unbinds and later rebinds while the device stays
>    probed, exynos_dpi_remove() drops the reference without clearing
>    ctx->panel, leaving a dangling pointer and causing a double-put on
>    the next unbind.
>
> Register a kCFI-safe devm action in exynos_dpi_probe() to release
> ctx->panel on device teardown (or probe failure) and drop the
> drm_panel_put() call from exynos_dpi_remove(). Include <linux/device.h>
> for devm_add_action_or_reset().
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes a panel reference lifetime bug introduced when
of_drm_find_panel() began returning a counted reference and
drm_panel_put() was added to exynos_dpi_remove().  Should this include:

  Fixes: b71a623598d3 ("drm/panel: of_drm_find_panel() return a counted ref=
erence")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-dpi-lifecycle-v1-0-caa6323f5202@gmail.com?part=3D2
