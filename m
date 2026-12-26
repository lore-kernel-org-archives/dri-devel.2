Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FECD606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My5RYji9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D5910E322;
	Sat, 26 Dec 2026 11:55:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C99E10E32A
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:55:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3E4160D90;
 Sat, 26 Dec 2026 11:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898251F000DA;
 Sat, 26 Dec 2026 11:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286109;
 bh=NKuFjAL2qxEfYTJFOekaZjbKcq/KSenhRtQTOsJkHy8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=My5RYji9k+twauZ5rfi9l0+RyyAGbRbkxYOZv+YnG9q8XKDmUAeRaOf+0b1x8Sb4z
 gfapbz3uQL4w5o8uYvf0hRaxd4gjFPdI3BiDBgpGAQ14oNoKzQuFnetEOk+tGogC3J
 ddtfZOoMTvNqSBa3Cw0NLCmOwQOMgosNGd8yG+eieK74Ar87DvZ4a2ywwFGyexa/dS
 MjdaafLmeC1MW7nr9BHVisMUrGdplZx3Q3RDp9aF4/55XMovuH+wGGbbhaXPirXV1m
 F5M3qcuCogiIeYEXOGV2fJGEsV4IdTyeRhWYaE2LGoFEmC3ui76JPrbmaFg/r9gxni
 XZOttqFFUf/mg==
Message-ID: <sashiko-outbox-288871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/exynos: dpi: Fix OF node refcount leak for
 panel_node
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-dpi-lifecycle-v1-1-caa6323f5202@gmail.com>
References: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
 <20261226-drm-exynos-dpi-lifecycle-v1-1-caa6323f5202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:55:09 +0000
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
- [Low] drm/exynos: missing Fixes trailer for panel_node refcount leak
  fix
--

commit 916ca44104ca7fb1f7a2bb34ecf54699e547d43d
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: dpi: Fix OF node refcount leak for panel_node
>
> exynos_dpi_parse_dt() acquires a reference to ctx->panel_node via
> of_graph_get_remote_node(), but exynos_dpi_probe() never drops it on
> any path: parse errors (-ENOMEM or of_get_videomode() failure),
> of_drm_find_panel() errors (including -EPROBE_DEFER), display-timings
> with a remote panel node, or normal probe success.
>
> ctx->panel_node is never used after of_drm_find_panel(). Call
> of_node_put(ctx->panel_node) on the parse-error path and immediately
> after of_drm_find_panel(), clearing the pointer to NULL.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This looks like a bug fix for the panel_node reference count leak
introduced when parallel output support was added.  Should this include:

Fixes: 14b6873a0198 ("drm/exynos: restore parallel output interface support=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-dpi-lifecycle-v1-0-caa6323f5202@gmail.com?part=3D1
