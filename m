Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9DE606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvrb5FkF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE91510E240;
	Sat, 26 Dec 2026 11:59:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D147B10E240
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:59:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1455360605;
 Sat, 26 Dec 2026 11:59:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA2D1F000D9;
 Sat, 26 Dec 2026 11:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286347;
 bh=RPyAom9S2ZrVm93xwCALbHUDJoZ22RYSkkA4yd5eJ5Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fvrb5FkFdHCdlpmwYNPefZhNvU3JlkIbmcxq2N1ofxBUzLPBWjfypTZHplexzlIVJ
 TNn7C9SBn6So0vFd6keyjWrmcBUwoirXZJFSJF+o5zgobCpcaTalmZhAfGvER61WZU
 8DT+A/Xnf7RQW18RCOzHpWBHSqKJfePFLx3cpevE1s3JbUqqGDa8eH9Q7TYO88olOs
 BwQHe3+rEISOKMDQecssZY93r04EI6uts0Cqn/Sa1p0bUMZ7HWA2RXkuVyFtn1Mn4s
 sCrZaZYz1ipbt1miMn5BgZhmlVGkxgCpSZKRbFj9RKsAaEU97dytRr8L9gHxN0utp0
 lAsCXZrIuThIw==
Message-ID: <sashiko-outbox-288883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/exynos: decon7: Check exynos_dpi_bind() return
 and fix cleanup
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-2-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
 <20261226-drm-exynos-decon7-fixes-v1-2-96addf831c89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:59:07 +0000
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
- [Low] drm/exynos: decon7: missing Fixes trailers for historical
  decon_bind() bugs
--

commit 8213bd918e57a4ce94efbe54c3bd6fb92f5c8f52
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: decon7: Check exynos_dpi_bind() return and fix cleanup
>
> decon_bind() ignores the return value of exynos_dpi_bind() and returns
> early without calling decon_ctx_remove(ctx) when exynos_plane_init()
> fails, unlike the exynos_drm_crtc_create() failure path immediately
> below.
>
> Propagate errors from exynos_dpi_bind() and call decon_ctx_remove(ctx)
> on both failure paths so driver context resources are cleaned up
> consistently.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes two bugs in decon_bind(): the ignored encoder bind return
value from the initial driver and the missing decon_ctx_remove() cleanup
on exynos_plane_init() failure.  Should this include Fixes trailers for
the introducing commits?

  Fixes: 96976c3d9aff ("drm/exynos: Add DECON driver")
  Fixes: 7ee14cdcbc4f ("drm/exynos: remove struct *_win_data abstraction on=
 planes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-decon7-fixes-v1-0-96addf831c89@gmail.com?part=3D2
