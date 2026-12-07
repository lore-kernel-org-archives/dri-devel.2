Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78923606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOUsiPjo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2F0510FBAB;
	Tue,  8 Dec 2026 15:43:17 +0000 (UTC)
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com
 [74.125.231.74])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3946E10F06F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:43:14 +0000 (UTC)
Received: by mail-oa2-f10.google.com with SMTP id
 586e51a60fabf-4c0ac0ab3baso706613fac.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796632993; x=1797237793; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
 b=dOUsiPjoZiYu5dw6GNisPPFFWR5oW/UvB2F12F0F971w5Iah3M6IttWTRunIK5pALz
 nnc9GFM8ZGwyPdKvx6Cwqn8M83Kcnvp1e1g5LZby6tN9g477EKcxcEDbpq7IxJeyjV+l
 78KdrTWl2ZNY6FI3Kbp1FtVHdgYPSGYeAwU4yukrhSx9DO171OiW9mPFi7vGxzQeLWe0
 Eo75sPyXAHCT+MwuZFXqdF+lGgNLy76WW0pRsOhEWwIB2q9a4hzGAvXbvdkPTUM1k1Jb
 BJU2PjQ2qfQhL7GrLfioSbDH27HnYneQWm8nh71WVRaQ0fL4budsVCWv6qMyKJtsRLMY
 tQCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796632993; x=1797237793;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
 b=KTMid/NvA28NVKbYZrm6lQZcPVY2hhjlIxA8nakNO6DhEWn6F9rTf68jL8vs8jyNui
 uXXBcIJJbeR5na3IHCJ/Joqn5WARwIBRr2HEtRJDx0qac6fvLcrsCtZeinMr3KKt6G0K
 rZcWDcvppyoIlNE6MMERTnwSoFl9vhTddTFXehc3SKsVxiuNa5KiydRfnEFKWuQlFmpL
 9Ax3E7X16xqfm33/qylfx8GIyg5VUTIInkFe988/gvBpJKQQIb3rR781F9vHg0FKv+1Y
 ZddfRINV0og1H1Gj9qcWkuw/eB7C9g1YCZQAt0El5w7jaIxepRClVfq5aUUHvs9kHAn+
 lQtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEA1PZB3O6WmhgNYCTalv6di8QsU02vC2sPIDM99kBri1RYpgu8sPgo53H14xGp/TJ6/9kTjvo29OM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7HNLP2WICu9XGMXZuZiWybv2YYnqXHy4lK7LtanEM/P8NgkuO
 zR8lLnQTtg8jNkhCKoCCGZHPy3I8a9v/g+XW1rJJx2Zk0ItjBA0oAiWL
X-Gm-Gg: AZFdTZciMTRF0dNWxbf2nRVBzAwdLCGW0Mip2JSUnnSCYip6Y97cisV4QgnwQy/T2XS
 7pqIhffsw4gWA4trN+rv0WXzq+uqj0gSfwgpY8B8EpqhvDXRvQ555WDlViWYrJ2fv4y9PNRd7EW
 t1Oq1qKTV/lLD8oDpbkKCLyoQmPzZdXVRCrMKY1oHJmU89cK8FVDr9e7TZf5xVTgjqexk0Z0yb1
 4n2TWJ6rJ6phD63gXj5N0C/L75unjCGkvRRVJXFm8gdGY+dY9MrGfuL6IW9cLwFb6raWkzJ7ZoZ
 OOXrDdOo5f5af3Oi8BrLuTtrCzWWizDphERRZF5t744VZNwGiCFs8kvwWcoL0/Awa2N0T55L5/u
 paPnzsyjNY7LaQ2IQbOJ9bMoVk+sZHlZ2fP+pgQ/6MQJsoan2nIt4Hx8yLNES+5ZqfE8lp/canr
 UBOle2P+0uYqknpZ0xG9WPBV3Og6IdnjJHHVKYr8Rlbgzmb2lyGWsCZvtTY10eYJybQeoQUAFBy
 muLXR4ZNUmj/F4rtkzKoyThCw6KzJUduQyxRZdJ3ErD1taGHAB99eusmdA6sj5E68dHXmVwZFNw
 0IAzoZmS2vgQ4Uv4GQQMNeN/ZMZUBOKGNyVCdAEpi69ZnA==
X-Received: by 2002:a05:6870:2247:b0:48f:e0e5:a1ea with SMTP id
 586e51a60fabf-4e3d7bc3696mr7935605fac.47.1796632993189; 
 Mon, 07 Dec 2026 00:43:13 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm7434387fac.13.2026.12.07.00.43.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:43:12 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Lyude Paul <lyude@redhat.com>, Lyude Paul <lyude.paul@maintainer.cc>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: Aaron Kling <webgeek1234@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/nouveau/clk/gp10b: synchronize initial pstate on clock
 init
Date: Mon,  7 Dec 2026 16:43:02 +0800
Message-ID: <20261207084302.72706-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In gp10b_clk_init(), the GPU clock is initially programmed to the
highest performance state base->func->nr_pstates - 1, matching the
BPMP firmware default.

Because gp10b_clk provides a custom .init callback, nvkm_clk_init()
returns early before setting clk->pstate = -1. Since gp10b_clk_new()
zero-initializes struct gp10b_clk via kzalloc_obj(), base->pstate is
left at 0 instead of matching the programmed state.

When gk20a_devfreq_init() initializes devfreq shortly after, an idle
GPU requests the lowest performance state, pstate index 0, through
gk20a_devfreq_target() and nvkm_clk_ustate(). In nvkm_pstate_work(),
pstate != clk->pstate evaluates to 0 != 0, so nvkm_pstate_prog() is
not called and the GPU clock remains at 1300.5 MHz instead of dropping
to 114.75 MHz on Tegra186.

Set base->pstate to base->func->nr_pstates - 1 upon successful initial
clock programming so software state matches the hardware clock and the
first downclocking transition takes effect.

Fixes: d5603737e7ec ("drm/nouveau: Support reclocking on gp10b")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
index 7fa8beb951..1e26b1f962 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
@@ -23,6 +23,7 @@ gp10b_clk_init(struct nvkm_clk *base)
 		nvkm_error(subdev, "cannot initialize clock\n");
 		return ret;
 	}
+	base->pstate = base->func->nr_pstates - 1;
 
 	ret = gk20a_devfreq_init(base, &clk->devfreq);
 	if (ret)
-- 
2.56.1

