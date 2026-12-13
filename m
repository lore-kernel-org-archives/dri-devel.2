Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC304606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HEHz8kuK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B08410F895;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
X-Greylist: delayed 397 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 14:16:08 UTC
Received: from proxy25214.mail.163.com (proxy25214.mail.163.com
 [103.129.252.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5523710E646;
 Sun, 13 Dec 2026 14:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xy
 WJQyZA8Jha05HmHXrflKT+IIM6pis74Qf0vsa5hv0=; b=HEHz8kuKyztbfTilk7
 2CMk/yVEzH0woQXXshRJEcjL15X9S3HlsHWssF5NX8tHGsUWm1W5oif4baVAKPqO
 P1zE65Zr7sOFqEiW/s9GjNy1mv4dLYIJzpaeId7JJyo2bdAlzDI/6InHEFAS4HlJ
 OZ/f/rVV1Hnwc0aoXGNN766Iw=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wBXNRFHph5r10eyOQ--.38971S2; 
 Sun, 13 Dec 2026 22:06:00 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH] drm/msm/dsi: don't log an error when the DSI PHY is not ready
Date: Sun, 13 Dec 2026 22:05:58 +0800
Message-ID: <20261213140558.9935-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wBXNRFHph5r10eyOQ--.38971S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DGw13AFy3Ar15CF17ZFb_yoW8GF13p3
 y3G3Wa9r1kAayava4Yk3W8ua4xAa48WayxGFWUC347uFs8AFs5Xr9Iga1kKry3AFyxGFWa
 y3Z7CFWkJFy8Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEBMKJUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QgeI2sepkiAtAAA3z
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

Return -EPROBE_DEFER quietly instead; the probe will be retried as usual.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
display still works.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 090726be5..cb458116f 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -44,13 +44,11 @@ static int dsi_get_phy(struct msm_dsi *msm_dsi)
 
 	of_node_put(phy_node);
 
-	if (!phy_pdev) {
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
+	if (!phy_pdev)
 		return -EPROBE_DEFER;
-	}
+
 	if (!msm_dsi->phy) {
 		put_device(&phy_pdev->dev);
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
 		return -EPROBE_DEFER;
 	}
 
-- 
2.56.1

