Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FED7606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsIwkrfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDe2aLCK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1BFF10F77B;
	Tue, 29 Dec 2026 15:49:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD1E910F773
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:44 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTFVq9t2564453
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=; b=WsIwkrfQS4BHWTcu
 4pCIhq5aKOOaROIMIoFErZHrdl9pIuckX6KdHD1Y+XZGL/96WC+yrB5kLfOml3I6
 St4INrYFASinx0adaxf1Anph1/an9qyMFaM7TGesgLq3+mX+0c2FeMS9X5tG9Khv
 evu6v+uZeWRQwuY3y8pmZhUkLlaZA4dsZtk/v71oRbfHuWMZUEKUL7muT3cUvV1z
 IhJAx43uQ6LCWB66+zvLm8x6NhGNswo/Je3XrsDnupesI0Y+D81d/WaivTuJayLZ
 lkpjBcWDwYNvaeuLf2UmBH3OceGOJMmDMzRwdPysOGqc1MhqaeA9HJ3KekxpRDQH
 1e5Ryg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd3kaq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bbd9ebc831so4685527a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798559384; x=1799164184;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
 b=XDe2aLCKPWBn16A14ywWzWXM8BzKktoxE95Chu74gf4vQLgVnLwgy7afzcmeysmyq5
 zosoU5d6nescVpyVzjkyql5+fOQMyWHW7daxQvMhB/BFwgVQV8LH8P1N6zNTaEuShRVV
 /85iCaj0v/hfoFHpQG6a/W/fNSIoCVdztAgDHu8Cvs2fhMrEoeB3meKBVz8aIESIDgbl
 lvfyMfF5xf0U1KMbUMjioQbg3C8pGl3pBaDlnY9/hOFg54EH1TEsLfGjXBWhHIAIERV9
 G4+AJLhZv9GDa22Ri6JZORuzukCCnhU2ChPW45FDCZtXxDOstCvnzDp1mlAuEpyy6aPO
 zoFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559384; x=1799164184;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
 b=QHVGDvTJn3JjoAJtc/W3mTLCvm+05sP+bMYBqdNyf05STc7KKpOFUrwihThRvti/Wi
 8fo9C7QDEhDKdt73VB/Pw+9m62oC6dtGTpVphK/4/gcYBp/v+OqXjuyHvwpJfBVIvDXL
 x8vwUjk6zH2BxmhHhZVXMAO9MFdrD62et5MM7lxnjtNJoUJqXgI02fOE2zYwzTcUNy6o
 05h3xbrD9jBVqeZ5zGlN9pJr2Xr9lVnZ165b0c4aaVYRRzDk6BOWzx7gBfBWcYMH3RWk
 YEwLg/sx7+gr6RCPW9TFoBUtvybZFYAYcS8WNdxmF61OizybBRsKfX8CRyqOICAJG7AG
 37rw==
X-Forwarded-Encrypted: i=1;
 AL+hErGn6RUXD46Zejg43ktQ4qBRm0d0cxP5jzmR6YM+p8tq0TrNvpBsBZfPQv0kLX8fBVsVbDCixNI2kwI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGT4OrVGnCunyw4bJqhKcOFismRnKBQ11oz914wMPrj7ZnFKPHq
 vN5N2eHc/LP3KRSSQUKkvljPrDfhzQCc8p4LWjXGaW2qNp4apENLZXm3tPV3wE+ISllPV+dRZjG
 6ehQpiVpkWGnItx1tUa2XczF0vv7QfhZZ4vlgkPOjWCHr4Bi/5GEmPueCJjzFza+/uX5z7Go=
X-Gm-Gg: AZFdTZebxQegNrocujJ0QYQY9SX+BWqrxRyi5LbMVsJrnAwMVrRGwfPab/G1Je8ydJS
 IEKvCb75sL9WKrzMR4N9IO1xqr2YHJkWCP77AB21cJSZYp1Ps/dPS62RVfibr/rnOFQkST05I0I
 lqPqIC56xDw2WRX3tqR5NYU+zE1mZXZlxPlxblCf4/gekLSNBHPtj8x12tts7j35eUzQDWbG0Cq
 Sj8IoO/9+w88KYiDz7imS5DBnoSsGOn3sImPsr9vUAh7gB8+9c8gx38RW9DDqnI/im8HNkMpHG+
 Xj56jmorg1+5QMi6ooM7Atzr4SiBggZCt0W6R3XTBoah7FoZLFC9pDR1HB8x7n5mqI1hgJJ2sZx
 FLhJPvr9EL6wy6PxCoiwjBKPS+6EjA3qvaK/Z9ZFC3YD8ybrseOIIOJZXfP8T3rJlX+8pWBKxCH
 vgWXKAlvcHgA==
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id
 98e67ed59e1d1-3bbbb4515f5mr18324772a91.19.1798559383466; 
 Tue, 29 Dec 2026 07:49:43 -0800 (PST)
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id
 98e67ed59e1d1-3bbbb4515f5mr18324745a91.19.1798559382950; 
 Tue, 29 Dec 2026 07:49:42 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:49:42 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:20 +0530
Subject: [PATCH v5 1/6] drm/msm/dpu: split modes a single layer mixer
 cannot clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-lm_fixes_final-v5-1-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=2919;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=P7ZYoaj0DVO5ZxaiLf2ms8L59ZeFLeuGnsYMoM9kdUc=;
 b=+eRu396lbsmOUOgX28RHF4uVyX6lOaJYy3pgz1mzSsuzhkXy9JlDC9htyHHsuTquIyfLdmMNg
 7Kemdq9cyqqCrv2jhRJF83nfNOin5csmIASK1A8H83ZHV7viAF+ICde
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-ORIG-GUID: wZVI7vKFVtLUNuAtu6iGOX6DJshzZAtV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXyyNk5sEv0y4k
 1Tf7wAhOGnhbs8E4B0mPupQBujrFLsMM03JhwKY3MpmvfK8zBzFIgZteB8K1Y1yghqlpdCJEJZR
 eHScD5ZqHrtzqQpGAgcg6+EMbSpnFzs=
X-Proofpoint-GUID: wZVI7vKFVtLUNuAtu6iGOX6DJshzZAtV
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33d698 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=hBLlU2GVctrw3cDPktIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXzyV27tb2pqbT
 GZqv95Zoc3xSmCDBddiUCcI2nESwej82Hb8MCn0FOvobooqYPCt0U1rJ28pbCHKVWr4UQSpVrtv
 e1VPeb9rWb43gGKTal4kPE7YUvbPU0Bu7Gr4yjUpPEblqUdZLB6bbWBOGNRRLuu7YIXyIc0aQHr
 nDMAIz8VgWxPM7bwb0y3FE+FHF9JIGvTLTg+toxuw8MYAghOgIBTUcpYqBsEy2eZ1EuKTcyNg7x
 gwVMdgE4B+dK3pQXSEpKMDv2JNMxftl0yHC8iqSsxXZKcT4pbjICj9YocxD6894V5nCFjiGfKtD
 DQqDEcavXrt+BApRTOtaXKzLVRrmJvLDedlEpnpBXUMqLFs0FJFe4xNnD39LW7eX/L+xT1fE1vp
 nBqsDgn49P9g/xzJpTqxWBncMtKkgXyuE/+AypYOF5nHZedW6MA5SFzESGzZRwOhJkW567xO9Qw
 8p27qETIKI2Sjum8bwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The layer mixer count is picked purely from the mode width, via the
MAX_HDISPLAY_SPLIT threshold. Width is only half of what constrains a
mixer: it also processes one pixel per core clock cycle, so a mode narrow
enough to stay under the width threshold can still demand a higher pixel
rate than one mixer sustains. A 1080 wide panel at a few hundred Hz is
enough to get there.

Such a mode is currently given a single mixer and then has to be clocked
past the maximum core clock rate, which that mixer cannot do.

Factor the decision out into dpu_crtc_num_lm_for_mode() and have it ask
for a second mixer when the adjusted mode clock does not fit the maximum
core clock rate, in addition to the existing width test. Modes that
already fit within one mixer are unaffected, so the only decisions that
change are the ones that could not be driven as they were.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index b6ef9746c2fb..241e0e5f1043 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1387,6 +1387,25 @@ static int dpu_crtc_reassign_planes(struct drm_crtc *crtc, struct drm_crtc_state
 #define MAX_CHANNELS_PER_CRTC PIPES_PER_PLANE
 #define MAX_HDISPLAY_SPLIT 1080
 
+static u32 dpu_crtc_num_lm_for_mode(struct dpu_kms *dpu_kms,
+				    const struct drm_display_mode *mode)
+{
+	u64 mode_clk;
+
+	if (!dpu_kms->catalog->caps->has_3d_merge)
+		return 1;
+
+	if (mode->hdisplay > MAX_HDISPLAY_SPLIT)
+		return 2;
+
+	mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
+						   dpu_kms->perf.perf_cfg);
+	if (mode_clk * 1000 > dpu_kms->perf.max_core_clk_rate)
+		return 2;
+
+	return 1;
+}
+
 static struct msm_display_topology dpu_crtc_get_topology(
 		struct drm_crtc *crtc,
 		struct dpu_kms *dpu_kms,
@@ -1420,8 +1439,8 @@ static struct msm_display_topology dpu_crtc_get_topology(
 	 * enabled. This is because in cases where CWB is enabled, num_intf will
 	 * count both the WB and real-time phys encoders.
 	 *
-	 * For non-DSC CWB usecases, have the num_lm be decided by the
-	 * (mode->hdisplay > MAX_HDISPLAY_SPLIT) check.
+	 * For non-DSC CWB usecases, have the num_lm be decided by
+	 * dpu_crtc_num_lm_for_mode().
 	 */
 
 	if (topology.num_intf == 2 && !topology.cwb_enabled)
@@ -1430,7 +1449,7 @@ static struct msm_display_topology dpu_crtc_get_topology(
 		topology.num_lm = 2;
 	else if (dpu_kms->catalog->caps->has_3d_merge &&
 		 topology.num_dsc == 0)
-		topology.num_lm = (mode->hdisplay > MAX_HDISPLAY_SPLIT) ? 2 : 1;
+		topology.num_lm = dpu_crtc_num_lm_for_mode(dpu_kms, mode);
 	else
 		topology.num_lm = 1;
 

-- 
2.34.1

