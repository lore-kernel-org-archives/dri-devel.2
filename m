Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC0A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:43:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B13FF10E032;
	Mon, 14 Dec 2026 02:42:59 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89DF010E032
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:42:56 +0000 (UTC)
X-UUID: 0ba985f4f76811f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:774537e8-97a1-4dfe-bfde-47a996d7388e, IP:0,
 U
 RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
 ON:release,TS:0
X-CID-META: VersionHash:7db8b62, CLOUDID:03e97f02221c80286d823ed2add85de0,
 BulkI
 D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
 :nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
 LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0ba985f4f76811f19a56ed5b684f684d-20261214
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 129453724; Mon, 14 Dec 2026 10:42:46 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH] fbdev: fbmon: prevent division by zero in EDID parsing
Date: Mon, 14 Dec 2026 10:42:40 +0800
Message-Id: <20261214024240.172973-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_detailed_timing() divides the pixel clock from a detailed timing
descriptor by the product of the horizontal and vertical totals.
fb_get_monitor_limits() divides by htotal and vtotal computed from
the same EDID fields, halved for interlaced modes. A malformed EDID
can have all-zero horizontal or vertical fields (H_ACTIVE and
H_BLANKING, or V_ACTIVE and V_BLANKING), so the totals can be zero
and the kernel oopses while parsing the EDID data.

Guard both divisions like fb_videomode_from_videomode() already does.
A degenerate mode gets a refresh rate of zero instead.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 3007683144b2 ("[PATCH] fbdev: More accurate sync range extrapolation")
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/video/fbdev/core/fbmon.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/core/fbmon.c b/drivers/video/fbdev/core/fbmon.c
index f96b4e7b7f21..7f163c990d4a 100644
--- a/drivers/video/fbdev/core/fbmon.c
+++ b/drivers/video/fbdev/core/fbmon.c
@@ -569,6 +569,8 @@ static int get_dst_timing(unsigned char *block, struct fb_videomode *mode,
 static void get_detailed_timing(unsigned char *block,
 				struct fb_videomode *mode)
 {
+	int htotal, vtotal;
+
 	mode->xres = H_ACTIVE;
 	mode->yres = V_ACTIVE;
 	mode->pixclock = PIXEL_CLOCK;
@@ -586,8 +588,13 @@ static void get_detailed_timing(unsigned char *block,
 		mode->sync |= FB_SYNC_HOR_HIGH_ACT;
 	if (VSYNC_POSITIVE)
 		mode->sync |= FB_SYNC_VERT_HIGH_ACT;
-	mode->refresh = PIXEL_CLOCK/((H_ACTIVE + H_BLANKING) *
-				     (V_ACTIVE + V_BLANKING));
+	htotal = H_ACTIVE + H_BLANKING;
+	vtotal = V_ACTIVE + V_BLANKING;
+	/* a mode must have htotal and vtotal != 0 or it is invalid */
+	if (htotal && vtotal)
+		mode->refresh = PIXEL_CLOCK / (htotal * vtotal);
+	else
+		mode->refresh = 0;
 	if (INTERLACED) {
 		mode->yres *= 2;
 		mode->upper_margin *= 2;
@@ -747,6 +754,10 @@ static int fb_get_monitor_limits(unsigned char *edid, struct fb_monspecs *specs)
 			if (mode->vmode & FB_VMODE_DOUBLE)
 				vtotal *= 2;
 
+			/* a mode with a zero total is invalid */
+			if (!htotal || !vtotal)
+				continue;
+
 			hscan = (pixclock + htotal / 2) / htotal;
 			hscan = (hscan + 500) / 1000 * 1000;
 			hz = (hscan + vtotal / 2) / vtotal;
-- 
2.25.1

