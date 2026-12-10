Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA19606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhddf7tn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7479810ECFF;
	Thu, 10 Dec 2026 00:01:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3F8610ECFF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:01:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2EE9E61B79;
 Thu, 10 Dec 2026 00:01:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796860869;
 b=r14tyUGWaBmhVafTihzs4+KQ7DCyWGUsnDZ+2FM5XButEc1jDJVkejcUUKj9UJnPoNlo
 XHszFfBn8VRZ0FfuGv6NTH5/w2Z82UNsXikR1P8Gqatl30hPS/DFIbedkS0klFkOdT+0M
 3RE+XJtSmaV+ie7D4V3Z0nrqNIFT5j755GwkPpiJV3uPZdBKgUb0p5kxpcnXP71+52oVF
 KDqe8aZ0XdpjkBZMZANKRU4H3SkVFVAoEC4bmv8tnmdttcIES1DMZ1fz+WOoDvc9BHHoT
 xnoImc3cqcWwH0085XhM+yrhevvK/mU0nD4+GJC9AQGwGSKLG1dRattfVXrkvXBx4sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796860869;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=m6YlyaTWhEjn9GTA4UtRsTsbteQker+N1J4iuUb9k/g=;
 b=DlH+dEivuxVrf6rXlPdFBZBt7NxtTX+eJenyCOhFu/ug/iaBv6Ntx1YnGVv8CJxOOAxd
 mAj+Td0q3w+0m7aVuJOt5e9T9s37Bn5hzWCQY4oIp6kmTV1EMPGDdGjAaFBpJNOiWOfHw
 05d8118hpEcMFe/QJ+5lMQYhymZvYt+FYnUrF2PvtKzydRTTYecxqjA8w7JMi5UMO0CSk
 fmWM4wfRcRluvguLhv0hh8aMU5dtBArJL3H37O46gZR6H6mVSiyz39ypi/K6sbfGC278z
 PdmBmZLe5E9IUUbSE0lqujCgma/ZohOmVw62TTJRnC2iKl7gDqp7LwobTCThuv6MPlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2767B1F0092B;
 Thu, 10 Dec 2026 00:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796860869;
 bh=m6YlyaTWhEjn9GTA4UtRsTsbteQker+N1J4iuUb9k/g=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=dhddf7tndINsIMrgbfJVoNOVzRFMTj6nZLxYcWaxq38nxTwNc3lEEVvXmZXtFyt3+
 NfOeyjpu3W4NkFw3g0q7a1gxR0W2BU6gzTatYfGXFVpA4h9u0eMy4IOpyMRY4W2e14
 u0/zuiIcyrYzkxd92WFfdSuSr/32l/qkNfmn8UL2U2qgAymlhlKmszNpW9N4/G5l3b
 th9BlokV3MclKyG0KLChKbfew0O/IgrpqNP/5EbilpakJUtKOuJ3BMhJgCWsyQ1jeE
 c+dZ3TDDxGxZns52eS8WMAvKGuhrXr9S+IlhNu2wH67D8gEnrQps972RdK/1VxgTuY
 YSdMPt0EbCTHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7D7A751C72;
 Thu, 10 Dec 2026 00:01:08 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 18:01:06 -0600
Subject: [PATCH v2] drm/panel: chipone-icna35xx: Fix picture parameter set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1XMQQrCMBBA0auUWTuSpLaxrryHuEiTSTtgmpBIK
 ZTe3eBCcPkW/+9QKDMVuDU7ZFq5cFwq1KkBO5tlImRXDUqoXioxINvFtN22YUoFRzG63gtxJd1
 BTVImz9t393hW+xwDvudM5jcRWun/ySpRYj9IpwcnW6LLfQqGX2cbAxzHB/IBNK+iAAAA
X-Change-ID: 20261209-icna35xx-pps-b0bd6f008e75
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Aaron Kling <webgeek1234@gmail.com>, Teguh Sobirin <teguh@sobir.in>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796860867; l=3164;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=gHurinFN3NR7wsRbIxbjbXzV7UCLdguSV0/YxOd1iaw=;
 b=4f0+FBe+bHUHGEKsdMbaH+vuWcMyWjy4woX7Eo1utih8oAH+I395FRgqixUDoBnseIRg8OjqS
 yFg6/9Xc2YiBVVTrDrIRjTqWg3L2pF4H8o73hLW2ciK642Q9DlCnXBe
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

These ddic's do not handle the standard mipi dsi command for pps.
Instead, there are per chip vendor commands to write the packed struct
directly to manufacturer registers.

Fixes: f747473a838ec ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
This patch results in no change at runtime because the ddic defaults to
the config being set by the existing mode. The issue was found while
doing testing running the panel in a 10-bit mode. But since it is a real
problem, better to fix it early.
---
Changes in v2:
- Rebase on current linux-next
- Link to v1: https://lore.kernel.org/r/20260727-icna35xx-pps-v1-1-691d79d13ee4@gmail.com
---
 drivers/gpu/drm/panel/panel-chipone-icna35xx.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
index 2cc16494a4cef..b2422ffc1d1c5 100644
--- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
+++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
@@ -69,6 +69,7 @@ static int icna3512_init_sequence(struct panel_info *pinfo)
 {
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->dsi };
 	struct drm_dsc_picture_parameter_set pps;
+	u8 *pps_ptr = (u8 *)&pps;
 
 	pinfo->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
 
@@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_info *pinfo)
 	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
 
 	drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
-	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
+
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);
+
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
 
 	mipi_dsi_msleep(&dsi_ctx, 20);
 
@@ -104,6 +112,7 @@ static int icna3520_init_sequence(struct panel_info *pinfo)
 {
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->dsi };
 	struct drm_dsc_picture_parameter_set pps;
+	u8 *pps_ptr = (u8 *)&pps;
 
 	pinfo->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
 
@@ -133,7 +142,14 @@ static int icna3520_init_sequence(struct panel_info *pinfo)
 	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xB2, 0x24);
 
 	drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
-	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC0, 0x1A, 0x71);
+
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC1, pps_ptr, 32);
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC2, pps_ptr + 32, 32);
+	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC3, pps_ptr + 64, 24);
+
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
 
 	mipi_dsi_msleep(&dsi_ctx, 20);
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-icna35xx-pps-b0bd6f008e75

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


