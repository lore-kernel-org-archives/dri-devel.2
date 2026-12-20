Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52534606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1ePIsS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xo2jc5Qd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF48410E859;
	Sun, 20 Dec 2026 13:38:47 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7288C10E2CA
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:31 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BKCta22329693
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=; b=H1ePIsS6CX/GaLKx
 qi8aDDb0zsh9jbglQQeryLDTmmOvhJNK75G3WSEnQP5AcG0NfPnOJHV6qYsDf1op
 YXiep5+DVxBcFj5s4gdJt8yIsLs1S6DbOKuhviwMi+BXTtSOKL9ID8WLBvcBFrqG
 J4D2UTiCWSqJmYvqKYYW7JkX16/u7Idn7aerOIiqiKLM2otI77PyHf2iTzWaCCyK
 +KXaRfmAKlvamk5f8ohMHQKdEifNI8T0AOssaWYYilJ7C5BX/2BzH6JeULhya7N5
 f6YgtilPwJpAGiyfMVwQdfHUldXm93P8rMbXUndV3Cd+vDAJg1/xJWnUr8pyZU16
 uvWifQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeuj8c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9511fb4efso4417122a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773910; x=1798378710;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=;
 b=Xo2jc5Qd2ho5x3igoYY+4Iow8aOQp5tdVdO72h3mSayDEhNLriW2b25mFLC1EPbY5a
 Dh7yBdGjK0DpGQjHbG2wSnN4jI3gVe0bLBCcyxEOELQuwyZFVKnYuf1sey5E3Uh9mEij
 l5qICO3RLqEdb99xyl2F2EjYvINFGIfUhkpm37iUO9AKrQJxebO7U6dM+Q2aqIznENLU
 8mKt0coIr6rvxrC7LXr4wLn+fGBeJ0j11WC57KIBZ02tglNvm117M4WDfAbEFn0fi8hH
 aa7VpQFh+M9NV1FTvpv4Z8OkQNH23ouVR2JHNyIWakDzGAItSNaCB9+n7ojsVIfl6K/t
 eoGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773910; x=1798378710;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=;
 b=jIthIszA2n6VQ8uy3l6i9ocelLuiAODxYz5MllbMYTDYi0ehOgw2+jpLkwzWUXL+2K
 9knKyaWSR3/MB0Fmc3yGDp2yn1+GzdK78I4io3eSJwPsrcch8B440uvR67FJftbBfACc
 9uMIx8CUyelK9bWzMx0qEx/TNhn0ZenhbpUGUarPKvpuGA1Q7Pk+Lxf8DMIYAKP4spfT
 GtCVMfjWZox0GnGxSXY/awdGdPy+Rbp2YEkcxlbu0kNOBTBet5tJwmewW5IkmC8yuD0w
 Kwg71TqQxQe/MQvI5MlsofK5UhoR+PzGz6e6osCSbFOj1+Jq7g9LH2UtwHDbNtg5EhJK
 DX9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGlU9AJeQ/TJRKlh7YkFEmQZL0xupvCW2WRFbYqOS58lLcacj/yBOLU3d1Y2CJ0GopG7uQQn7m+7fc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzhpNG0tFIqQj280h/Qqkplbt+vM7o6pQjAfSUMjo+r+x7FFey
 jshFIWZnXi/5C6qxAW7L3m5NWhMpxDoyb5o0vWGK9upeVTIC6iu9zNa3w+eYEpleBoI9vloYOrq
 ZpQSHefXcFh442FEgLmwcOt4C1edLWvusJTMKhsyriyzhD5eq0f+tfEUv9Z5CNDDdDPKv3v/WVF
 TtZyM=
X-Gm-Gg: AZFdTZf2E0gSjXnV1KwigrdMA9ubvqTF9+Dch0QlnsVrQ1SBgu5ZiHHRRik8mEFf7JO
 enjt1r7pYjMRQWFsfXFXZmVyPa2eO/mDTnLrwnjT6qdK0hv7XJjXqBi4XJtFb1K49Yy5Kc98W77
 Jx8Y5L5tzf+RQbw/oRpbFKZEzALmdG4D+KYhCi5GRP1X/C6r5Ef4IeSVDvMglsUDDmYC4meMq9o
 ekk6ZG3uYGYvDr/ctosToyeAQZAiPhgdSkAAeiJcvGa1TI9HX8hK9SajCvXyCvO56ItboE6CfMD
 4r709T+y0rw3WQ0GuNT4wykxhAgKdAcdICWRDAitQqigLBeSVP68ehaAInw7t0jLNROtogkkM+c
 6Jgmxba7ZQG4uNjgUNQigxK7DjL3Qwa2SZSEq0qgz1FHCzZVCMQid7edZn8Sy84OPhrU7WhYEjq
 fQD74JQGkGJkL4myS0HDd+
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id
 98e67ed59e1d1-3b9b69225e1mr3350272a91.46.1797773909936; 
 Sun, 20 Dec 2026 05:38:29 -0800 (PST)
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id
 98e67ed59e1d1-3b9b69225e1mr3350249a91.46.1797773909438; 
 Sun, 20 Dec 2026 05:38:29 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:29 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:12 +0530
Subject: [PATCH v2 01/15] drm/msm/dp: add configure mainlink_levels base on
 lane number
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-1-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2593;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=P5B/7x2gCp1Mj1p+mJOpvVdXkVkseKH0xj0uZC3WfRE=;
 b=/CptKRUBiFsWRN9grM0IdYfjNb3jllhSHdDwt49OfppadNUXnmJbMqgjYB76gFCWmat3XgJep
 hfXPwQ/WIt0CEqrKMwUMwRiIYHBIZ1+jEp2JHbswfSbJulqtFZtv1vZ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 1fAHIFkjdgi20mz19F2JS5u5fBinwyGN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX5cdmc1b5o17t
 gRFSPcHbp35lRyd3/sNwaAGoxoWGS5+Z7y3S045bqgcI64968WjKLMNf2Yt+//Gk2FmRxxGOk0b
 juCnwR21S9Frx/3IsSS2ADarJQlWyhhhCKNnBKKNQLVDiWA8dY0YeMRZRJexwBLnLEMSKm/u5Ay
 uKl6GaBHfftwJCqykW9SSpRmJKUMM+G5ph9xVGXooJZYAZs2YkWpo/KRRmBci/ovi4D4A+7g9rO
 AqMa6rtAYMiojwYqxbLCEgVRKPYK8lT1B40iyUgHmJ1zETk/xd/aFHLCFZ3HU/Ge/9MumExVKG5
 JwXugZuLZtNnAGDaQz+BpSIKhKFPFWx1rt2rxaxHTx9Pa6p10ASzf0lTX9fvLpcqgvg2TV3mjIr
 dwpdmZUhDB9hZ7S2L4Kj8XIKD7q0hfk3AjDYVknSNbyqRM4B9K05OTNEfRHjaYaJlRlvmWZJZNr
 w7HAh2p6Q7q0O8pYn7w==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da56 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=QcUkzNckRiHx3UJQ_0oA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 1fAHIFkjdgi20mz19F2JS5u5fBinwyGN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1hvApGA9yS0D
 N9RL1StzEqzJBw89UbWBQWChtsnT0ovD3dngiuz0gfEDSQnANbNLuBXfJvHAg+xsfKKSNwG4FrB
 C1jKR/htzNUN/g2mu7EjYdMQcT+qCsk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

Mainlink_levels determined when two actions to take place by hardware,
a new BS sequence due to start of video and a static HW MVID is sent
to panel. This patch add function to configure mainlink level properly
base on lane number.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 30d3ed89fa0b..8a6c600b1242 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -498,6 +498,30 @@ static void msm_dp_ctrl_mainlink_enable(struct msm_dp_ctrl_private *ctrl)
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
+static void msm_dp_ctrl_configure_mainlink_levels(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value, safe_to_exit_level;
+
+	switch (ctrl->link->link_params.num_lanes) {
+	case 4:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES;
+		break;
+	case 2:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES;
+		break;
+	case 1:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE;
+		break;
+	default:
+		return;
+	}
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_LEVELS);
+	value &= ~DP_MAINLINK_SAFE_TO_EXIT_LEVEL;
+	value |= FIELD_PREP(DP_MAINLINK_SAFE_TO_EXIT_LEVEL, safe_to_exit_level);
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_LEVELS, value);
+}
+
 static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
@@ -1915,6 +1939,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 {
 	int ret = 0;
 
+	msm_dp_ctrl_configure_mainlink_levels(ctrl);
 	msm_dp_ctrl_mainlink_enable(ctrl);
 
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 36cfd94ac162..a82261c7a19b 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -203,6 +203,10 @@
 #define DP_MAINLINK_READY_LINK_TRAINING_SHIFT	(0x00000003)
 
 #define REG_DP_MAINLINK_LEVELS			(0x00000044)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL		GENMASK(4, 0)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE	14
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES	8
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES	5
 #define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2	(0x00000002)
 
 

-- 
2.34.1

