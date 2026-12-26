Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7265F606A333
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duE8zCry
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B17AA10E2FA;
	Sat, 26 Dec 2026 11:48:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86B6310E30D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 060E360F99;
 Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285701;
 b=d4Z+knGlfr1Lu1F29ZiUm0JWj340zmnhpjP795+5SE6htA6eda+IKeos0WPAZXd0B4/0
 piMJTSiXKV4L8TWo0A8o3pB29j4yys57TPAqclIMPRpwpDeXekMebQYpz223NDaVfF3WZ
 854znZSRvoZ6J2XB+3Zl6RIM55PvSsNB+x8vUngAN/wFXpbJg9UIkTMOonQXDcPO2fPnh
 0pn8ERXxyWVGpDOJgB5Uj4lJgrDx1imCYMqHfJDxoKvlpQhCb6v5m7iU0rzm96yDNTuwL
 6r+3jCpEeimKWpNfBbNTzsssa2Rdf/yoeouFSZJUWhgkB0eglCcNKcS9scGqlmkTweg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285701;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=AlYVOYeZYiDlbbc/2jGjhm1mYI8/ByQHAiBLnJaULoA=;
 b=ETJHsk6UUFdaWkOq/x/vEbgf3l1L6Zri5JJozZZJvjKwZeWBrMB2xMA1JUMNb21D25IM
 nyt+/a81ru4lvqKKOZoiS83+wb/FeXTA7eydEPeTYrM3qEgMWHrsD2Gcw6VGW28GgIOMA
 JIw34cIEftkZX4yVAWtVXpWmqbqu4S08u3mB/1auNnR7tcjPfvu25DdbEMHbgzfFzjj+g
 OmZmekBCoAFdfktkBDDbkGlGolcy0kTQgtK+Z2zCcPSbLCxrdzfRJswaupXetmfycsH8a
 lQhZoBiA9QJzQE1X2W9QLBMoiKtp4VG3o29N68hJzRM4d20A4T7rUkotM7IG49wdB+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 454811F000D9;
 Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285701;
 bh=AlYVOYeZYiDlbbc/2jGjhm1mYI8/ByQHAiBLnJaULoA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=duE8zCry4c8vqQrKvYI1qJzmn7AYLPSdMci82/BqM4gGrvLrIq5Q4RMvhfkXZC0vA
 lr8GiUA+ULDv5h4Ahwj5fKLEQDFQFE0w/CYw3z/UAGm/hrrxtiEDCY37nkNBenIxOq
 gTwFyP0x4dF6ZMr2PTFlmgTEWcbQe0QRV4u7//p58vOkFJi6Rl580/A2yB2EkCbJxD
 bCoxxTYoquJa0TLSJPqhx5fd912J1BE2gVnvFuwf351pOj1uWy3IJ323/tQd7NJGTC
 t/llGTr8xtXnJFxZd2nFTk9KPcArpGfYb1BMRFrIVOum698quZQ0im6dH83y56BPWz
 fUxLSIBdLKp+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C6D9757BF4;
 Sat, 26 Dec 2026 11:48:20 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/exynos: fimd: Fix remove ordering and DPI bind
 error handling
Date: Sat, 26 Dec 2026 11:48:19 +0000
Message-Id: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2ialFlr4FcOij6nWpKAtGAzh3
 x3FzU1O7muDgjligb7aIOMrljiNBPWpAncz4xVZ9MQguGhrIVrmc2K4vsepsBCTJ1mxMKe5xtC
 hbToL1H1k/BlUvQwHl8Xe0c3fsX8i43Ohw/mIgTUFmZtSinNfcSesU6hU0EbSc+Nbb87KcKmJA
 irvpUUhYdj3Dxj2ZLPFAAAA
X-Change-ID: 20261226-drm-exynos-fimd-fixes-c808ef9eb59b
To: sw0312.kim@samsung.com, krzk@kernel.org, simona@ffwll.ch, 
 airlied@gmail.com, inki.dae@samsung.com, alim.akhtar@samsung.com
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285699; l=980;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Qph1p+iaUN4ytSViRbC+wrne+ow3Rc+4C3SqfvmuP7E=;
 b=dJmG45M74Z01S/kVCsw5eiSBHMrbZ9H9ACMwmwuKSzqcMuK1QQ2v3tOkpulbBA7uZjwMYlEAH
 DK+xbpLq8iVAvsbV8fw/D2HXI5+kzWrTo78bgj/dIaFop8XT3KcsnIp
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small generic fixes in exynos_drm_fimd.c, mirroring the companion
Exynos7 DECON fixes submitted separately:

1. Call component_del() before pm_runtime_disable() in fimd_remove().
2. Propagate exynos_dpi_bind() errors from fimd_bind() without
   prematurely calling exynos_dpi_remove() (preserving the probe-owned
   ctx->panel reference).

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).
- Not runtime unbind or error-injection tested.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      drm/exynos: fimd: Fix teardown ordering in fimd_remove()
      drm/exynos: fimd: Check exynos_dpi_bind() return value

 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-fimd-fixes-c808ef9eb59b

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


