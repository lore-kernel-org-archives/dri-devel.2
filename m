Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7795D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XykK8gd/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3310B10E70E;
	Mon, 28 Dec 2026 08:25:45 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E82010ED0C;
 Mon, 28 Dec 2026 06:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=t5
 z1T6A/2FkxtlXf0JYXKbe+rH1DR9uIDf/vLEBwauo=; b=XykK8gd/F1cjtsr/Ys
 K52MRoC0BFk7gnWqJQUCb8YUISEwt9ctXPbkpUpRmHAw7i48RY5FKqvkawUCJW1o
 3raFjxQ9UQXTgTLmDfzSGQ6z6sulO4XElZWKBQbq7oOZSMm9EcS1cALhkrwxKDX2
 gTUQ/qMfsa23WHtYJ15pf/3Mo=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S7;
 Mon, 28 Dec 2026 14:28:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 5/13] drm/msm/dsi: keep the video engine down across a
 controller reset
Date: Mon, 28 Dec 2026 14:28:17 +0800
Message-ID: <20261228062827.1604-5-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW7JFy5KFW7uFWfAFy7Wrg_yoW5ur1xpF
 WaqryDtr4kAF1akwsxZF1UAw1Fk3Zaqayxt34DGw1xXa45X34UXrnFkFyjgFy7ta4xW3ya
 kFsFka45WF92gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkR6wUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BPLz2syAZMVWgAA3-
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

dsi_sw_reset() reads DSI_CTRL, toggles the reset, then writes the value it
read straight back. When Linux takes over a display the bootloader already
started, that value has VID_MODE_EN set, so the write immediately restarts
the video stream the reset was meant to stop, and the command engine stays
blocked behind it.

Re-enable the controller with VID_MODE_EN cleared, but only for the callers
that are about to reconfigure the pipe (msm_dsi_host_power_on() and
msm_dsi_host_disable()). The error recovery path (dsi_err_worker() on a FIFO
underflow) must restore the engine it found: clearing VID_MODE_EN there
would leave the panel showing its last frame permanently, because nothing
re-enables the video path until the next mode set.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 0245843c2..20b1295f1 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1135,7 +1135,13 @@ static void dsi_timing_setup(struct msm_dsi_host *msm_host, bool is_bonded_dsi)
 	}
 }
 
-static void dsi_sw_reset(struct msm_dsi_host *msm_host)
+/*
+ * stop_video: leave the video engine off after the reset. Set it when the
+ * caller is about to reconfigure the pipe (power on, or disabling the host);
+ * the error recovery path must restore the engine it found, or a FIFO
+ * underflow would leave the panel showing its last frame for good.
+ */
+static void dsi_sw_reset(struct msm_dsi_host *msm_host, bool stop_video)
 {
 	u32 ctrl;
 
@@ -1160,6 +1166,15 @@ static void dsi_sw_reset(struct msm_dsi_host *msm_host)
 	wmb(); /* controller out of reset */
 
 	if (ctrl & DSI_CTRL_ENABLE) {
+		/*
+		 * The value read above can come from the bootloader, which
+		 * leaves ENABLE|VID_MODE_EN|CMD_MODE_EN|LANE0/1/2 set; writing
+		 * it back restarts the video stream the reset was supposed to
+		 * stop, and the command engine stays blocked. The video path is
+		 * started later by dsi_op_mode_config().
+		 */
+		if (stop_video)
+			ctrl &= ~DSI_CTRL_VID_MODE_EN;
 		dsi_write(msm_host, REG_DSI_CTRL, ctrl);
 		wmb();	/* make sure dsi controller enabled again */
 	}
@@ -1584,7 +1599,7 @@ static void dsi_err_worker(struct work_struct *work)
 
 	pr_err_ratelimited("%s: status=%x\n", __func__, status);
 	if (status & DSI_ERR_STATE_MDP_FIFO_UNDERFLOW)
-		dsi_sw_reset(msm_host);
+		dsi_sw_reset(msm_host, false);
 
 	/* It is safe to clear here because error irq is disabled. */
 	msm_host->err_work_state = 0;
@@ -2476,7 +2491,7 @@ int msm_dsi_host_disable(struct mipi_dsi_host *host)
 	 * the cmd engine will be blocked.
 	 * Reset to disable video engine so that we can send off cmd.
 	 */
-	dsi_sw_reset(msm_host);
+	dsi_sw_reset(msm_host, true);
 
 	return 0;
 }
@@ -2539,7 +2554,7 @@ int msm_dsi_host_power_on(struct mipi_dsi_host *host,
 	}
 
 	dsi_timing_setup(msm_host, is_bonded_dsi);
-	dsi_sw_reset(msm_host);
+	dsi_sw_reset(msm_host, true);
 	dsi_ctrl_enable(msm_host, phy_shared_timings, phy);
 
 	msm_host->power_on = true;
-- 
2.43.0

