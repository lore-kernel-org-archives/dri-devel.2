Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE549606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9/asrTa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AADB10E19B;
	Tue, 29 Dec 2026 07:02:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6D6A10E19B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:02:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6902B42BAC;
 Tue, 29 Dec 2026 07:02:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798527759;
 b=vRV1921FvxXC/C1PngnlHh+FuCwTJ4+5SISz4vJavzRDvwdf8IP3/D5k15uRU5RG1YSY
 ngKHEbZsdyUEDD3pmMUYcxmom60G7Prwn0cgHInXCGgqwEYfs31ZZQyJtA4sgpqsNtjHb
 dHYlchWM6ARpXtEYuaLX/eWnQOjlTB32YVj2xOgAy1dlTUhFmmnyWIcdwOWWNtY/EThtg
 YET+fCNgiPqcosm+Ha2L+7JAnREyPFqsqJPGXHzmo+HrW0myNSYWSJzH+8HNuf3iNRhf7
 7XasAEjqcX2T27icVFA7JD9RyASfM+/TGfBMN5+ZPEt4G3KrNvW4y8/S8ImfWVd5Umw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798527759;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=eJ6JnkUTPP29rl5ImnXWuzhx6H2V4Q7mldGD85zx0A4=;
 b=KcKqdHl01IiQ3Stf8RrCPIPtTPUw+o+InfUtm0JMVPU4WHLcoOWpZAUi/ETlpTH84xTw
 kOPwFMI25aaJGDv7nfg3pxfJYNUUXYKUoy7WdBYHYPT7frbzZ7myzhKliUud2s4XW8eX4
 3SfpNmZ/CytcfaDsabY9OtUB9Gq4W71Vz6WVkGntQEWoFkR0Cn5nuKJE2QzFuT+7TdTSx
 XG4oEssmPSJBvuABkWlZQ8V7vurEDk9b74ILsGcgeKy42SH/gVFmgmGIwZB78ncH3pcCi
 tHfIoxVVatBDABlY1w3bh042oH9QVRVPjz0M4sS7M/aXT8Qy3U758kdQl/bzuQRvBQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CA4541F000DA;
 Tue, 29 Dec 2026 07:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798527759;
 bh=eJ6JnkUTPP29rl5ImnXWuzhx6H2V4Q7mldGD85zx0A4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=I9/asrTaxOmrshMiIgkELmY2FVmOowNMq9bpvMmV5aZ03P1nusL/tjrnKZH+ironK
 EpUqFGChBZmXPFncAUot7k4rZTS6VWYszuxiM8F26Zfh2B1VCdDZmr7asEYoXxW9Sf
 i2IpsLto35W1qwiQdHeIEib/zJ1lt3uAmj0yMAJlMMcBycXOPstDFqDlcOIATyZCje
 AgXp4Ms14cin+aU1NZ4e2JRXhRaRBv0+oigB3pfrGZSHh+BhzZd25/QVE5/VzMiiOy
 8fr3cYlDwMBwRFKzgzeZwYLeaIxFEtUfKOgEz6tBIOvdmU4Y1Uhn8EL91ma7oQJHxf
 1TluqpdpdcsOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2549A58594;
 Tue, 29 Dec 2026 07:02:38 +0000 (UTC)
From: Yihuan Lai via B4 Relay <devnull+ot_yihuan.lai.mediatek.com@kernel.org>
Date: Tue, 29 Dec 2026 15:02:01 +0800
Subject: [PATCH] drm/mediatek: dp: Handle AUX write status updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-aux-wsu-v1-1-ad6726f0d170@mediatek.com>
X-B4-Tracking: v=1; b=H4sIAOhaM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3cTSCt3y4lJdU4tki9REk6QkI/MUJaDqgqLUtMwKsEnRsbW1ACr
 2iNpZAAAA
X-Change-ID: 20261229-aux-wsu-58c8ea4bb27d
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 Yihuan Lai <ot_yihuan.lai@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798527757; l=3170;
 i=ot_yihuan.lai@mediatek.com; s=20261229; h=from:subject:message-id;
 bh=GDOYYL5dhcqZqo8sSoKpVliVOiCac+Ru4x5hj3HAt9A=;
 b=zyiU95XevdHVIl2f1WM6mdQuXWMCpc2Df56A1nQ1GLxWSOdS/S36J6YNHUuUHG0zJFGsQkMzI
 5SLIhcgkNtiCcIliH3vO0dFOGqS3W6+C9BHM5gt16Cz/khdu82ffTEc
X-Developer-Key: i=ot_yihuan.lai@mediatek.com; a=ed25519;
 pk=VvXJWG1cOgQZHjqoVSi6Lyg1324EFoUo03D3ntYAdOc=
X-Endpoint-Received: by B4 Relay for ot_yihuan.lai@mediatek.com/20261229
 with auth_id=2034
X-Original-From: Yihuan Lai <ot_yihuan.lai@mediatek.com>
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
Reply-To: ot_yihuan.lai@mediatek.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yihuan Lai <ot_yihuan.lai@mediatek.com>

mtk_dp_aux_transfer() clears DP_AUX_I2C_WRITE_STATUS_UPDATE from
the request, so a write-status-update poll is sent as a plain I2C
write that re-sends the previous payload. It also treats only
AUX_RX_AUX_RECV_COMPLETE_IRQ (0x3640 bit 6) as transfer
completion and ignores the EDID (bit 5) and MCCS (bit 4)
receive-complete bits, so a reply that raises only those is never
seen as completion and the transfer times out.

Keep the WRITE_STATUS_UPDATE command as requested and send it as a
zero-length transfer: the TX FIFO stays empty and the existing
length-0 path sets AUX_NO_LENGTH in 0x362C. Accept AUX, EDID and
MCCS receive-complete as completion.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Yihuan Lai <ot_yihuan.lai@mediatek.com>
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 5be69622242f..df7ad35a7c31 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -882,7 +882,9 @@ static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
 		}
 
 		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
+		if (aux_irq_status & (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 |
+				      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 |
+				      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0))
 			return 0;
 
 		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
@@ -2232,6 +2234,7 @@ static ssize_t mtk_dp_aux_transfer(struct drm_dp_aux *mtk_aux,
 {
 	struct mtk_dp *mtk_dp = container_of(mtk_aux, struct mtk_dp, aux);
 	bool is_read;
+	bool is_write_status_update = false;
 	u8 request;
 	size_t accessed_bytes = 0;
 	int ret;
@@ -2246,10 +2249,14 @@ static ssize_t mtk_dp_aux_transfer(struct drm_dp_aux *mtk_aux,
 	case DP_AUX_I2C_MOT:
 	case DP_AUX_I2C_WRITE:
 	case DP_AUX_NATIVE_WRITE:
+		request = msg->request;
+		is_read = false;
+		break;
 	case DP_AUX_I2C_WRITE_STATUS_UPDATE:
 	case DP_AUX_I2C_WRITE_STATUS_UPDATE | DP_AUX_I2C_MOT:
-		request = msg->request & ~DP_AUX_I2C_WRITE_STATUS_UPDATE;
+		request = msg->request;
 		is_read = false;
+		is_write_status_update = true;
 		break;
 	case DP_AUX_I2C_READ:
 	case DP_AUX_NATIVE_READ:
@@ -2264,6 +2271,19 @@ static ssize_t mtk_dp_aux_transfer(struct drm_dp_aux *mtk_aux,
 		goto err;
 	}
 
+	if (is_write_status_update) {
+		/* A write status update polls the previous write; it has no payload. */
+		ret = mtk_dp_aux_do_transfer(mtk_dp, false, request, msg->address,
+					     NULL, 0, &msg->reply);
+		if (ret) {
+			dev_info(mtk_dp->dev,
+				 "Failed to do AUX transfer: %d\n", ret);
+			goto err;
+		}
+
+		return msg->size;
+	}
+
 	do {
 		size_t to_access = min_t(size_t, DP_AUX_MAX_PAYLOAD_BYTES,
 					 msg->size - accessed_bytes);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261229-aux-wsu-58c8ea4bb27d

Best regards,
-- 
Yihuan Lai <ot_yihuan.lai@mediatek.com>


