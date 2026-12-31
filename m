Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DC4606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxxdiXxz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EECB10E834;
	Thu, 31 Dec 2026 20:32:12 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3861810E825
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:32:06 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso9154966eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749125; x=1799353925; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
 b=QxxdiXxzwnDPsemqiw5O1pbp1euID2BIwyYRTWEjjRkFnAuynxuiC5xr3TIeBw9c21
 2ErpnBr/SLPfoyBZKLEWW+fZau51lrtlMiUVBG2hzpJUmVKLEExcmq76BWGY6wqzAdlk
 YLnXAtjFEk3bKAL64dzpQ4EWmmQVg+avGjtnaPNn9GtVPeztUyMXc2l1VEMblc/oB0eN
 abL4WQA6aMdLBFA3NLP/x98B8eQa6fbOMBktIGwYSOjB+arPlf/PHPlLh+Peg4KtGt4w
 QH1Gv0Szry8RsEhJDmIU14yVmOSIIIfjnL/9qHit50394/90/mX7IYZ3jtt/z4kdAwsq
 eGeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749125; x=1799353925;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
 b=Yj84tU193qGghkveCtyOObSYU3dL4XFHa4RZ0RZCPQSQaDAyh97nePs6s/Vy5lJYZC
 JA/vgfmwt+Z6mMDk1YKTVnaIFC9mOc2tF6bLgdE/uSSz3vTJeUesXqpwHJNyyLbDgzVQ
 ZFCevLh+f1wk56o9lJ8bw2Y/4oukLneq8CC4Ah7d8SnNruhqUzacldtNCsgUuHzKlymU
 Sk57AlFh8W4z5oDx//zGoOKaKXSrv+jL+7uxpMuU0lWxXOxx/MqaRjNtwJ7X7572owgE
 qyy4jAjgJWWalWjiAmXZ47wHFTwT5sR/C0QJpB6EVzzSFUxv3aoplLVEGB0Ps2L3aT/b
 6Rzg==
X-Forwarded-Encrypted: i=1;
 AL+hErEqIBT6UBoVQx2ip6DQ5qgjMo7FDCAzm3gDLu56UeXukeE0FcoGgHb6nTYPjXrUrqSvSchyu2lYGkU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZpyJO9t+gECkEq8RgBAPkw9Mn6R9sshbMM5I33KJ6k0ofXNuS
 jH1G4lZ0qrxEG/WdUoaSkauysI+9i87mVZQ0BtJMrwkm4Ruyi3etPghV
X-Gm-Gg: AZFdTZfbTKw2bimS3/eFPEClegtmz3GpVU7/nHFn6p6z4OLSHCqyUnyHH1+oHxzhqpG
 UUeI48r2I13iXLen8xtfWlPSvL4hEtYKdKmFpCuu+CCi2++S3KFEn0NLSzV33h8RF1DoIJeixak
 8s6Ultt+bL0lk32TBE8caGgZvLuGduLMW9IFWo9SAhSXXG9Fy80WeSxLhYsqVF6rVYCd60LcgxW
 ewm5yPy338D+dcFmZ3+SPZMezwZJ8vzZahbthZgkVYZKCk3ddEblGqidgkL3urYz+cnKS4PrD0h
 NZXtiEpYQDjSX/vsy/HloLNLTeERorNRz8/E8J8Ufg/9xIuDDEmc6RXlzOKoBVbt7c4obC6PF6D
 qgDkynjOL0I0vfvdV/bS8745vMGE9BnxzlMwe18g14LS0FY6HuHr6BN5rvORa9+5RQTUSkkCt+g
 FJJqMS+i5Kom/o6JlNKs9cxBz+gg1wHKVA1+1XbDO/Djloz2nvBDX0dn7nQ2uyDIBykROOUc9HP
 jvoTqKnYVZQJ5h2NQSJSVFWI3sgLRl8d00XdQs2pjhpf8selTstDgxiv4fXlr+reaF4jtdpLsup
 aEUC8KYflnvS8Ne4eVziMMNrvJwG/SJDxMvi+EembWU0p4YeZGdPBZ1V
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id
 5a478bee46e88-38b182e1c5fmr41968985eec.19.1798749125327; 
 Thu, 31 Dec 2026 12:32:05 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d372e570esm60555160eec.21.2026.12.31.12.32.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:32:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/exynos: clear runqueue_node after G2D wait timeout
Date: Fri,  1 Jan 2027 04:31:58 +0800
Message-ID: <20261231203158.3229135-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When g2d_wait_finish() times out it resets the engine, completes the
runqueue node and, for async jobs, frees it with g2d_free_runqueue_node().
g2d->runqueue_node still points to the freed node, so a later
g2d_runqueue_worker() completes and frees it again.

Clear g2d->runqueue_node before completing/freeing the timed-out node.

Fixes: 134a0fe98471 ("drm/exynos: g2d: wait for engine to finish")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dde591 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1004,6 +1004,7 @@ static void g2d_wait_finish(struct g2d_data *g2d, struct drm_file *file)
 
 	dev_err(dev, "wait timed out, resetting engine...\n");
 	g2d_hw_reset(g2d);
+	g2d->runqueue_node = NULL;
 
 	/*
 	 * After the hardware reset of the engine we are going to loose
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

