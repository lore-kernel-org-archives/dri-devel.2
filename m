Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF46A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ2373nK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C39110E19E;
	Sat,  2 Jan 2027 00:33:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45F7F10E19E
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:33:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4A5B43CF3;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798850018;
 b=HWJzy9HI7LsXFuXsou4K4Vf02ix0mTXghWjbUVMYvHZkjHf9Eh01WSTywRK4uo9oMztL
 sUWPuJtTGEXy0ROnXDQMiMpUqKA0gd1RR5ehyexFXqEwJh38Ip0EM1TjO384aD83ISb8S
 JYqFZEeIyYHVVMjSnndFCQT/Ppq3m5BjazXpLr2PX5sq/7ybGe6hf98k1zOR7YvS6VqHD
 5WmYf1aEbw+Y7laQH3snBMBiSVng8Eyv0kWnGpEOteUa6NWPWUoj3qRokSOIro8BLK7e1
 LSQodUK76FdZjScUEciQA6LeiM4MLs4vlfcCCEaq7qrgjp2Eh6J5ZNpFCMykHnABOsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798850018;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=/YG6S0JPC0n9v7DinhxHA/7FURtbZ0QUYGy0yJ1jd/E=;
 b=YN2NtTDutaAyzBDDxpenU4/E0PZzEqOaZWGnIoyhiQ1i9cDOi0gH09X5wqBczQ1SruIa
 /70Mk8Apam87wZG7IH4+mpcVe9v8Q1iXDLuL6KY/suUAM0PZOatcWZ5nCFYxopw9v3Qvm
 EgoC3NjSJqMu51xlgmruU8kMVfu73cvBVpypvcZ5cGuAutLd1cWfGmttbeks8JAGNVKwv
 DZdVLiMJDOfLij/nOHdaruh2biZ2MjksC4GSn4WPJ/4MHO2lTmLfg3qAjHrEbT9obym4H
 +mVfRLIAI+/Gg1xjLhYys+8l5H8Fhu1+JXYYEYCMR2dnb56hM2XPbU5MXQxtUwV/gJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4E2DF1F000D0;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798850018;
 bh=/YG6S0JPC0n9v7DinhxHA/7FURtbZ0QUYGy0yJ1jd/E=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=aJ2373nKPiSzLsYO1Z53vdOHlnzfs1VsKcFFYxNLQBbsjRLvPe7Sg9owMCPyiYzeD
 /EVLj98y1r/udAuRRv/z4z/s5s/elCuwE3WF9SM8ktSVZhtfe5rdqOmdNysBE4Ewwj
 /7jW4lWAzoZunqQU2DJggqLwmCO5fhnEKs3i4DmO2GSz2dBz9okp91+wa0X3/r50NR
 cTwNhMYdY5qTdYMcGuZyCLNWPhKjWFGapxIye22jHoz0JmcYEtR+BrrDYtm+Cp9BpU
 Bv8zzd8VyOSxPaNYf+U+j7a9EeuXbZOpGvcU3RhcSBcpZgwofKtACiro5JO2QzSPcF
 YvsRDqsYUSykQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D64BE5939C;
 Sat,  2 Jan 2027 00:33:37 +0000 (UTC)
From: Alex Novak via B4 Relay <devnull+alx.linux.dev.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/mediatek: mt8173: enable OVL SMI ID and RDMA
 direct-link ultra thresholds
Date: Sat, 02 Jan 2027 01:33:37 +0100
Message-Id: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE3SVqTiKmJBDUbir4NIxN0Vy
 2/x3gVCnkkgjy7wdLDwPAXoOALXV1NHyE0wGGWs0srguGXaJtiwLLjOglS1mbImTVztIFSLp5b
 P71iUv2WvB3Lbu4H7fgChHpREcwAAAA==
X-Change-ID: 20270102-mt8173-disp-qos-eaf807253cbc
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Alex Novak <alx.linux.dev@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850017; l=1535;
 i=alx.linux.dev@gmail.com; s=20261226; h=from:subject:message-id;
 bh=1hhXGvNf2x9BZ6VwIj/MFSE1R8A8PrRrnajHrz1pTWw=;
 b=lE4Fl7zK7ZVr9o/5Bm34BfW9h670+CzE2BbdrD89yuYkxNNxm0W69Kofw0DgLnHviGLiERVbv
 7z76zevCi9IAzPa9g7DvRpryM4CSU4d1hZsGMBgcuhY1ukhYJrbYlBm
X-Developer-Key: i=alx.linux.dev@gmail.com; a=ed25519;
 pk=G7jVgBc7XKQx+3Ek60SH4eVBlzoE+8TqkQ686Par6xk=
X-Endpoint-Received: by B4 Relay for alx.linux.dev@gmail.com/20261226 with
 auth_id=2002
X-Original-From: Alex Novak <alx.linux.dev@gmail.com>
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
Reply-To: alx.linux.dev@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Xiaomi Mi Pad 3 (MT8176, using MT8173 compatible strings) driving a
1536x2048@60 dual-DSI panel, DISP_RDMA0 suffers FIFO underflows
(INT_STATUS bit 4 set, FIFO_LOG = 0) under concurrent 1080p60 hardware
video decode and scaling (mtk-mdp and mtk-vcodec).

This series addresses the display-side gaps:
  1. Enable .smi_id_en on MT8173 OVL so layer transactions carry SMI ID
     tags matching MT8167/MT8192/MT8195.
  2. Configure MT8173 DISP_RDMA0 direct-link ultra/pre-ultra GMC
     thresholds and matching FIFO output-valid threshold.

There is no code or build dependency on memory/mtk-smi, so the
companion patch configuring MT8173 SMI common/larb QoS and MMU1 bus
routing ("memory: mtk-smi: configure MT8173 common/larb QoS and MMU1
bus routing") is submitted separately to the memory-controller
maintainers. Together, both changes reduce DISP_RDMA0 underflows to 0
(FIFO_LOG stays at 275-279) both on cold boot and after deep
suspend/resume with 0 IOMMU/M4U faults.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
Alex Novak (2):
      drm/mediatek: ovl: enable SMI ID on MT8173
      drm/mediatek: rdma: configure direct-link ultra thresholds on MT8173

 drivers/gpu/drm/mediatek/mtk_disp_ovl.c  |  1 +
 drivers/gpu/drm/mediatek/mtk_disp_rdma.c | 47 ++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20270102-mt8173-disp-qos-eaf807253cbc

Best regards,
--  
Alex Novak <alx.linux.dev@gmail.com>


