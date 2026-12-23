Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D9A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTaItmdy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAE5010E567;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CA2B10FD76
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:19:15 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1bbf8d5afe9so1386842c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798046355; x=1798651155; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rqDan0Zt4PDr2+xUN+rJT3EF/XgxvIZg8bM/UHr4RD0=;
 b=uTaItmdytSFl5Rv+8fWeaT+u/qiClABl+dUBSWefE4JzfYSN6njva9hppOvc1gMgMh
 UsHnRKJALCDeuxszLkLDz9dZrgFx8TYglgbfQNx9zw5/WhhVNLd9lwkRhfa/fJIx40/5
 MQ/tqop8NPz2v2hMP74MOFWDx9Dk7x8GYgZcY45bdmRiI1M3uhwA/Hk9iwxRRX+r+L7P
 4s4K4UfmCaU9HZl5EAebwkhamyRPdPWrl/IeM4oEf0g16m8Gu4HUKS7eqn8UeQ8UPFBL
 jOre7L0Zd2Q6ioaqf4rntpDFxDnOA2so0BhFT6/5vYlnAV8d56rTVpZrp/1BfV0pT3t0
 3mKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798046355; x=1798651155;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rqDan0Zt4PDr2+xUN+rJT3EF/XgxvIZg8bM/UHr4RD0=;
 b=YXUM/hckJTBZnOPd8T6dx/chXkCCOMpvsWkxnC1yl/EwCmDwfUe5iuFKL10RxCGHef
 7Qb+PkfQyrFYwTdjJ/ubORj7rJGZKVUkyZkxOCZUMoMeL3OPURasSWqEL/JTP1cJi3Kr
 rxbxkm0GHTHoyNLB0YlOCq71p3KWulB9u4GZNTQcC3VMkBYhy4DoR6UB9xPrzEXmmfAV
 dVaF4S95YVATc3AfPU1eTvg/gaqRTR/0AkF01I1rsRQsA8/yiMEFqyHG7md/Op/sizu1
 e3pNtuM4vTB3b4xOgwSxyN56yY+hYYTDvfde/6y6efeCCqnDs0r/rmXNTMabaSmA5+Rj
 Bj1g==
X-Forwarded-Encrypted: i=1;
 AL+hErGbb/oNmkKMrRqNy+XnLxP7mV1C7ekZXAUYbK123hWlm1f0+IXFzf48Ak3rhHy5GiCCT2+TwpR/6qM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEsQydYeEWAkS3cD0/gFylPReE9q2aJ0InMppSbMFd0iIJ30d5T
 cOh49R4nx4Ga//SzS8cVEZNIFEDDdK/VGWx9EFGIl9yHD+W7v3+jEbZb
X-Gm-Gg: AZFdTZfnOn+9yGbTwuILIFzomSIV4FdBNFczJK37SVcyfb8nvohaf6+1+/ZKuY9SBLh
 6l+gh5SWcVyR7LTmu6T9QgG932Ry6CcuMfcK4t+kp0VqQF5fBuut4nyNCyY8apr/U3oXOOG4OKc
 fQmJk5hDyvvUCAOU/aBf454H5ZsjI0yzhPpzsdCsNozgijjdBBxYb+kvRufuk5bRn590Dryq/Kq
 jaQ3GUQB9eUtOuhyDN11EKsWsxFwKTpiXkeTG+QwFdRziCwTlJU8i//9dHNuYF1GUGvEoydDhCu
 8HKDUG+MosFN3Ctu9q12+7WzGmZvR89EDQnel/wEHSgEhGt9fPW0qUBJLayGVEwNeULyO0OfjhC
 lnOykyz7+Nom726Qw/XR091rY53dTiUkSPgWESLYstb3rQdTOVMpYoUdNOPaGvLG2bb/Jxm1/NB
 x7GYy5U/hhoa0aQw0IeHmf0aWysvhBigWEBXCa9sHSInPZj6frYd5N17KTiB0PAE+1QFwyyp871
 fyaWaI4LFoJzoAIliP19BKK056PtBykc6YEri2xn1cWfuKogAuLlH7sc2JkrsMCVgKJmd4uiQwR
 /bhW7KcNvFFCEZcgXTnJL1csr//z7IpljCnzVqxJa0f5O29+Exg6ukW5rC3Hg4Zso2yUqEieAdS
 3IMal5y5Kfkg=
X-Received: by 2002:a05:701a:6956:10b0:1c2:ea20:e51 with SMTP id
 a92af1059eb24-1c9b8376324mr5453233c88.8.1798046354561; 
 Wed, 23 Dec 2026 09:19:14 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.214])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm47565776c88.8.2026.12.23.09.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:19:14 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Archit More <architmore303@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/gma500: convert to using is_hdmi and has_audio from
 display info
Date: Wed, 23 Dec 2026 22:48:44 +0530
Message-Id: <20261223171846.17323-1-architmore303@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cdv_hdmi_detect() and psb_intel_sdvo_hdmi_sink_detect() both obtain the
EDID through drm_get_edid(), which already calls
drm_connector_update_edid_property() to update connector->display_info.

Use connector->display_info.is_hdmi and
connector->display_info.has_audio directly instead of calling
drm_detect_hdmi_monitor() and drm_detect_monitor_audio(), respectively.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_GMA500=m); no hardware available.
  
Note: hdmi_priv->has_hdmi_sink in cdv_intel_hdmi.c appears unused in gma500;
happy to drop it in v2 if you prefer.

 drivers/gpu/drm/gma500/cdv_intel_hdmi.c | 4 ++--
 drivers/gpu/drm/gma500/psb_intel_sdvo.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/gma500/cdv_intel_hdmi.c b/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
index 757ff9408250..4ba511e4e35e 100644
--- a/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
+++ b/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
@@ -140,9 +140,9 @@ static enum drm_connector_status cdv_hdmi_detect(
 		if (edid->input & DRM_EDID_INPUT_DIGITAL) {
 			status = connector_status_connected;
 			hdmi_priv->has_hdmi_sink =
-						drm_detect_hdmi_monitor(edid);
+						connector->display_info.is_hdmi;
 			hdmi_priv->has_hdmi_audio =
-						drm_detect_monitor_audio(edid);
+						connector->display_info.has_audio;
 		}
 		kfree(edid);
 	}
diff --git a/drivers/gpu/drm/gma500/psb_intel_sdvo.c b/drivers/gpu/drm/gma500/psb_intel_sdvo.c
index 3ca11aad569d..1a6826b671ee 100644
--- a/drivers/gpu/drm/gma500/psb_intel_sdvo.c
+++ b/drivers/gpu/drm/gma500/psb_intel_sdvo.c
@@ -1289,8 +1289,8 @@ psb_intel_sdvo_hdmi_sink_detect(struct drm_connector *connector)
 		if (edid->input & DRM_EDID_INPUT_DIGITAL) {
 			status = connector_status_connected;
 			if (psb_intel_sdvo->is_hdmi) {
-				psb_intel_sdvo->has_hdmi_monitor = drm_detect_hdmi_monitor(edid);
-				psb_intel_sdvo->has_hdmi_audio = drm_detect_monitor_audio(edid);
+				psb_intel_sdvo->has_hdmi_monitor = connector->display_info.is_hdmi;
+				psb_intel_sdvo->has_hdmi_audio = connector->display_info.has_audio;
 			}
 		} else
 			status = connector_status_disconnected;
-- 
2.34.1

