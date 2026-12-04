Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F93606A685
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M32XW1lR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13A9710FC45;
	Tue,  8 Dec 2026 15:44:29 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30DB210E4BC
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=33
 5AXvkv2yH2+Io4cUsmo6pwzFoUaLXTFkmBXYmZ41w=; b=M32XW1lRvgXjU3TUhP
 MmZCZGNg0DDWERkj+jPkRTmmiPIgzvDBjAqctyjVtnV0Pmn0ibLvgLZPjOiI7459
 QUYjgm5QZJ4O1OHFP2GCFS8Zhng/OS0snzAhI0J/tdVN/gfB20gPnD09cgyFPWVc
 zOjvRVi+N3YOoX1OQiiRKvh5A=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wCX82tpgxJrGOEJMg--.34081S2; 
 Fri, 04 Dec 2026 17:10:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: stable@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/omap: dsi: check IS_ERR() on syscon_node_to_regmap() in
 dsi_probe()
Date: Fri,  4 Dec 2026 17:09:58 +0800
Message-ID: <20261204090959.1768328-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wCX82tpgxJrGOEJMg--.34081S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urW8tr1xGw1kKry3CFyrtFb_yoW8GrWrpr
 WqkayUur1qyr4fKrySqasIya40yw17GFWS9F9rJwn7uFn8Jw15Wr13Wa4YqFZ5trWkGF4a
 yFsrAFWkXFyxZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jDa93UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QlaqmsSg2nS6AAA39
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dsi_probe() stores the return value of syscon_node_to_regmap(np) into
dsi->syscon without checking IS_ERR(). If syscon_node_to_regmap() fails
(for example with -EPROBE_DEFER or -ENOMEM), probe succeeds with an
ERR_PTR stored in dsi->syscon.

When the DSI pads are later enabled, dsi_omap4_mux_pads() and
dsi_omap5_mux_pads() pass dsi->syscon directly to regmap_update_bits(),
dereferencing the ERR_PTR and crashing the kernel.

Check IS_ERR(dsi->syscon) and return PTR_ERR(dsi->syscon) on failure.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9e1305d0d1fd ("drm: omapdrm: dsi: Handle pin muxing internally")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/omapdrm/dss/dsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.c b/drivers/gpu/drm/omapdrm/dss/dsi.c
index 838b34ea7..8ffe66620 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.c
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.c
@@ -4981,6 +4981,8 @@ static int dsi_probe(struct platform_device *pdev)
 
 		dsi->syscon = syscon_node_to_regmap(np);
 		of_node_put(np);
+		if (IS_ERR(dsi->syscon))
+			return PTR_ERR(dsi->syscon);
 	}
 
 	/* DSI VCs initialization */

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

