Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE798606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JxGBtBB5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92DB710E50F;
	Mon, 28 Dec 2026 08:25:21 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E25CE10E476
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uz
 Vk/Kw3AMlorMTJusLVQUShBAbecRQOmeEqljOaGOE=; b=JxGBtBB5inU74Db9di
 VtdNotbHikfzFRiqKO/ukfkvEiVybmyYPx7hVihEvi84EZwTBA8DcISxA3s60CAC
 76AoIxVCv6UQnK/PU2iwGX/hmx8LPDpcSxXK56uq3AkCYNyvmD6HLJppg5awD+5A
 SZoyr/Xbw33NSDVddFd6e5JUg=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgBnbpvOATJrnXVnOQ--.46126S2;
 Mon, 28 Dec 2026 14:29:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] drm/panel: novatek-nt36523: match the documented reset
 sequence
Date: Mon, 28 Dec 2026 14:29:31 +0800
Message-ID: <20261228062931.1704-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <02-drm-panel-cover-20261228@163.com>
References: <02-drm-panel-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgBnbpvOATJrnXVnOQ--.46126S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4ftF1kuFW7GF43Xr48Xrb_yoW8tF1rpr
 15GrZ8Ary8XF9IvrWkAFWxAF1rA3Z3tFWFkFnrG395uws8JrWUWr1ktFWavF90vrZ5Jrya
 vF42kw4I9a1jk3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2mhwUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A-a3msyAc8fEwAA38
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: ShioUmiusi <i@seaslug.moe>

nt36523_reset() drives two reset pulses (assert, release, assert, release) and
settles for 12 ms. The vendor DT for the panels this driver binds to specifies
a five-pulse sequence,

    <1 10><0 10><1 10><0 10><1 20>

that is, five level changes at 10/10/10/10/20 ms, ending released. Program
that sequence instead, with the timings taken from the vendor value rather
than from the existing 12 ms constant.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 34b9123d3..23a2ae0f1 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -983,14 +983,22 @@ static const struct panel_desc j606f_boe_desc = {
 
 static void nt36523_reset(struct panel_info *pinfo)
 {
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);
-	usleep_range(12000, 13000);
+	/*
+	 * Matches the vendor reset sequence <1 10><0 10><1 10><0 10><1 20>.
+	 * The level there is the physical line state; reset-gpios is
+	 * GPIO_ACTIVE_LOW, so logical 0 drives the line high (out of reset)
+	 * and 1 drives it low.
+	 */
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high, out of reset */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);	/* low, assert */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);	/* low, assert */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high, settled */
+	usleep_range(20000, 21000);
 }
 
 static int nt36523_prepare(struct drm_panel *panel)
-- 
2.43.0

