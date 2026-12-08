Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ECA606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNicTHoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evAsNiYu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E434F10F98E;
	Tue,  8 Dec 2026 11:07:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B30C10F97B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:39 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8A8Bbr1190049
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=; b=TNicTHoGIqMEiYMP
 jtLsaYA33tTXah6vzN8UQwqxwdkCiITR+GV98285spQCegobxPiYQKTJAb/ZlEbK
 D+YDESuQmkhtRqcuwTm4STypnsqEmcz06IN8z3uBWS2Hp2dQxWe9XM1rnQTow/TY
 wC+9+wfJ81srLmUpTUmS6T709Iib5i0n2GAtWJqGN7GgL0Axq3OI454eN+K6u6p0
 V8yP2C+nVJ3z0VqHioxfPLF1+1K1OjzsLAnjjcwav+P8xR6r0CLqp/0640etf35V
 ktKqlaRVsaWe+fylWrspvfLfr2W3SFgJ+YaaStVhV/u109Row/lHbw23WbchcT0L
 KhsL+Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99r3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a7d3639e1so729398485a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728058; x=1797332858;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
 b=evAsNiYuN542h8ALKcZhrL7y4J0NCWLfjr7y6TqiJs7dIVmLdiqbJ8uRapRO9l0hL4
 DhddzBvFooEojx9XBWQfVuhdal7ptgyo/d2wOsnlfqgO/wnglYtqzCVm0v1eCklm8TOL
 NY6f2ZKtY1a1SNlFTwdwtAxErIuKVsxyJWrUJQN0Ch57vNlsT5pveeBhAR5UluHH5Cgr
 peytlxccP3SO9KSi+qm4t+71cvCNg6hw7gy5n4BdkhFEfUmql9mk+ZJt7CkOCcqD1fl/
 OY6dDWNyJX2KC3Y1jDb/ujuakXY2fdTeRub3+rZ9XD8Gc8eypAqN25mvvehXr1oWWXXr
 Bv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728058; x=1797332858;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
 b=g6aAWI+ZhCmrz2al4mUerepFNl8eKNBzEVZs3D1u91jO/LN8TkbmEEcMoxtTc/D3YA
 1bhroa1p9oFwtRIZPFLxZ9SNG0YiqFSF0dsDXCMvB5d/7tieDsmhjoPv0IPlFIGyRTkr
 zMBLmncnmoIMriNzQPdcOO4rEolKsgUj/zfYEXcsRoZ7Vdb+WyjBXeNvCU2J3ehvz/pe
 wNptJaNM0oJG9nbwYd04t77ejPkTO/5AlLFJgJ8x+bRc1Qe++A3AGcB6SmSmPty6d3Ln
 eP2tiSx4s8/8zKKNqWwWIBoNhdZPuay51+ZD4MfSKu4haLl3cGONR1iVys2TYMSYWwnU
 iJxw==
X-Forwarded-Encrypted: i=1;
 AL+hErF/ikPcASha2A2xSsWUcQ3l4rkS90CHvlk6ChHcAJuvc2wq6pacLECpcXmS43ImsBJK3ty01IVFIvI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/8E+DPpTydQ0NyrbBYZQyAACNVpRBDWpgAgwL5gTn/OhJalq8Z
 JO1hwGYTzqBZq16uuZZh0PvlZbgWsRSsDGEG/aOecz/+ENMPjWIda/kS6LzZwSNiVfpkfrrv7Xe
 8AJ0hQ+4TqEtyxJXIynel0xZJWPjrGzkhwDfPCprXjf1b52t6XHx+9dx5LWrSQ+y+camdVfM=
X-Gm-Gg: AZFdTZeapZhJxR8Claper+MvFtHbFxsMh1kM2LseejldE/J7X3s8ib/IumRCkcI++mq
 pG+rvoSQ1nreD7/Fkx9wyyKs/HMYt2omEoQZk7i2C2rRuB7h1zWFSOB5JtkWq4M5g/onPEGYiC1
 Q9hiRH6G5f4El22PPdvyRR2bsj+JhLo4D9QDiQI1cm1kKJRzc3Zup41SpAt89sF2pDz4uumM52m
 XdEiYRaP7yrB0CadWG1mWqCfTfoKB+84tAtOTCKhow4wSGpTor/4miZdGrxLyq8zOa6ASaLDIRW
 BqpKwjmARXS7Z/pW3+KGqKf5NnpG1Gl/6Uycx/yUpOkYJJi8iYcoKY9zI3rPt2OHv2b/3mo45as
 PRxsOLIbweQ1sAJuT+ZN0SR6TbEWtfumS/UGdzNW9CfWU9nX4aQAIFA4PZjaDTUbVrwEK5ysJAL
 9bQIyKCabXpcqqnJrisT9bnqmWZt9Yln5a38r/
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id
 af79cd13be357-94a82f298b3mr2108861385a.74.1796728057719; 
 Tue, 08 Dec 2026 03:07:37 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id
 af79cd13be357-94a82f298b3mr2108855685a.74.1796728057018; 
 Tue, 08 Dec 2026 03:07:37 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:36 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:46 +0800
Subject: [PATCH v10 22/31] drm/msm/dp: wire MST helpers into atomic check
 and commit paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-22-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6619;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Eie9p4KY//n8b3AC12bpOWpTpA9gUYxbIS2fdr5HUXQ=;
 b=EyglWIMudRRYPd9OBZe0WhZ5m7fYHDvOjbe9I5w3JEFlVK1pBFex7qbpW3wz7s46da0LF+a9Q
 oOnZR7EPYqiDj+hUTNd/fqJZFmi4P3UH26pYb8GXfT060ajvEq9dUyZ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/aYMPoG5ZfZq
 qZc70lBoIls4rtQNlCapuLOdsAHuMphl9XeaHBgxd/iEATrZxVnfZz2CJBcFwLt36id8rTsvv4U
 NW3xB+WpwBJb1qOBHqtHZI5gtpi9ig2kZrbPS7Hfal43z9mSK6EEU/OIZmsSfrZWk+0Etnd6YAO
 vFRMq60WubJwMYP1AlaMcXPSRF0m7PrCCHOLfVffy+qVWHDLRCb7OsArYaj9A2nzDvWjQ/JPbBJ
 p2moFdEuqLoUxraAunSDu0LfA27qR3HnEusGQFIimBNBc8ewoe/Icgj1pohIXsh4XOaQHf5Qd7/
 JWeaAfKpdYoDgio0gRbMR/uV3kTF9beRS6Tuf8EOwjlJ4Y0PPSjsWTcApJxwluyb3BBpfawvOmA
 JOUNWlxoizHD1TtPZ4R7cU2i13q9KNR6uujsUjYUe0pFvjaECAnMdpIyFc/RbiiY1lBMKPKxonF
 LwZ3m9EUR/3HPy8iJRw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e4fa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ix0K3YoO-GwBBfwcAkgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzskUMHWePOUX
 KA5shyF2FQxX0BGqBZQN9dYsW3vQTpAyGdyu0/ZGfhI1KV4yM8lEAs4jhCQgOukzLl0TmzDQYZf
 DlHNAr9XWuLXVGMLaMfE9Ikd8VbknSU=
X-Proofpoint-ORIG-GUID: WXLz7GS6gXpeeDTD7fWX1nhlltUAk-YO
X-Proofpoint-GUID: WXLz7GS6gXpeeDTD7fWX1nhlltUAk-YO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call drm_dp_mst_atomic_check() from msm_atomic_check() so MST-specific
state, such as connector and topology changes, is validated as part of
the atomic check.

Hook the MST helpers into atomic_commit_setup() and
atomic_commit_tail() to support non-blocking atomic commits for
DisplayPort MST, and ensure MST commits properly wait for dependencies.

For SST, non-blocking commits are already handled via commit_tail(),
which waits for dependencies in the DRM core.

MST uses fake encoders for its virtual connectors, so the atomic
helpers cannot serialize a modeset on the physical DP connector against
pending commits on its MST topology, e.g. an SST sink being enabled on
a connector whose previous MST streams are still being torn down.
drm_dp_mst_root_conn_atomic_check() pulls the topology state into such
a commit so that drm_dp_mst_atomic_wait_for_dependencies() waits for
the prior MST commit. Its documentation asks for it to be called from
the atomic_check hook of the physical connector, but that connector is
created by drm_bridge_connector_init() and offers no such hook to the
DP bridge. Call it from msm_dp_mst_atomic_check() instead, before
drm_dp_mst_atomic_check(), for each DP controller with an MST manager
whose physical connector is part of the commit. This covers the
connector both gaining and losing its CRTC.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 37 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/msm_atomic.c    | 13 ++++++++++++-
 drivers/gpu/drm/msm/msm_drv.h       | 18 ++++++++++++++++++
 drivers/gpu/drm/msm/msm_kms.c       |  1 +
 4 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 7e96339f95879..d0cb9f9434080 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -9,6 +9,7 @@
 #include <drm/display/drm_dp_mst_helper.h>
 #include <linux/pm_runtime.h>
 
+#include "msm_kms.h"
 #include "dp_mst_drm.h"
 #include "dp_panel.h"
 
@@ -631,3 +632,39 @@ unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display)
 
 	return mst ? mst->max_streams : 1;
 }
+
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(priv->kms->dp); i++) {
+		struct msm_dp *dp = priv->kms->dp[i];
+		struct drm_connector_state *conn_state;
+		struct msm_dp_mst *mst;
+
+		if (!dp || !dp->msm_dp_mst)
+			continue;
+
+		conn_state = drm_atomic_get_new_connector_state(state, dp->connector);
+		if (!conn_state)
+			continue;
+
+		mst = dp->msm_dp_mst;
+		ret = drm_dp_mst_root_conn_atomic_check(conn_state, &mst->mst_mgr);
+		if (ret)
+			return ret;
+	}
+
+	return drm_dp_mst_atomic_check(state);
+}
+
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+	drm_dp_mst_atomic_wait_for_dependencies(state);
+}
+
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return drm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1dbe0d3..0a36927695089 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -207,7 +207,11 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	if (ret)
 		return ret;
 
-	return drm_atomic_helper_check(dev, state);
+	ret = drm_atomic_helper_check(dev, state);
+	if (ret)
+		return ret;
+
+	return msm_dp_mst_atomic_check(state);
 }
 
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
@@ -221,6 +225,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
+	msm_dp_mst_atomic_wait_for_dependencies(state);
+
 	kms->funcs->enable_commit(kms);
 
 	/*
@@ -322,3 +328,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_finish(async, crtc_mask);
 }
+
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	return msm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 0c1a3c975c10c..f922fb3739eb3 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -211,6 +211,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 		struct msm_kms *kms, int crtc_idx);
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
@@ -368,6 +369,9 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *enc, struct drm_atomic_c
 int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 				   struct drm_crtc_state *crtc_state,
 				   struct drm_connector_state *conn_state);
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state);
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -436,6 +440,20 @@ static inline int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 	return -EINVAL;
 }
 
+static inline int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
+static inline void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+}
+
+static inline int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c7d9a06cc221..0310af0e986b2 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)

-- 
2.43.0

