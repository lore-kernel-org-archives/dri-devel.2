Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC5606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZaxDs7PQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CC3310F17A;
	Mon, 30 Nov 2026 15:13:19 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D20A610EF9A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6u
 TUl1kPctWCcpeWnwm9up25qvO4y/2gtQ5gfiQZtlo=; b=ZaxDs7PQEnlu09CePD
 quXjduRvc8DDuvVSwqxfP8lEZ5OZNjC4yVPd479ayoipuIdofTKrmYAkMgUoSyvb
 Hm19QO75d5mYoHC+G5yyI6z8MFb587/PD4A79+LKyqOUA7DMtF29xhlFbtAxZRhk
 116oM4IFSL49GX5IBojkgO8yI=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgCHXJj0bQ1r1achJA--.10708S2;
 Mon, 30 Nov 2026 20:37:09 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: jesszhan0024@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: [PATCH] drm/panel: chipone-icna35xx: select the DSC helper
Date: Mon, 30 Nov 2026 20:37:07 +0800
Message-ID: <20261130123707.73098-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgCHXJj0bQ1r1achJA--.10708S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyUCFyxGrWfKFW5Aw15CFg_yoW8Gr1kpa
 93GFy2yFy8JFWxtay7u3WfWFWfCws3tFWIqFs8Gwnruay5ZFWjy39Ykay3tFy5Arn7AFy2
 q3Z5G3ZrXa48ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJCzLUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RW2f2sNbfVYJwAA3w
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ICNA35XX panel initialization sequences call
drm_dsc_pps_payload_pack(), but DRM_PANEL_CHIPONE_ICNA35XX selects
only DRM_DISPLAY_HELPER, not its DSC component. The panel fails to
link if no other driver enables the DSC helper.

Select DRM_DISPLAY_DSC_HELPER in addition to the existing display
helper.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f747473a838e ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
Link: https://www.mail-archive.com/dri-devel@lists.freedesktop.org/msg611517.html
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/panel/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 7a520b4..4be87f2 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -122,6 +122,7 @@ config DRM_PANEL_CHIPONE_ICNA35XX
 	depends on DRM_MIPI_DSI
 	depends on BACKLIGHT_CLASS_DEVICE
 	select DRM_DISPLAY_HELPER
+	select DRM_DISPLAY_DSC_HELPER
 	help
 	  Say Y here if you want to enable support for the panels built
 	  around the Chipone ICNA3512 and ICNA3520 display controllers,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

