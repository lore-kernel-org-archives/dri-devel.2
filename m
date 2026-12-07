Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1CD606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEiUgtlg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C76F10FBF7;
	Tue,  8 Dec 2026 15:44:05 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1AA810F4EC
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:19:11 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so1533272b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663951; x=1797268751; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
 b=nEiUgtlgrmLtIAYGeYFLDHBgXM9ZgWFgtjHVsL6MaJfQ5V5tfzBxWeS/wpTvMmHPAM
 bUVy61PCLQQx5f9kLFBH/v+WWr+zEdJ+fiVOJYzcH+VyJo6T4ugc0sjhcKjU79VERN1r
 NgLsH+4advY717uruxNECIbSyVZ4LxctapjXJ+TQ1m7cGZcMaY1IbtwrnWnEh5uq0uUv
 TK7dTc3ZLArcnguS9LP1TcjQQVMhIjFaXWs0uXHTveRnfy+8KU6baOrJyD2MGlDGCRFE
 HEQlDyKiNtVzmVby399X6JL8ml9y+JcpJrEdANjk5yA5ExUFnK4nVt0TCMxszOZnemIE
 ORbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663951; x=1797268751;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
 b=dlqRre9AQmyw+POA8qTzY+V0u2j9rfwISt0CDUO24IzUpu1sGUARSA2g3BZjuq6tNT
 Y4pCHbZuEuxDNY48Iu5UdwFpEOaRrAoIzRQiXAslmc1EP2LQIwMb1E5nCi0MBO6SkSYm
 3yXm6oOr4B2TDLGXeSB5lCZOlCukecYJHF3Vy1dhsUBKBhTSOHxOOsdJTNNtRi4IpPzT
 AOzo9qui4po/RHf8xz31JKYT1s196b96fbhtUlae4PsXvF42fQiEdYaRxT5taf+xGhaM
 TiebtRUPwrgdaedNwsBDNjtPY/jExSwXYGvLiEmA7+M1+reo2v9IMlR2x+rFuAuDqe/X
 D9Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErES9Tiid5qo9GwwP3D0F5zCXgwyd9MDjo02OHHfuCBC9a3yol4N5crqoDgm7eDzCagywN15pasU/7s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Zipn8+222NbgHtOSQiv/foCY49ilyozOHue6VrhszU1opOwVV
 NIfrSp3Lq8FHVCIT2yp9NlF8dkGcDG2AR8vdQT8oRDaRet9gdWs1GPBqdeLg0ZQsMbA=
X-Gm-Gg: AZFdTZfNej9W8SFEtNjlXYdDvH9fTTPdbfaHwRqlWR6bcmI3YH3EI90EIvWmu4b/bhu
 SctJ5IZa0rBPkJl9dNIoh+naZ5y939+AbOo/F1Tsb7YbA12cE+imNHdaKes7M15nSuHuTmxGISo
 NNr3kwkkN94S7hoVXqWHYNNht2R2zyw08kEz5jrdEpHZTCtiJkjvGAWm/f8H8U5rPgQkmcn6ZPP
 R0UavHwYVHJug0dysnugO6856OtOEacZ5FNbdQwkmrnZhOm8GFf3gW0HXc1xlJ+CVAYLkxbnt55
 o7UkBzDyMECM7qMxhbFhYiiEceSeNW+jwexktgrzLQg/Xf4B32GCB7gT6it6/kyRPljNlD6GvnD
 XNxsZ3PyAOczmjDlWhSwT8cY39+TlOPRLLAcxjo2A7RSZVvVw2Cr0urBLYMKCWTaqIUsX30D7PL
 4GFnKatYB+8Vpnx4TevbE3ykWQYh7pEi7azvZ5Juc2kcwjJ1CfLzRF8HjzbLDDYb4xz2az1xDjJ
 cghR0qsMCf+2H5Dqbu1zUnQafxM8DbPS7Ecu0qGjxOOPWL75hrGx4aQUEWVvs9NyLGK7CWOBUuQ
 xqhU0NnCtxet1vE0WnbiATZQH+OpBlMUY1HSmT8fdbMzcAVcDKIkk00VlcsaGVFv7mjqySrobUS
 Pq2vqTggOtGOOSVgqamIetfoWzAtEku1vobyGyXlFGfesdznZMCZRbq201dgs6572
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id
 d2e1a72fcca58-8de2e3dc402mr8909182b3a.48.1796663951207; 
 Mon, 07 Dec 2026 09:19:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com
 (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net.
 [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e03a36398esm3382231b3a.40.2026.12.07.09.19.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:19:10 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: linux-pm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:18:25 +0800
Message-Id: <20261207171826.59058-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/gpu/drm/rockchip/cdn-dp-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/cdn-dp-core.c b/drivers/gpu/drm/rockchip/cdn-dp-core.c
index 335177aacdef8..6fbd2fca16533 100644
--- a/drivers/gpu/drm/rockchip/cdn-dp-core.c
+++ b/drivers/gpu/drm/rockchip/cdn-dp-core.c
@@ -107,7 +107,7 @@ static int cdn_dp_clk_enable(struct cdn_dp_device *dp)
 		goto err_core_clk;
 	}
 
-	ret = pm_runtime_get_sync(dp->dev);
+	ret = pm_runtime_resume_and_get(dp->dev);
 	if (ret < 0) {
 		DRM_DEV_ERROR(dp->dev, "cannot get pm runtime %d\n", ret);
 		goto err_pm_runtime_get;
-- 
2.34.1

