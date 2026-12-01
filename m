Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB0C606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KL3aPDKd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA05810E41C;
	Tue,  1 Dec 2026 17:42:37 +0000 (UTC)
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CF1410E782
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:42:32 +0000 (UTC)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3869865a304so14003994eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796146952; x=1796751752;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
 b=KL3aPDKd21kvtScVEepKLHJidwxuhAEvvZTASYp98jN/dw6dYMwLxDgxNNZUfzba0b
 gJNRD1CjYRD9OvDeM6NiC3TaOGrw80F6T/mq4P+ndcV8IME95yqNC/AwUuVFu4u6ntve
 /OYgkIKPfiZsMD0in/xpI6LksHBSVDiG29Z4NVNkne0DBRS9wPSYaSPcD38QAUc8JaHu
 dDvI0UbT1t9fVl0pgKmkZbAP4ary1b0dVbz53LI05seZbScD8ephjBAIExao1JX+mNMV
 yf+hsbmroJBgEpd+6rBh+MIleLSFoezd6J8oszZpSD3Os976Uy8cQANbcviQ3XULD4Ku
 UVWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796146952; x=1796751752;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
 b=TjGU/iX5weLOs5cO0q9RTXFSKPLFaN+npqZ95hUV7e2a35EEbqcFgLxv/5R2cIk6q7
 A2rlQ+CuF4igGdu31O3M+lQQowjVABrb8pXaTJByp0mIxBg5k8YpaINwko8+fpY3qWIO
 qnwxyxM7EqVIYv16yHOhsyZmGtQu/0eFd0lon2udelrXXGkoakcExTgPGxJYQ2XcxfeO
 UoT7/oKiWnRLqboeBx2eZgzeK+iDfR1gVRhuNEX7C9wvKW6dlB6aRDhwU/GZFmhpmL3R
 sxRpB04fZSAsMEb5iCHl1ThYG/nWE+kUDuTMh63AokAbXbWHie09CsznRl4+lYAdZb/P
 S+Tw==
X-Forwarded-Encrypted: i=1;
 AL+hErF+5ZiDtKyNX04VKwgiKGvwp9bcS33KZHMKEBPwGpUshTADOvyTKgDEClMXV5jXfOqfbnZtDTTZQlU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8sHETPI/pAccNkPum1FCqeMp4b5tuyGp1KMfxU/44taWQq20gW
 ZuF++aMPrYNh2510SOZaDu2MSoXxs8PlYTLRBOvYjr5wGpEeFvHySoz8fmUaimwvpOLiVJyo6I+
 elp0Waa4ezQ==
X-Received: from dyaw26-n1.prod.google.com
 ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6018:b0:381:9593:9984
 with SMTP id 5a478bee46e88-3857151d6abmr34216667eec.37.1796146951228; Tue, 01
 Dec 2026 09:42:31 -0800 (PST)
Date: Tue,  1 Dec 2026 09:42:06 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174206.1431879-1-irogers@google.com>
Subject: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead
 eDP check
From: Ian Rogers <irogers@google.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
parameter check for !dp || !mode_pclk_khz || !dp->connector.

Today neither check can trigger because drm_mode_validate_basic()
rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
dp->connector are initialized before mode validation. Keep the guard in
the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
instead of -EINVAL, and drop the unreachable check from the static
msm_edp_bridge_mode_valid() callback.

Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
helped analyze the callers and prepare the patch and commit message.
Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
DP/eDP hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Return MODE_ERROR instead of MODE_BAD in msm_dp_display_mode_valid()
        to match the "invalid params" error (Guodong Xu).
      - Drop the dead if (!dp || !mode_pclk_khz || !dp->connector) check in
        the static msm_edp_bridge_mode_valid() callback and drop Fixes tags
        since the checks are currently unreachable (Guodong Xu).
    
    v1: https://lore.kernel.org/r/20261119171046.1536673-1-irogers@google.com

 drivers/gpu/drm/msm/dp/dp_display.c | 2 +-
 drivers/gpu/drm/msm/dp/dp_drm.c     | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..e01a43b17ca3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -759,7 +759,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 
 	if (!dp || !mode_pclk_khz || !dp->connector) {
 		DRM_ERROR("invalid params\n");
-		return -EINVAL;
+		return MODE_ERROR;
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..c21e2bf4f22c 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -249,11 +249,6 @@ static enum drm_mode_status msm_edp_bridge_mode_valid(struct drm_bridge *bridge,
 
 	dp = to_dp_bridge(bridge)->msm_dp_display;
 
-	if (!dp || !mode_pclk_khz || !dp->connector) {
-		DRM_ERROR("invalid params\n");
-		return -EINVAL;
-	}
-
 	if (msm_dp_wide_bus_available(dp))
 		mode_pclk_khz /= 2;
 
-- 
2.56.1.839.g22a8290db9-goog

