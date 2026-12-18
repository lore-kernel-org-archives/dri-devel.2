Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6CA606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij+8LKL0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADA86113570;
	Fri, 18 Dec 2026 10:21:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD53511355F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96EA644F0A;
 Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797589281;
 b=2zwdflDB3OVFj6xt8iuUgTjkMw106Uwr4hqOTKHe7FfzQOv561DzwgL3GL1G+pV16Iea
 76i0cJfFhNVIPCupeXy0/tij+CPpuLy3z4a9p6KK+FFSCDcR/Y+AgZpOqt+74ktkyw3LG
 8Us2QLLx65t8dX+9GrcJFe97EgJFMDov+c/Y3Qjf6NvgB1Muh1GmxavuCq6NyyhU1DXD/
 UT+kbLSWflRK5Z7SRfOIolLP6ahsVjfR/UR3N7x24uiBWCUEtKujfISjGjxMgcfXTNfhC
 ThU1Qd7y8iZ4GhRK02S2x4BBq7IPQ6d3GCSpn3q3Vh3kmnpE8bxwEmkeFA1esLrGYRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797589281;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
 Content-Type:MIME-Version:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=sWxr6VoUyhVkLQOLOW4PUqDwPj+HSi9aZrkZFBg8lu0=;
 b=DuYI+cNSeR5RXUVAGVlgDrqAIo5glBSJvbThH1p7jg4klaG8VmFI2TC53aCg0wlh+4Lt
 5pFg1pgy+SfZGz+Yc71MlysgIUqkofZYb32rAKUBsxRU0wHN5+Np1CYcravNW0QcX0Fql
 4uCShtN3ROBqNvL0vx8X+h27VwHpps61ZE4c5hULxFdGTSPDliauaSRZ7paU6ERAHCWNw
 U8dI3q8q7HA8B2vo2MePM13jynqHEgL0LCqAVRN8cahgUBY91PLZC0MMi0PP674uDPECx
 gTUroGvoDJB6Hgx+GymIdhZM9AtnuIyo6trkU6IHddmHmlgjulhbHqt/tPoTGFgZdwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 00FF91F000DC;
 Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589281;
 bh=sWxr6VoUyhVkLQOLOW4PUqDwPj+HSi9aZrkZFBg8lu0=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=ij+8LKL0uyEnW8SqO6l6tBOmwa3ViOeYV71o3d7Mxc/55swUmzbkb/i3RrhTQUNd6
 GhX37lcz3FHMISYDafIWyrVsh12vN/1/jv2GKgYsiaZ3xgTW+lWRj9fKRPFGRFxZLj
 V7wflSXSoe5PovHX9syqTE1fajTBJLBNORvLU8GKr7mopChmOJ1cNCHgDxECjZ/RwI
 kVt9bauB8rKyJAGB6yPMSUX4Bxrn1hBZmK9ryreU9cq2OHoHd/QS2iUGGOZIV/WKZQ
 8aZjYhbnVeMr6mKPV/ta6UqXFSo+jN0ksw5wCLdr+tW5eYex5w8Z95YAigycpAD+Jm
 iQiOZGBInt+rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 80E62551FE;
 Fri, 18 Dec 2026 10:21:20 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120 Hz
 pixel clock
Date: Fri, 18 Dec 2026 18:21:20 +0800
Message-Id: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589280; l=2673;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=n7nz+MITQhOoCYYdd3ODLx4ZxmlDUTN9WXe+d/PpAsU=;
 b=s7eLoVYViWSpxwX6LEqTehV6vo8g53r3EJzMPiGbKgEOAt1NME4JcpWU+j7yltDoWLuEBO4jv
 jX4GVVd+ZBxDFJ/Z4Dv0qfUY5naJ80pUO14A428EVue+nEou1BgsofA
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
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
Reply-To: zeshimengxin71453@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jialin Yang <zeshimengxin71453@gmail.com>

The 120 Hz modes for the Xiaomi Mi Pad 5 Pro (xiaomi,elish) BOE and CSOT
panels compute the pixel clock with integer division:

  (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000
  (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000

Truncation drops the fractional pixel clock and yields ~119.9999 Hz.
Mutter then reports 119999 mHz over wl_output and Waydroid's
hwcomposer truncates that further to 119 Hz (8403361 ns), causing
periodic frame drops against the real 120 Hz panel.

Use DIV_ROUND_UP() so both modes report 120000 mHz (120.000 Hz).  The
rounding adds less than 1 kHz to the pixel clock, which is within the
panel timing tolerances and keeps both modes at 120.000 Hz.

Fixes: de8ac5696ebc ("drm/panel: nt36523: Set 120Hz fps for xiaomi,elish panels")
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v2:
- Rebased onto drm-misc-next at <9d3951739d71e676a1be144df83b6e3fcb6ef78a>;
  the panel driver file is identical to the previous torvalds/linux base.
- Resent as a clean plain-text patch without mail-client line wrapping;
  no functional changes from v1.
- v1: https://lore.kernel.org/r/CAJ5MVFLG8qNmLMHoRfc3bpmnDLK8cpmhgOwSoOxNSQcKYUTrWQ@mail.gmail.com/

 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 34b9123..6937a2a 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -8,6 +8,7 @@
 #include <linux/backlight.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
@@ -889,7 +890,7 @@ static int j606f_boe_init_sequence(struct panel_info *pinfo)
 
 static const struct drm_display_mode elish_boe_modes[] = {
 	{
-		.clock = (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 60,
 		.hsync_end = 1600 + 60 + 8,
@@ -903,7 +904,7 @@ static const struct drm_display_mode elish_boe_modes[] = {
 
 static const struct drm_display_mode elish_csot_modes[] = {
 	{
-		.clock = (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 200,
 		.hsync_end = 1600 + 200 + 40,

base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
-- 
2.56.1



