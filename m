Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C40A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XdihpUh/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 801AA10F4B6;
	Tue, 29 Dec 2026 10:22:12 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52CA110E0C3;
 Mon, 28 Dec 2026 12:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sK
 BjMGCN81eI6meDikNp7TgttoHPZH0qoAC/UAzsHvc=; b=XdihpUh/dJgqjb9zD2
 pI6CR5WUC7G+cOD7j1qWP+CxtkjICeOoCoCcBhso+gHaoPWfwHBvqnPA4FHFWiPN
 HkR4VDlbd4jCHVZaFs5b5agkvbsfAWSa1v56Vn4fZbG27xvPaNONS/86jt9u3Hem
 3XB//0wWXAGGsGhAZKReTDCOU=
Received: from localhost.localdomain (unknown [])
 by gzsmtp1 (Coremail) with SMTP id PCgvCgBHrHhNWjJrpyTDMw--.17486S2;
 Mon, 28 Dec 2026 20:47:10 +0800 (CST)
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
Subject: [PATCH 2/3] drm/msm/dpu: count the pending frame before kicking it off
Date: Mon, 28 Dec 2026 20:47:05 +0800
Message-ID: <20261228124705.3861-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-01-drm-msm-cover-20261228@163.com>
References: <river-01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgBHrHhNWjJrpyTDMw--.17486S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DGw47ZFWkZw1UGr17KFg_yoW8Cr45pF
 W2qFn8JryUXr1SyasxJFn5AF45GwsYgFZrKrZ0k345Za4xZw4jkrsayF9xWryUZry7Aw43
 Wan7Crn09Fy0va7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy0PhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A4RFWsyWk7LuwAA3b
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the frame-done event is handled before frame_pending is incremented,
dpu_crtc_frame_event_work() sees frame_pending==0 and ignores it.  The
following increment is never matched, leaving frame_pending stuck at 1 and
dpu_crtc_disable() timing out after 60ms.  Increment before the kickoff
and undo it if the clone-mode kickoff fails.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..8bf11fb09 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1105,9 +1105,19 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
+	/* The frame-done event may be handled before the kickoff below returns. */
+	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
+		/* acquire bandwidth and other resources */
+		DRM_DEBUG_ATOMIC("crtc%d first commit", crtc->base.id);
+	} else {
+		DRM_DEBUG_ATOMIC("crtc%d commit", crtc->base.id);
+	}
+
 	if (drm_crtc_in_clone_mode(crtc->state)) {
-		if (dpu_crtc_kickoff_clone_mode(crtc))
+		if (dpu_crtc_kickoff_clone_mode(crtc)) {
+			atomic_dec(&dpu_crtc->frame_pending);
 			goto end;
+		}
 	} else {
 		/*
 		 * Encoder will flush/start now, unless it has a tx pending.
@@ -1126,12 +1136,6 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
-	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
-		/* acquire bandwidth and other resources */
-		DRM_DEBUG_ATOMIC("crtc%d first commit\n", crtc->base.id);
-	} else
-		DRM_DEBUG_ATOMIC("crtc%d commit\n", crtc->base.id);
-
 	dpu_crtc->play_count++;
 
 	reinit_completion(&dpu_crtc->frame_done_comp);
-- 
2.43.0

