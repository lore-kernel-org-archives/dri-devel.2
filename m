Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C783606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ReqcZ84i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E0410E76E;
	Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
X-Greylist: delayed 365 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 22:28:32 UTC
Received: from frv71.fwdcdn.com (frv71.fwdcdn.com [212.42.77.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5901310E245
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 22:28:32 +0000 (UTC)
Received: from [10.10.102.72] (helo=frv158.fwdcdn.com)
 by frv71.fwdcdn.com with ESMTP ID 6g8yE6-EVOLuma8gf
 for dri-devel@lists.freedesktop.org; Sat, 05 Dec 2026 00:24:27 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
 d=ukr.net; s=ffe;
 h=Content-Type:MIME-Version:Message-Id:To:Subject:From:Date
 :Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References
 :List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post
 :List-Owner:List-Archive;
 bh=1Z2E6yG0C015FBv3KqYbb6vwQLqsxPglf3rNioLL7WU=;
 b=ReqcZ84iHq4YU4r8WYQXxig/7r9pmeSQECuZxQKFSlhJBB14Vwf8w2VeUS9Gxp
 OhKakQGP2j4WSHpwOybdBKJRza9DUEASCYk7mD3h04MLRuEe7rooEEkc9SP+Gd67
 FLQ+4P0ifVkm4jxOjJRDkMoXQOshMLVEm3O/k96EKlQl0=;
Authentication-Results: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass;
 header.d=ukr.net
Received: from [109.86.87.67] (helo=patch.eml)
 by frv158.fwdcdn.com with ESMTPSA ID 6g8yE6-EVOLuma8gf;
 Sat, 05 Dec 2026 00:22:25 +0200
Date: Sat, 05 Dec 2026 00:19:56 +0200
From: Your Name <ken20001@ukr.net>
To: dri-devel@lists.freedesktop.org
Cc: hansg@kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panel-orientation-quirks: Add quirk for Lenovo Tablet 10
Content-Type: text/plain; charset=UTF-8
Authentication-Result: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass;
 header.d=ukr.net
Message-Id: <auto.1796422945.625278000.jfv9rcex@ukr.net>
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The Lenovo Tablet 10 (model 20L4S07G1M) has a portrait-mounted 1200x1920
MIPI-DSI panel (DSI-1) which is mounted rotated 90 degrees counter-clockwise.

Adding video=DSI-1:panel_orientation=right_side_up fixes the display
orientation in Plymouth, GDM, and GNOME desktop (including accelerometer
alignment when detached from the keyboard dock).

Add a panel orientation quirk entry for this device so it works out of
the box without needing manual kernel parameters.

Hardware DMI modalias:
dmi:bvnLENOVO:bvrN29ET49W(1.29):bd09/11/2020:br1.29:efr1.22:svnLENOVO:pn20L4S07G1M:pvrLenovoTablet10:rvnLENOVO:rn20L4S07G1M:rvrNotDefined:cvnLENOVO:ct32:cvrNone:skuLENOVO_MT_20L4LenovoTablet10:pfaLenovoTablet10:

Signed-off-by: Yevhen Kovhar <ken20001@ukr.net>
---
 drivers/gpu/drm/drm_panel_orientation_quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel_orientation_quirks.c b/drivers/gpu/drm/drm_panel_orientation_quirks.c
index 1234567890ab..abcdef123456 100644
--- a/drivers/gpu/drm/drm_panel_orientation_quirks.c
+++ b/drivers/gpu/drm/drm_panel_orientation_quirks.c
@@ -260,6 +260,12 @@ static const struct dmi_system_id orientation_data[] = {
 		},
 		.driver_data = (void *)&lcd1200x1920_rightside_up,
 	}, {	/* Lenovo Tablet 10 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "LenovoTablet10"),
+		},
+		.driver_data = (void *)&lcd1200x1920_rightside_up,
+	}, {	/* Lenovo IdeaPad Duet 3 10IGL5 */
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "IdeaPad Duet 3 10IGL5"),
-- 
2.47.0
