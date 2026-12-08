Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DCE606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqBBZJOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7659A10EA67;
	Tue,  8 Dec 2026 19:21:39 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36CEF10FAB1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:44:47 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so152102f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 10:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796755485; x=1797360285; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dcuWBEl8R23qKsnW2xMDZtwXcYg+SCAH8bXIFeBnsvQ=;
 b=TqBBZJOK+IA1NODsG+td2+yvkTAq9mms+XztB8ZYBc9PsNrQqO8mMHqHrxmEujhs8d
 QhrDl4IEPkPwQqlFMWH4Ozb46SPYJY24fuG7DZkfH6CT79vYjxp3TorX1Tya7I4WRrAS
 cOY+Dq6B43ekZOqtnpPtqTLzx15ULQHpfBON6ENQ8iHLFHpqBpla4NRVNlE+ndq4TAeY
 0K2qfpxf5d4P423vIPAZ9a/tu2N3QLqk6wNNvKZWPw7C17kOBegnqDDaTCTHRI6OKPHm
 LEWLHd7zYIstVt1Xw/1T0GXBjllf6z/r3KoZE5DWvt3w/45ok563xkCHvMVHc4hRV2gJ
 XjxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755485; x=1797360285;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dcuWBEl8R23qKsnW2xMDZtwXcYg+SCAH8bXIFeBnsvQ=;
 b=naQ46Ii9XJQEeBJV+Qw10nO3Jt69pe+khZvzubkwh2I4dUfD85Vk7bAigUc4ZtPytQ
 i/VunxCJYw+k+P9CIboYOwawPeXOZ49GOJ4rjOridZtkhkvrjEnWMGWKN7bhCSmfeZge
 PbPCJQnFpL0wCsDJ653gZ7rwY/3bmBrnb5XuKh5ndc1yF/Pb72zkdECeSsgkYsSDZgEc
 m7V2ExuogrJVyGfLDspFR8rxTs2j7GHYMrskTrW7Ut6Yu0VOOcY64d/i/2R1SOtY+WLH
 m/7J8OlF+UotJJh/dIJx9nNUf7lyhAQPbonPiOKt9sSMhLE2icTUb3jhJAt1gdYEvOLn
 GFqg==
X-Forwarded-Encrypted: i=1;
 AL+hErG1wbRPPMXRk+02esMC+SBjJRjDMb3/jpsaRz9xGHQhriNB+AxYanUmjYDva8Eg7c3pILLn5QPVgeA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGo30mCg6VFIJ0KGPjjuFib2SnApGoSM4N7942TVWiVDjxqY7DI
 ItMzh3bI2uNk9HCdwCekk+8zJ2bidOXdKsp4JsCl6H6nUkmN6+D3Inlz
X-Gm-Gg: AZFdTZchtcxCx1r9nt+UF/PntGTGstKQn/ckOSSTLdsYIyNXsBS2g439JHYklvx1vC/
 dSVzUbtW3tueUf4sngIPULBbmQVdf4jSB30FL/89yodtLhydiAk2I65/CxKHfZHG/tYHpYooQcb
 /y0WxSdzyVVVg9QNJ4Sw3uhRbFbVUqTYVBZZOWtlvyvdjxEjIhpPwkQLLbApXRAMmx6GHmOx5d+
 KUnWHAQCKwgJx/YfFJaLatNs1P6axi4Rffnesl/ltSQbAvTFB1ZtvK6+JhG1dUx67ePbfdPm8AW
 4QiSrT2/rD5gORKI1zka9pcl8Pd93pMhYFZWO6xr6ET/gESFk9NWxnNjw3CpCHYMBdTvsiGbIdM
 gZ+fJrMjoIRYRviF2xWsRT8xUD6ltZU2y+bfFDfL5NJ8E7PwkC0DhkX6R9emxdguVcMLiFngq4n
 +bvebmUgxPKDZzHlZjUB9c4jdSOeItJ/lu3gPLbWIRcF5JZqe9roQeSllsuXSOuaXeeMrOAZQn4
 F1jQh0gu7EVraorM7Jc7LxBtWPnbEcEJMOfEdLRVHYf2l+JnWJcViPnSNSALNrxVojCEJf4npVh
 6TBLVywFxH9+wonbr70FWvobnPZlM0qs4I75TMXhXAK75mn2lX7LWEHqEaP/Gqa5yzSH77+QI9Q
 GyTIL/vUoLVPB9ViMcM4Wh1YYBayZN9e/JmeuWD4bsNs=
X-Received: by 2002:a05:6000:200f:b0:4ae:e824:1fa8 with SMTP id
 ffacd0b85a97d-4e048b6e64emr425455f8f.9.1796755485558; 
 Tue, 08 Dec 2026 10:44:45 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net.
 [83.61.65.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:44:45 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 2/2] drm/msm: keep the self refresh entry delay at around half
 a second
Date: Tue,  8 Dec 2026 18:44:38 +0000
Message-ID: <20261208184438.3580083-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
References: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The self refresh helper enters self refresh after twice the average
duration of the entry and exit commits. On the eDP PSR path of the Surface
Pro 11 those take about 40 ms and 2 ms, so the panel goes into PSR some
90 ms after the last frame (measured: 89, 92 and 94 ms on an idle desktop).
A video player that misses a frame or two makes the panel bounce in and
out of PSR: 16 entries in 8 s were seen with a browser presenting 25 fps
video with gaps of up to 100 ms.

Feed one more sample per self refresh transition to the helper averages
(psr_entry_bias_ms, 300 by default, 0 to disable) so that the entry delay
settles at around half a second.

Tested on the Surface Pro 11: the entry delay measured with ftrace between
the last commit and drm_self_refresh_helper_entry_work() was 578-622 ms
with the default (89-94 ms, and 182, 172, 153, 128 ms right after boot,
without the change). A 10 fps video (100 ms between frames) and a browser
presenting 25 fps video no longer make the panel enter self refresh.

Not done: no measurement of the power cost of the longer delay on an idle
desktop, and only eDP PSR on X1E80100 was tested.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/gpu/drm/msm/msm_atomic.c | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index c26b0c7acdfa..1593c96d0169 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -5,6 +5,7 @@
  */
 
 #include <drm/drm_atomic_uapi.h>
+#include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 
 #include "msm_atomic_trace.h"
@@ -211,6 +212,43 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	return drm_atomic_helper_check(dev, state);
 }
 
+static unsigned int psr_entry_bias_ms = 300;
+module_param(psr_entry_bias_ms, uint, 0644);
+MODULE_PARM_DESC(psr_entry_bias_ms,
+		 "Weight (ms) added to the self refresh entry delay average on each PSR transition (0: off)");
+
+/*
+ * The self refresh helper enters self refresh after twice the average
+ * duration of the entry and exit commits. On the eDP PSR path those take
+ * about 40 ms and 2 ms, so the panel goes into PSR some 90 ms after the last
+ * frame and any hiccup in a video stream makes it bounce in and out.
+ * Feed one more sample per transition to the averages so that the delay
+ * settles at around half a second.
+ */
+static void msm_atomic_bias_self_refresh(struct drm_atomic_commit *state)
+{
+	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+	unsigned int bias = READ_ONCE(psr_entry_bias_ms);
+	unsigned int entering = 0;
+	struct drm_crtc *crtc;
+	bool changed = false;
+	int i;
+
+	if (!bias)
+		return;
+
+	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
+		if (old_crtc_state->self_refresh_active == new_crtc_state->self_refresh_active)
+			continue;
+		changed = true;
+		if (new_crtc_state->self_refresh_active)
+			entering |= BIT(i);
+	}
+
+	if (changed)
+		drm_self_refresh_helper_update_avg_times(state, bias, entering);
+}
+
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
@@ -222,6 +260,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
+	msm_atomic_bias_self_refresh(state);
+
 	kms->funcs->enable_commit(kms);
 
 	/*
-- 
2.43.0

