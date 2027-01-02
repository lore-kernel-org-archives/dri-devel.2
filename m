Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B37606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQcjpRVT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39E7410E4DB;
	Sat,  2 Jan 2027 00:33:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CF9710EAD7
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:33:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 468D543D44;
 Sat,  2 Jan 2027 00:33:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798850019;
 b=1PTSZecR9ClXZ6KVxov/JlxY4jj3xEiBReOPJh5mtdw0X1odzUysOVb1PyziWSX5964j
 g49pj02ZXejz5QHa4NE4wK52IWDmsiVBG1ip/55DVwcw6lesYYqhJp7Z/kDlOz67BfBs1
 qPitNCoJ/hi6AjXRzY1Iq93pUWZAAKd/YNIDBMqgYsd719u7qThVQzHuxbqdGX1hhaEgc
 V6BkEhY8r8wydLtX/87/HH+LpyfuIQVIwrrJ+bqpBRqCd2vSCSovJn64S//OjxVWW05eM
 M8MZ8xlSnvMClJ4+d+v7Mn5EyeTTszjBDBTluYUhUFYYufhKmev9QbkuyemStLRSM8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798850019;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=PtFj4YM3w8sAT3h3CwIqgANuMSY33e+Qy6tshkeZx8k=;
 b=vk1cJAusjDgfBK5OSJgnnR+7GGVlK2HqnmhnjWLaTvbkZTfiaFaO7nthq7bYxNPpEbcG
 ZMCMjWYI3KMLR2pJt+rfyhXrB14lW5WXeYq7lcqMFx9qwgEi0QCOiGC8TIMcnP05vlNah
 hmVeOU5dhY7PgA0YKNln9eivsJgTMD+NDb5yYLNNF+aDwq3komxggogGo1jbn4yhKEvXT
 y2REtAcdrLXYbqSR4slXyZYe6iD2fh4er95XZ6oedc8RginVR/GS7LVQE69nAECE8O7Pf
 TNKlJi3t4284TUk+JJ3S1eJC9GFZ/5lxam0zY/vWjpudF3bWke3hpiGZkQDBit9czDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9C1FB1F000D1;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798850019;
 bh=PtFj4YM3w8sAT3h3CwIqgANuMSY33e+Qy6tshkeZx8k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mQcjpRVTmjVbpMImaYMUCkWIYEVhQl6J7GNtZz2+FkhSY8q/AjOu4+RFuYL/5aLsb
 hXA29Gq4LeHTOimY8rtcGjjX/mv3ObDZENCbz8VSLdUT7BleMbz47oq0pomZVSybND
 O+gGLI/1TbMx8WXYf3MdPehBthH8vS9YvqKlsunZiS4WBkNfz+NuuDL9gEJYgVEgm+
 7E9/SAk4wODKPv0NAgI4kygQATWaYAcVlrxSg+B3iqEltkI/B2+RNyWQosQS6qLFxq
 FXWv84pTUOV6UJMWsZuGan8M5o3sq3H6qAa5hE2+yesryX0eNZq15v9KoMsYTZ67eJ
 nCoc/HHBDpArg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2C91C593A8;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
From: Alex Novak via B4 Relay <devnull+alx.linux.dev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 01:33:38 +0100
Subject: [PATCH 1/2] drm/mediatek: ovl: enable SMI ID on MT8173
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mt8173-disp-qos-v1-1-7e7a764fc3d4@gmail.com>
References: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
In-Reply-To: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Alex Novak <alx.linux.dev@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850017; l=1150;
 i=alx.linux.dev@gmail.com; s=20261226; h=from:subject:message-id;
 bh=8YX7qncIsIO4R/z8DpbfMxOxfDT+uQnXaDMH+epV89M=;
 b=QANYHFXAV0n9ycJ3kHRgI3e5Iw2VOlhgWtjr9qfoDVwh+OLJpzxopXQEIoxcJ48dEF4kedFU3
 WS9cERi7rVyDzB7+e6CElxqQzC4RJQGxwzppr8tiix4yC/H34BUNvAl
X-Developer-Key: i=alx.linux.dev@gmail.com; a=ed25519;
 pk=G7jVgBc7XKQx+3Ek60SH4eVBlzoE+8TqkQ686Par6xk=
X-Endpoint-Received: by B4 Relay for alx.linux.dev@gmail.com/20261226 with
 auth_id=2002
X-Original-From: Alex Novak <alx.linux.dev@gmail.com>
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
Reply-To: alx.linux.dev@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Novak <alx.linux.dev@gmail.com>

MT8173 OVL currently leaves .smi_id_en unset, unlike MT8167, MT8192
and MT8195. Without enabling the SMI ID bit in
DISP_REG_OVL_DATAPATH_CON, OVL layer transactions lack SMI ID tagging
for proper arbitration/QoS handling on the memory bus.

Set .smi_id_en = true in mt8173_ovl_driver_data to match the other
MediaTek SoCs and help prevent DISP_RDMA0 FIFO underflows under heavy
concurrent memory traffic on Xiaomi Mi Pad 3 (MT8176, 1536x2048@60
dual-DSI panel).

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/gpu/drm/mediatek/mtk_disp_ovl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
index efa19d02c..ea6eb4da0 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
@@ -685,6 +685,7 @@ static const struct mtk_disp_ovl_data mt8173_ovl_driver_data = {
 	.gmc_bits = 8,
 	.layer_nr = 4,
 	.fmt_rgb565_is_0 = true,
+	.smi_id_en = true,
 	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),

-- 
2.98.0


