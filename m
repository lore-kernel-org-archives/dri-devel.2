Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5D606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qOJtYE+G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FA6410F88C;
	Mon, 14 Dec 2026 17:23:54 +0000 (UTC)
X-Greylist: delayed 11268 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 17:17:06 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9206E10E07F;
 Sun, 13 Dec 2026 17:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o+
 PoLEBS4fUlkF7+KWrvhqkbHlSGQtsMJhykheEu8x0=; b=qOJtYE+Ga5WXmQ4Nwi
 Qf3LcgEcuWWlUlpKlnEsoGsiZJ5KYDUchefhWTvm/dtBqSz+HeIWwR/LcihUD8/N
 P+JrvHUJy2FQSg1Ocqi5OLM5QJGiqd1M2dDXD84LUCQpIdM40x/Pgf5mUjVxgIBj
 yxuRXp5RZdPCtx+xOmTazVpjQ=
Received: from localhost (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgB3Gwvz0h5r_Be_Kw--.12451S2;
 Mon, 14 Dec 2026 01:16:36 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] drm/msm/dsi: don't log if the DSI PHY isn't ready
Date: Mon, 14 Dec 2026 01:16:34 +0800
Message-ID: <20261213171634.25231-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgB3Gwvz0h5r_Be_Kw--.12451S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DGw13AFy3AFyrWrW3KFg_yoW8Ww48pa
 9rG3WYvrnrAayfZ345Ga18ua4rA347GayxGFWUCa43urs0yr4kXrWSga10gryfJF97CrWa
 ywnrCayktF18Jw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMHqcUUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hRUWWse0vQYIAAA3Y
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

dsi_get_phy() reports "phy driver is not ready" with DRM_DEV_ERROR()
when the DSI PHY has not probed yet.  Deferred probe is a normal part of
bringing the display stack up, so a board where the PHY probes after the
DSI host logs an error on every boot.

Use dev_err_probe() instead: it stays quiet for -EPROBE_DEFER while
keeping the deferral reason in /sys/kernel/debug/devices_deferred, like
msm_hdmi_get_phy() does.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
display still works.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 090726be5..35c7ba492 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -44,14 +44,14 @@ static int dsi_get_phy(struct msm_dsi *msm_dsi)
 
 	of_node_put(phy_node);
 
-	if (!phy_pdev) {
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
-		return -EPROBE_DEFER;
-	}
+	if (!phy_pdev)
+		return dev_err_probe(&pdev->dev, -EPROBE_DEFER,
+				     "phy driver is not ready\n");
+
 	if (!msm_dsi->phy) {
 		put_device(&phy_pdev->dev);
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
-		return -EPROBE_DEFER;
+		return dev_err_probe(&pdev->dev, -EPROBE_DEFER,
+				     "phy driver is not ready\n");
 	}
 
 	return 0;
-- 
2.56.1

