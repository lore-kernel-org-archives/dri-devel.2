Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F88B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 09:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nrw8tPm+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8439B10E15B;
	Sun, 20 Dec 2026 09:35:06 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E24910E15B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 09:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xs
 L62U9q0DsMGYRDmHnQLU4/gE6m/MUEDj6BHlaR6bI=; b=Nrw8tPm+DbgEx+b9xQ
 kaDj0c3mHW75z1IQPbSt80nThOZpvBlhh+OOLOrivQPOqsmALjcZz3bhQshXqNFY
 YdlCiBhSmpAQ8VfDjos1mXZJZCZ5v7nYAnUG1FPzXxSMCHTcVu9I9zxJ/emKi8Yq
 HpCdXtCl3TgseO+VGX3y3c4Sk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wAX3cwjoSdrmOsKPw--.1477S2; 
 Sun, 20 Dec 2026 17:34:28 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
Date: Sun, 20 Dec 2026 17:34:27 +0800
Message-ID: <20261220093427.183398-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wAX3cwjoSdrmOsKPw--.1477S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1kKrWkCF4DCF1UXFy7KFg_yoW8JF43pF
 4DKayIkr48Aw1Sgw47XF1I9FyUCa43AFWI9rW8J3sxuF45ZFy5Cr98Z343Kry5ZFW8Cr1a
 yr97J39xuFWYkwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UgqXLUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QQWZmsnoSSOggAA3c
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
a5xx_crashdumper_run() fails, frees the buffer without clearing the
pointer. a5xx_show() then treats the dangling pointer as valid, and
a5xx_gpu_state_destroy() frees it again.

Set hlsqregs to NULL after the error-path kfree().

Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
not tested on real hardware.

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 4af6501ef463..548bb6c61e77 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1563,6 +1563,7 @@ static void a5xx_gpu_state_get_hlsq_regs(struct msm_gpu *gpu,
 
 	if (a5xx_crashdumper_run(gpu, &dumper)) {
 		kfree(a5xx_state->hlsqregs);
+		a5xx_state->hlsqregs = NULL;
 		msm_gem_kernel_put(dumper.bo, gpu->vm);
 		return;
 	}
-- 
2.54.0 (Apple Git-157)

base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41

