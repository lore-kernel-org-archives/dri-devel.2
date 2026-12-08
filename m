Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA22606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1T4WZSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB84D10FA9C;
	Tue,  8 Dec 2026 18:04:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60FE010E951;
 Tue,  8 Dec 2026 18:04:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3F23F40307;
 Tue,  8 Dec 2026 18:04:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796753062;
 b=ix6s2xjW5fiegWXgWy+9Z02AMfPvmX+GRrtdx7ruehGtzs3/DABd/MbjQh2vzyYPTnSJ
 a4vCEYm5E9Sys020MwHb7ttxIsOvgovqWPoRkKxFVQ5vUbab1Chq8m0LGxmYb8TcBH4Bo
 SKxBmo3oKVrGASW952A6Aq2E+usZENNRubr+GceHL2yVWQUpB3xTi/HDJPIgeUMw6j3sI
 g7cDjqL1r44HIf1ucR6ta7R0txGA7tYUTTNxyshkixpN9LFHJTZmQfLjjkgsE6Rk8QpcM
 2qA6MVJKHj+WlwXJTYxI91a1d5JS1mKy5pPWXosfDZ3dzTS6vMnfbQCufyLfgJQZlCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796753062;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=m+igMXVGViUqImN1ltq3E557idQEyu1iyUiHgD+d49g=;
 b=skIXBWBueKkTrgD006sjxvS7VB3VsYt6GcHas0Bp0ISIGu63M7KhB77t0IaoygxpSrgD
 rK4O+h9xNiFQBTXbFbw+TezEXdb026lddTbeDd6XHNv6qIaMzYOUhpibEBXlz5nvOdCTt
 2+M0QZC3llC2tVJZVibmCjf0mBHoshMFJSOrwdxvMogExG4nRgGyz0auq+zupScC8skbB
 O045Cg/+JCARuz5PnUX6c3i1V3Zw2KPJ1FN+czWQW2X8/CNDLthBa876D3Sq+WP+9jdoq
 93jNR2ufUMgN4cMOzOxgFgQbY+CDs3h/2Meo7+WBS6innSMeyvCiuwi+bIX54AuH4Hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 93F9F1F00936;
 Tue,  8 Dec 2026 18:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753062;
 bh=m+igMXVGViUqImN1ltq3E557idQEyu1iyUiHgD+d49g=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=g1T4WZSrSQi92ZrbYNzEyJQiTr1pmQC+ylMzBs0chvqQNCtqJjCZo6hAKG0uIX/qJ
 pdZQinGPYy8KoC5V2f8B7fW8rd9B5jdtcKY7Zl+pM5WImh0h5baEanvnDVnAxnt0Um
 j9MkXxdaRhg5k5WyxDfC0pnXiIfEQDyiTEiYa9zwsQ6bGegD8TUxDqWEcVbvDBSGt+
 O4G0QbzHQ7FVIy59wAx1wncpMFi/fmcNhBeqFRK8mNGEy0sImYYpeMLlVh3dG6EROb
 o0vBdtrXQxsDCCQkuV5An+1Z47o/0WyqVx76gWfAsq8aOTBL+kL1wSs2ovP/C1yH7+
 aAVzd8P+/9TVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 11DB55145B;
 Tue,  8 Dec 2026 18:04:21 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 19:04:19 +0100
Subject: [PATCH] drm/msm/dp: read the sink again when its EDID was dropped
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-upstream-dp-edid-reread-v1-1-6d5ffb426191@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQrCMBAE4Fcpe3axjX/BVxEPm2S1ERrDbiqF0
 nc30eM3zMwKyhJZ4dqtIPyJGt+pYth14EdKT8YYqsH05jyY3uKctQjThCEjhxhQuDKgvRz8icL
 ROuegrrPwIy6/59v9b53di31pd63hSBmdUPJjixIvZT+RFhbYti97eRsfmQAAAA==
X-Change-ID: 20261208-upstream-dp-edid-reread-873c5ad48bbb
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796753060; l=2714;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=AXPef2qnZgSXcXiAPu5p0KTknZIgIDBRahbhnu6Is5o=;
 b=fwHuOX0CyFz50902oUfGSor0q5sIP5bqVEGGyU5kdOybsn88p91FzyWPf21ro2yCK7hxx2iW5
 PTVukxe1koMDKHt2lg/HL9mId9dVqnOXSZSw0Q+JbGJ9L5MWk3Cz3pQ
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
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
Reply-To: zhongyuan026@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

Since commit c354a5ff0cef ("drm/msm/dp: don't take extra references on
multiple plug events"), msm_dp_hpd_plug_handle() ignores "connected"
events while the sink is plugged. The probe helper, however, drops the
EDID of a connector that it sees disconnected without an unplug event
reaching the driver, for example when the connector is forced off
through sysfs. When the connector is enabled again, the next probe
reports it connected, the plug event is ignored, msm_dp_bridge_get_modes()
finds no EDID and the probe helper falls back to the no-EDID modes with
640x480 preferred.

On an external DisplayPort monitor (USB-C DP altmode):

  echo off > /sys/class/drm/card1-DP-1/status
  echo detect > /sys/class/drm/card1-DP-1/status

leaves the monitor with 5 modes instead of its 47, and the compositor
drives it at 640x480.

Read the sink again from the plug handler when it is still plugged but
the connector has no EDID, without taking another runtime PM reference:
the one from the first plug event is still held.

Tested on the Xiaomi 13 Ultra (SM8550) with next-20261207 and out-of-tree
board support, with a 3440x1440 monitor on USB-C: the sequence above
now restores all 47 modes and the monitor comes back at 3440x1440.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Note for reviewers: an alternative would be for the DP bridge to provide the
EDID through .edid_read, so that the probe helper reads it on every probe.
This patch is the minimal fix on top of the plug event change.
---
 drivers/gpu/drm/msm/dp/dp_display.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..62ed46042ed4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -418,8 +418,16 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
-		return 0;
+	if (dp->plugged) {
+		/* EDID dropped by the probe helper, e.g. forced off: read it again */
+		if (dp->msm_dp_display.connector->edid_blob_ptr)
+			return 0;
+
+		msm_dp_aux_enable_xfers(dp->aux, true);
+		msm_dp_display_host_phy_init(dp);
+
+		return msm_dp_display_process_hpd_high(dp);
+	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret) {

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-dp-edid-reread-873c5ad48bbb

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


