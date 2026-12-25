Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00392606A329
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TalNInsV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F75710E877;
	Fri, 25 Dec 2026 23:25:23 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 248D210E7FB
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:16 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so27388305e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241114; x=1798845914; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
 b=TalNInsVpVgeDd0hVHtUa9HqZ2OCTNaKSpm3Yn8tUIjGaWHSpDwn1tuhoXGKiC33lV
 pFKkFLYtdqGEjd0MWjjtHm4IqDXPH/k80gf4gouOdGYaFwDLZBTYXMqMaIt779ThPFkT
 HVXQOLeuS+ba4jM15u/qxAF5l60OQ5WhCskTVhS2J9acAKRcyV54h+FOK8g+C0velCTA
 /xONfDKf+WdEy3u9ZBKMzXmX9UnucSYQriWAEoUYRA26ZGCnTD8xQxcoq2BiH/teHSgI
 VFdpfnuJTvGpwCSdsCbhuJdNeH+eSyT8n1ZMDhSjT3shPHei1inrzW3BZ8OxYzZKev3W
 6iig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241114; x=1798845914;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
 b=DnZ+Su2CAD1xUp6V3lujsvwmuG67p1tu7vqQZKsFyw8y6ppnA6OOWsalqSbr1OfqoF
 yjSZ6Unm0x5hlfXFcLd/GaEDB7iE6Brql7c0M/cEGcLyQeNW2lMtzq1O9wm1OR6LdsZI
 puBvlUskmaFRhmF2oA7MGHbKQvogUtEJ8hqh/YyoCb0pH8mXKY9IBMp0O/IuerW43dQk
 Qomb0CbQpof4GIJbnbOe/vZ6/VAV8Oa4T3+3i6FGl9OrJlWEYoryP2GfsE06ig9Nj/t5
 KK1EM9ubC1du+n/gcVQWJNLUJfNQ5krglZDxh+Uj8rjaN/TG1xU2ikJfK4r4ig8Ls8pY
 VU8w==
X-Forwarded-Encrypted: i=1;
 AL+hErGC6GY7tSC2X31XPrBKC312eIrbiimBvMNNO/L0vZLhMjRzE4pHdiP7iV3cmb4bo9xr329c4cbBA84=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGo9bFhVXpd6ghIi5+7SXbQunTOBC1uuww9124U2Y6zjP6nB8eS
 tdh2F2EoqcS8cuTMkMrQRFBWQNoyU+KUB8Yeml74ApqoBpyn84U+388=
X-Gm-Gg: AZFdTZdTz7qUrjEqAIUREB4ICnLsUqmS/D1+NPX1F/GzZxF+XtnLcgdOsn99gRDaLrM
 gkZg4IbZyuAZ+/p+dQLrdvm6IO74KCm2hyvDhGEj65rZP+q9jyjZf+XEAEM7lsDKo9dgdaYxPIK
 GX+qJ2EXptF90gmXglLb9r7R5+l+rT+59MfD3sh2f+hVjtc4jxIJ6B77fJ6/nkksShOriAsGm6Q
 RkM4iS8aku7r2SXgdqACZgIvgNbuGF3O6f9Kt3reS1LwJxtk6frPyJjEUCMCSkxAG3nRzVFh+4W
 yWoae8fBiZ+XZ9oHRpLpPrTsxOixQFpQy+fSBN6O8KkiNZNYJwdF7ID8xLAOcp1U9+YKGeuwR30
 ePSVjuZ2FDutwH+cG43hOFu0aF7/u6Vh/tt1b9dGH+7slGj+mODC359XL7EfD2Ij4H4UaAirnXg
 W3xtuGKUUBnD4w7Z0GpiMmz+vJPlXNGYJV8d0XCxt3D0k4IreAWABsT1XFz23Dim6M5gct5EAOS
 exFZypsOBZzT25ZYUAmHPZ8ZLuIQWtbEFZ3zcETvkMIrLm5SSinn4NMY782DNCakS3SVMExUCve
 WCtCSnehT17EsbYGqJAZDguTEnfYfHoTZe15wrx9fgJO61s66YEJcU/lVSc8DmXj1N/KpDqNW5t
 vGgrKfw1on/a3Jylh/g==
X-Received: by 2002:a05:6000:98b:b0:4f1:4496:b25d with SMTP id
 ffacd0b85a97d-4f14496b334mr15075242f8f.2.1798241114449; 
 Fri, 25 Dec 2026 15:25:14 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 2/5] drm/msm/dp: reset cached link_info before reading DPCD
 capabilities
Date: Sat, 26 Dec 2026 00:24:42 +0100
Message-ID: <20261225232445.23102-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bc7bad5ca3b1..fb494efa7c7f 100644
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
2.50.1

