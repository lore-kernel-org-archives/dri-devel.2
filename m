Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3FE606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXmT531y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17986112922;
	Thu, 10 Dec 2026 09:36:05 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F3F010EA13
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:35:19 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso748931f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 10:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796841318; x=1797446118; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ef+Iu1+pQbm+glTO3lK3IdKxBOSote+pKoWtsEg3bjo=;
 b=CXmT531y5QoboDS6hTpb1CekrGx9Pnb2TMjDWElI0AEx8iVedwqszFsJR7SiM/GTVF
 gHLfFbAwulAjzw56MFMVViTIAF94BnPqD6vKkQuxRiBs0SXlR1T0HHjzAPMyMh89SSvq
 kK2yhk6heZ6xaOpqIi2UHsY4fJ8TMx/1tQ4tC7Da0W+zTEdI7wiadHeZd9gxjjMlw4N+
 t0LeEIvDXmn1nWNqQyzPCXesIDhH3ejTC7rCcH7Dhv+levFdXZDuclN8+uSsqi6ws6gQ
 o+CCr0ckaOGmLngmuabcmcZYqRQfY4sMBqBlk4nhWEDr3DofRodTKL5qDfuPHCmKQkCU
 qS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796841318; x=1797446118;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ef+Iu1+pQbm+glTO3lK3IdKxBOSote+pKoWtsEg3bjo=;
 b=N7mziEF9UQyPxR+p3e2L+KWE06TlnCJZ2Kl9JrBXUneeSxccMikhOEruCC+cAVByDg
 zwb67lU8QY4emAyeHD8VkqhKenSDmni3y1KNo1Cirn0b+qmwlsIX0cB9kX402WfnGZWF
 kcKbxAUYVx4PxaqGxfIwVk5GqoYVuxFkK+J1MwLr7MEDZLK2866PYrv6d5rc451NMQ7P
 tzXE9i6ANQupPNu1S3uo22xwYnr1SRK6tkYdNZy4L+YR/hx4qFT0jF9iTPrB80ZQM4DM
 vUpY/ctdJ9IcXmJHx6bv0XdGm+4WGD9NW7e1oSLCb7jeaXQD997mSI5F1E4gx038lIcP
 0nIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgjX85/G4YxrPUz+iuyCldmHwd6/43vpiK8dyuTCGZjaf5+VsFbjCTNeX4zaRtzYhB4Dqg+R1So3I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH47hPilJAdfKfaAix4JaFnM9Q8xSctYriAksLowgUp1jNqBfR0
 F4bQDhUkAS2Z+ASXoQQdqzVyvgP6zPHweuBEbB59aLm3xyX9LbxZAMYb
X-Gm-Gg: AZFdTZdEIvF3KJ1P167CRz25c+7VZJQJ6g/KIy+l3vXTxyL+jV1lRJFy6V4x2QNd9i0
 id6xERhP75gezyMDIFfuAGo7Y29BDoLVKLUy5r29cdTe1GbhE/DYOk73Rve68dScq4KuDFm3+8m
 VfzdJGd5+0uJrNq4Hsp5hVRfjEy2b6N/zrLAYsUESoN5pXpc8N4AQ1RutyBtGxXiufCChl0uRCm
 otFdJtZTDub7JnIqHzEbKzquI+ZgeTSzaSmV4+Bv4l8YiHcOmWqjGG+x1BvWWHWVavwezNd58Zb
 XpZPBzzDHKG/VxgAjTj0+ok8zLrkgPBNmD9rxydpcaNdvLWpqOgWzMGsiRttwN3k/n064GgEpNw
 xUOswfgVjK8q2q6njb01ibTWkncd98QPTz3RLvzI8wNb8EbmbBIepViUBGvAZwo2Qr70UcAX/QW
 /VAqaJHW02aHK9sC8bxp9bHWWdJSJ9Nk9xKAX0/YE5ONITtz02umOPMGmOCj6drsRb7aGcHU0bE
 Tv4dakTLfWBulasCXdW/R1sc1niDLXiupMnhd+jd2pXT0B5b1UJRThgA9x6VpX/PO/p4x1K/Fn/
 D/+J0mmHwDLdQ4im7X0BsQFotN8iaNUKz18s0oUcdCtQ3m9LTTsKp5+BU+/TtLRdL+xu06fJQv9
 JaJLB6VZrZxOoUfqY3xvYi4JP8yj5VA56pGcqoIewP8CaeXawzJIuQwnEVIB8Dn77wQ==
X-Received: by 2002:a05:6000:2b8e:b0:48e:5e20:1371 with SMTP id
 ffacd0b85a97d-4e03fc98b7amr4983275f8f.4.1796841317681; 
 Wed, 09 Dec 2026 10:35:17 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan
 (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca73ffsm7780727f8f.7.2026.12.09.10.35.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:35:17 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] drm/msm/adreno: Initialise the GPU when MSM_PARAM_TIMESTAMP
 resumes it
Date: Wed,  9 Dec 2026 19:35:09 +0100
Message-ID: <20261209183511.320372-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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

Mesa asks for MSM_PARAM_TIMESTAMP when it creates a screen, before its
first submit. adreno_get_param() resumes the GPU for that, reads the GMU
always-on counter and lets it autosuspend again, so the GMU is booted but
hw_init never runs. If the first submit comes more than the 66 ms
autosuspend delay later, the GPU is suspended from that half-booted state.

On a7xx with IFPC that suspend can never be graceful:

- a6xx_gmu_shutdown() waits for the IFPC idle level, but with the GPU
  never started the GMU stays in ACTIVE with GX on, so the wait always
  runs for its full second;
- sending PREPARE_SLUMBER in that state is rejected by the firmware
  (error 1002);

and every such power-down ends in a6xx_gmu_force_off(). On an Adreno X1-85
(X1E80100, Microsoft Surface Pro 11, GMU firmware 4.3.17) this happened
on almost every new GL client. About one forced power-off in 1900 was
followed by a GMU cold boot that never answered its first
GX_BW_PERF_VOTE ("HAL_clk_ValidateRegTimeout" in the GMU debug queue),
hanging the GPU; the recovery path, which also forces the GMU off,
re-hung the same way.

Run hw_init right after the resume, as a submit would, so that the GMU is
never left booted without the GPU started. The downstream kgsl driver
does the same: it always boots the GPU together with the GMU. The cost is
one hw_init (~0.2 ms here) when the query finds the GPU suspended.

Tested on the Surface Pro 11 with a loop that starts a new offscreen GL
client every fourth iteration and lets the GPU runtime suspend between
iterations, counting a6xx_gmu_resume() and a6xx_gmu_force_off() with the
function profiler:

- without this patch, 4 of 8 suspends after a new client were forced;
- with it, 0 of 8; and over one hour (5768 clients, 11541 GMU boots)
  there was 1 forced power-off, in the first minute, and no GMU errors.

The problem was found and the fix written with an AI coding assistant
(Claude), working on the reporter's machine.

Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
Testing:
- Built and in daily use on a 7.3.7 kernel on the Surface Pro 11 since
  2026-12-03; the tested build carried the same change behind a module
  parameter, enabled.
- The MSM_PARAM_TIMESTAMP path of adreno_get_param() is identical in
  current mainline (007722b8211f) and the patch applies to it as is;
  not built against mainline.
- Related, no overlap: Yuanjie Yang's "drm/msm: fix unbind/rebind of
  the msm_dpu" (2026-11-30) also touches GMU cold boot, in a6xx_gmu.c.

 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 54f3374..44c354c 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -400,6 +400,14 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 	case MSM_PARAM_TIMESTAMP:
 		if (adreno_gpu->funcs->get_timestamp) {
 			pm_runtime_get_sync(&gpu->pdev->dev);
+			/*
+			 * Don't leave the GPU resumed without hw_init: if it
+			 * autosuspends before the first submit, the GMU can't
+			 * reach the IFPC idle level and is forced off.
+			 */
+			mutex_lock(&gpu->lock);
+			msm_gpu_hw_init(gpu);
+			mutex_unlock(&gpu->lock);
 			*value = adreno_gpu->funcs->get_timestamp(gpu);
 			pm_runtime_put_autosuspend(&gpu->pdev->dev);
 
-- 
2.43.0

