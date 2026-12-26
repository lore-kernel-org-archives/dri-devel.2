Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D166E606A31F
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHwBZXBN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F28610E2DC;
	Sat, 26 Dec 2026 11:48:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C775010E0EE
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E6A642B89;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285682;
 b=aPoZiYObUJC912LoTUK1dL4RrLu0J+NsshnJHJmHwaQPz9Lv8tfSvDM0rQ0+0cDUh7p1
 YX4Xk/3XIskPVGGmlqUNyg1yB4ZrOSDYzO1Z0VzBQXd3S5ZPfRw3UiKRtw5DO00IGLCrt
 TiQxmue+1PAREGD/nZeqYmR2Vyhkmtwvr5XjXIJn44KeGHZSRJUTb/px3ubCE3vtTlmf8
 NSD68WhktUhL7MR7dwfwuOMtQBwDXCmGLRqJT9MJZOUn3qt9QV1exOQColD+d7B9+Qopr
 QQcBm2liqoD/XM+srFyJpwI0NwJWi0q/dckqeoSjJyVVzqHKY4MbAbCrg/HoIs5nytA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285682;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=lPU2QS3zGCZbS3LzojWyMKIpXVjojq7nGiwi1leqXy8=;
 b=mdU3EymGMq9BkG9gX6+/Tm1v2Sp1m1xXubbj8aBrWrPJ1nd1MLhBlo/0Eq5AkUepQcgw
 CM1iND/OM5DLB7va9K9h62CUQx9d/ZngfwBmvgkXGRhCX2lZ1/woVsVlbhdM1Vynu7ZKg
 SyfJUpqu8s8QOb8/CBTygFDwDeU2NnZYFlje8FvueLQZ4TYPJMlWJsNzg1+Yo7NzH+vP4
 Qa9T0YJDFbuWIG776aJSh0CfvOj7OPueVsp9sHD8dytke9eojMxCTkGzYAa+09o34XMWd
 Lt3Hhj+V4G+f0TxrP/WXz2BRMSVfISwMpbM3q2k3AtTSrrttiBkOLnwTwMcRRTVRIZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EC0EF1F000DA;
 Sat, 26 Dec 2026 11:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285682;
 bh=lPU2QS3zGCZbS3LzojWyMKIpXVjojq7nGiwi1leqXy8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=cHwBZXBN9Kx7K2N8ty9kLSGs4j6JR1PhfS32lZvyu7JgR5MDB8EBE7D29J7kBL8fr
 KWhye/db4FhZ8733Gz7tzi1A6hZzGaTSh6+70ZE2Rkqqv5QjQCntL+VqSJka557azH
 nPd62cZOJLx7sn4XmrmRPVZhkoD6pH+4WAZsGOaDGCCZEO0bpDXX4/ZRcERzIVyhYZ
 YEh1PqmZFM1MfIN+muIxnosuurjD5L4ztCHnO8wqaWfG1bt2IDXKPsTBrkW/ocG7D3
 GthK7g+3lQR+YL4Eem/YSEL9ysrte6/il7F7FRUKcukyyMxKgDtj0WNZdfJa06FnAA
 zxiwQ0wf3ho6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 783DF57C11;
 Sat, 26 Dec 2026 11:48:01 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/3] drm/exynos: Fix decon7 teardown and bind error
 handling
Date: Sat, 26 Dec 2026 11:47:59 +0000
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw7CIBREf6W5a0laQCD9FdMFj4tiUlCgpqbpv
 4vW5cnMmdmgYA5YYOw2yPgKJaTYYDh1YG86XpEE1xhoT8VAqSAuzwTXd0yFOLQpSuLDioVw5pk
 UymhmFTT7kfEXNPkyHVwWc0dbv3P/Rsbn0i7rUQOjCxKb5jnUsestNVailF5p3r7PTjjNpO65a
 uRROscNUg7Tvn8A3EfcU8cAAAA=
X-Change-ID: 20261226-drm-exynos-decon7-fixes-43f3768ba3c8
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1405;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Y0AOhbCFcGNx7WvQ4yw+p9oRUasy8itca4C5HW5KzAs=;
 b=/8BhPgfXrVrWtzouFeoqcjj2HF82CNBtfJr/UdNdv+WUYczW4yoLPBdZsR3u+PI0QxyW6GTl4
 LMsCD6fG/NDBDyqhZD2fCurHIxeM7xNN7xulXXY6eSfb4URAyDqOHW5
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

This small 3-patch series fixes generic teardown ordering and bind error
handling bugs in the Exynos7 DECON and DPI DRM drivers:

1. Reorder decon_remove() and decon_probe() error teardown so
   component_del() runs first and the IRQ is freed via devm_free_irq()
   before disabling runtime PM and calling iounmap(ctx->regs).
2. Check exynos_dpi_bind() return value and call decon_ctx_remove(ctx)
   consistently on decon_bind() failure paths.
3. Call drm_encoder_cleanup() in exynos_dpi_bind() if
   exynos_drm_set_possible_crtcs() fails.

All patches are generic (no board-specific i80/TE/boot-fb changes).

Testing:
- Compile-tested on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).
- Not runtime unbind/error-injection tested.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      drm/exynos: decon7: Fix teardown ordering in decon_remove()
      drm/exynos: decon7: Check exynos_dpi_bind() return and fix cleanup
      drm/exynos: dpi: Clean up encoder on possible_crtcs failure

 drivers/gpu/drm/exynos/exynos7_drm_decon.c | 31 ++++++++++++++++++++++--------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  4 +++-
 2 files changed, 26 insertions(+), 9 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-decon7-fixes-43f3768ba3c8

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


