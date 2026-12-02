Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA743606A688
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxKkJ0T2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B86F11266D;
	Wed,  2 Dec 2026 23:46:59 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6173510EB37
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:46:53 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so74182125e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255212; x=1796860012; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
 b=xxKkJ0T25wgFf/jrYcTHYXmCEYVmF1P1iXvFVbO3iXpxP9vApEIqLVVAOlBLIuB43K
 NZbaH0GZvgsZ/w1tTbIk+15VUtrgRjlcQNU9F+yREXJQQEOl6fd6lVadsg8cXbtX5d5z
 MWHQbtmqb/GbUAln1+M9gcjIltr8ZKENh5V6kdWpYuh3ihHzJnV24RdesbW38xqpLUXs
 95Nz7l6mx79E1Y1RTYIHnL/q0iivc2rjSnQXNDHY/BAk5Hn7p/I3lDK3bjEi7Tg639hI
 9QWT9dw8j8vRs5lbgnBoJ01Q+nf7nQnZYTVZSSp/+VDYLtriLWZR2/6NaJi2fAqXfp2K
 DLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255212; x=1796860012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K+81Uiocp4dxkgsx2JTIwt2UK6FDgoo8FjodVxd3QpA=;
 b=bYSOJ7mMXF5wYckY2mk5tOJ96uwxOF72eA9EBW8SeOVDMCPmz9rVbBTTYeS0gr17nc
 utA09mJs1H7TPIa4mtQeiEwqeOyaRDWop7KUSJ65CzWx0R1R+n2a3wALnjRppLzWqKnW
 9FeN5cOmeLczc9gJimeb8IeWEwXkzx4ABMHsYmZ4cSCMuA7707kIHFLNrCC4oDBBWuUx
 lLJfjsFabDhfE98+aP5VPPU5mWgKqMYtEjCgobrBmxvV6HKWEj0pyQWw0b7AjfQPwzj2
 gNH4pNhoSMA9Y4hGQl7w77p3rCncFGWxNjPA45A1x7QoaYPxrDQ2HRFkvghCCWpM9NTH
 pV8A==
X-Forwarded-Encrypted: i=1;
 AL+hErFIrrWI3UkIA6RIKNkqAo5q7BgcTHpeh97mqAYxypxa45yyky3rxmbyyWhz7LuKXSkV/dCr1R2SU20=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9MRNhvECPXduOVkV8dm3ilRcvWOLIjRjeCL2YZAL7DjswLiXIL
 isZTBM7fFqy9EjqzAjrNN1RpOGSIY0chzuuLM/Rb1rjnP2JJgHDqssw=
X-Gm-Gg: AZFdTZfvvuzls0VaaO186rNfQJAjj4RcRvPluVXMNtOJ0+Hu7Qm31wmtoc5wJTlInIQ
 YFOCeEtB3BZ7ofMUPCsvbXS1q+VlQ2lueEuYFN7Kfc0TvCvxxhSpSS6aLi3Kk/yUC3/u2SDpbNf
 yY7vtGQze/qVIur5n9SWPL0CcNASG/Fl2vrlaHxaMgIYrDSLil/VZxbULkaRwCQ5t2yZRHwYq29
 T57Zv9RHRf4LUWRX3bnoknUuC8YNylVh9ZoHOIp1bco/XcPnKlcrgAN5fSC3cP7gLh8omo9gmbj
 eaFjFg7I1GowSDPPj580FaqgNONybe+ZEhLvwQ+M5Bv9QVY4GVFM/inRx5kfy7NipudBx6RkcmK
 jWhW4F6+G6ZN9Q6Uvdvexax11hFgNH/VP18KkoKE8Yi/zCJ25atFpR0GixpL1XgbecwE/GCuBsf
 BQRfmAd6KKQt4GFoAm9GLvKm9QDcZhD5VzR86OcvDT6vHxkYuqATfkS6FRqOGDaJgnNwCyztpHX
 je0rjw45ju/zM5ezpooL0j9NT500g/EMQv3m2owNJBNie/WIOLZl3s/e/tdxFPhl9HG0//psZ1k
 tYrgN3xnz7ip2WbCDOiGygO16LRQGG7Dyt4QclnlrM0LxGObF9RrRVYz2A9gQTvee4joTGfs/5q
 zElhK3Axb61TG3lc=
X-Received: by 2002:a05:600c:a087:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bb887fe887mr821557025e9.8.1796255211565; 
 Wed, 02 Dec 2026 15:46:51 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:51 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before reading
 DPCD capabilities
Date: Thu,  3 Dec 2026 00:46:31 +0100
Message-Id: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
rates table") guarded the drm_dp_max_link_rate() fallback in
msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
SUPPORTED_LINK_RATES entries take precedence when present.

However, link_info is not cleared across hotplug cycles. Once a monitor
has been connected and link_info->rate is non-zero, unplugging it and
connecting a different DisplayPort sink skips the fallback and reuses
stale rate, use_rate_set, and capability flags from the previous sink.

Zero out link_info before parsing DPCD capabilities.

Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index d3468b73fdc3..e633afdf2b47 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
 	link_info = &msm_dp_panel->link_info;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
-- 
2.25.1

