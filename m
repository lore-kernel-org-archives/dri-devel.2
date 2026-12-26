Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCFA606A32A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JynVKda2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA5A710E30D;
	Sat, 26 Dec 2026 11:48:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36B9210E307
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 203C642E47;
 Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285702;
 b=nt9pG0QwwZmSC8k3AYwl9ogdfhFHZCDNFX8F4ylGzRamXdwvk8qWvJSMjFuelU/FMNSj
 tuAsAZhngtWnQuaa/ns3mi/Fz1cfCXHHMsOM1CkifUxuUIp9QUCk7LYoDfnYH4aMbTdbl
 au7maKy+RJh13DOwJUGiVUVMyxF/w4q43kB+8lkQs4rovGCHFCNMNp3rLXtCUngedZblJ
 bOd4wWlejdRzV0VaimKsLV/dSVwBJlFO8jE28gAkEVVcEajGG3tGT8ghoVg6uFa2XwzGH
 2+v39WxtC6JxjYQjPPL1yNuGJ1GGMqgYLP8e+jW8QK5NhvPTPc4pnzI7NW3rk+eIcWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285702;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xGIpUebGFHBYwivAYF4fcw1iqreqksyXp/fVyRAqt60=;
 b=FOYTL+3/7BknPaMhgVRn9D6B6EUvbryDS4KVYo5sQyfqHOtqvKMwwydWsIH9jIxkqVNc
 Ys7NdRjZBZg57NkkmbmGvOVLLwK33gG/t/gHymPrVcQ3Pd/vhXgiX81ykjpERynUUDza7
 1OnoQLH5xoXsvkT/FxZgfh22PyL0nn9IEzg/KndhfSAYYfP3Im5jDRIqMg56gRPhIV4Xq
 bPaKunW/Azth8ww9WY2A57P6Fc9mRtnPXQfeMWm+e5xor8XdhsWg5BIQGh9VOCwhtifc0
 OGoKEdmt3/ZP/veJ5fW95fG2qyyHqqbZmFtP/Go8ZH7rO/ykXZFIRjdl0M4QZF1NXsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 883791F000DA;
 Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285702;
 bh=xGIpUebGFHBYwivAYF4fcw1iqreqksyXp/fVyRAqt60=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=JynVKda2m/6XtBMmQ+7CVviD/qfWL0U6su71NYbFl8KGdtsP0Q+hi9HoT44tLq8Qn
 ZZaU3N2/qtY2eTRfz3t4AW1a9C4yXZd/3AiXvynk3IOjnEGW3roMsYRG4FzV1lL3st
 2gXqwYFdR8gzBaAIgV1qPrTkgM/76D0PdBDSFaTsJbO45QuA6IJ51zn54+3MUFVLBD
 b52reFOqKBxVRcgnXcH6RNR1R/MFFJqLtip+jYmk5h6TNKFIR4AAaQZLnqdOy4z93b
 /KR7j2Rsk2JtQD4YdG46Munevm7S+7TrK7Gt7ku78aYg3b4hl/gPNuEdh2O2xVqwzi
 tIf9rZEYtrOaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1493657C29;
 Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:20 +0000
Subject: [PATCH 1/2] drm/exynos: fimd: Fix teardown ordering in fimd_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-fimd-fixes-v1-1-0926487bf05e@gmail.com>
References: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
In-Reply-To: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, simona@ffwll.ch, 
 airlied@gmail.com, inki.dae@samsung.com, alim.akhtar@samsung.com
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285699; l=1236;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=LMVGyQraX3+4O3C5f5Vu/JaBPfkalL6wLTTz3txWnBk=;
 b=V+O8XDwnZ4YvX7mzuY/c6TnTKWkc4sylbziaIBA2OEur7CljllGqYJYyy0diHAt1FsxrCk/Gt
 N8etUnBF13UCYL9vGXYBS66oXH/3IvzE7AU5osPjr/dSQVcqCvr/Ju/
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Content-Transfer-Encoding: 7bit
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

From: Jiang Tianyou <jiangtianyou189@gmail.com>

fimd_remove() calls pm_runtime_disable() before component_del(), which
fails to invert fimd_probe() (pm_runtime_enable() followed by
component_add()).

component_del() invokes exynos_drm_unbind() ->
drm_atomic_helper_shutdown() -> fimd_atomic_disable(), which calls
pm_runtime_put_sync() (and fimd_dp_clock_enable() may call
pm_runtime_resume_and_get()/pm_runtime_put()). Running those after
pm_runtime_disable() leaves runtime PM and clocks inconsistent on
removal.

Call component_del() before pm_runtime_disable().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 60af868..1b05dc3 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1292,9 +1292,9 @@ err_disable_pm_runtime:
 
 static void fimd_remove(struct platform_device *pdev)
 {
-	pm_runtime_disable(&pdev->dev);
-
 	component_del(&pdev->dev, &fimd_component_ops);
+
+	pm_runtime_disable(&pdev->dev);
 }
 
 static int exynos_fimd_suspend(struct device *dev)

-- 
2.98.0


