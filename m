Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4868606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn0crdA3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XGelbhS6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAC3A10F97A;
	Tue,  8 Dec 2026 11:06:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8FD510E66E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:47 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8AwHOE1775912
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8CsGhq24lJtnbmpHHodYw2/ZFDNJxqNSDF2hqnYdTvo=; b=Dn0crdA33DV3xsMQ
 yOSrBMzLwkyo7tC1Ltou2NgWlkl3zRWxAZXaa0R0OVP61819bEBvCJl0jnB3Q3zi
 ieIeVYgWpwcf24rCzt0ayUe6zZke+45+bCN1qtU1b9yY2/LyMse6j02MKHA7VJm3
 PHCGBZdhwtxkd9NiGUbphOJxs9qmp+du2c+wq71avyBvxzLxpgBqrME7RGUxckna
 jJomfxBB2rasRBPjhGytM4U9O5Xb65DrLeq2pCoCFbRX3Oc91bN+8tUXfpYjYEgv
 mu9Tpty4h2RHTz6LIhCa77UTjArZJNbRfmUx6+Y2KrLrWxtu1Ki0opz8BtDP19dc
 qaVydw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmasw8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-948d83322f6so688266685a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728006; x=1797332806;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8CsGhq24lJtnbmpHHodYw2/ZFDNJxqNSDF2hqnYdTvo=;
 b=XGelbhS6cLojb9+03IXnbwUW0RVB8mMKc/ovGWdmK/qqzurg3K4c9rmtATR1vJOPm/
 7RWiu2lqJBbQqRw/tu+BtcwXMUsSIFAsqFa7vaXBJkbEf8XwgUz/0RVRNprF2RQovig4
 FmGo2E5eHUbXg9GdqZxM3jNGjcXBlU+5QnDps+v9n2KRinLjTNHe/z+Pfy4ydS7gxLTn
 bVipFgppZWwcj6LAuh3toA5HtFy+UJbGPYWx7ZB80r6PSjMAiKE0DhtfL7cxCTVGwb7H
 qin6tBQtyCu+foVKGQiDKVS40608U/IBGkm3iFmr4noQfbWsN7+t9eeZ1M1iWEJrWJU3
 +Wng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728006; x=1797332806;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8CsGhq24lJtnbmpHHodYw2/ZFDNJxqNSDF2hqnYdTvo=;
 b=paJ2qqblLk2uMA8vv6ITYJ6/OZFUEQBsEYfrEjF9hPGnUjRrWS77rdBq7Q/Qr2LWNF
 7z+A4PSzI9vzrD+OP4/khkfmFPGKPmjJ4wBwdgdEtQez5GXFSt6moNRjCBJN/K2j3HL2
 QamJBAbQwaCRMwOuLLbwBX+6FthMctee2GTtArfdXUV3V4mgdg1izvyOXwmIb49n+0UL
 poDXnxGWTvEcTKHDYsXYlRAPJSadIeC3okfRZFacWLte1qYBAkj5sJydAtOWznh79g59
 zlrELmEyXaAwoy1snVDfyoWUSFHebpQN/NLd/XtJ9otlbj1IWWFd6gw0bNCOoYnDngSM
 BW2w==
X-Forwarded-Encrypted: i=1;
 AL+hErFL2NbQ6V27CGS9lUcrZAqoS6N3OffbNiK7uHJmo6Xctp6ZD4ZPCu0OqUWGO7EYYtQ7NrnV0yeTEqg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/u993lXbW3dcEUaNgURktukHtzKEV8MmF4rXIcR/Qm8j1ScFwB
 Bts8+QDmv+VyOluv9SQUkNfvGUh7sLJuLwPufvl8MRAFsHg6A0Pwyk5L7tZS1oeXHbn/S1iQhcW
 9MF+S7MAIbDMpqvSg+VJJKKN9AZxvhz37Zqi0iyG0R3p6k0xvkgwsykG3DP3j8DqyltWE6m4=
X-Gm-Gg: AZFdTZeDzfjwGX4uYfK54qWGT2gWqFNqbzddzkNxsB+aaxPJ1hZQsjUmr6I6eCvjUyx
 mFFqzvPr/iDjbJFaoWlOJbVhOpSrwDZPhbwGqM2/r/WmMnXT4cq4WFg8TFB3SvxL0IjhQXW1kQi
 TLtHVF3hm9lnuE/4mOXRD4SInGLl1c/ppNfehJYTbXteiirokeYONC+UX7dmJVvWVUsigrOfw4M
 dcc7fvd2a5B6/dP3brGyDwoHwEmGTGDuJ/23IV3KVVIDrYLjjlg99Wu7iS6FkXslKh5unBrRQgW
 YJfO9+mzynPNvM1a+LoJs8KFqJQloveu2FWUNNtxlekF0LB8nlpkdiD66C5dMFHbC+LDh+1VaFW
 b+fXF/zR4/rz61DFHbCPoaintJ3KrWtnaTtgwC7r4bfC871IaVeAW6HNFUVzDssAxyb8xkpopoP
 7xJWjHKVqEFYsgmPAM/EDsWL8gYBm+Iv92P0ES
X-Received: by 2002:a05:620a:2a0a:b0:93f:1ed3:a9cc with SMTP id
 af79cd13be357-94a827eef96mr2143339685a.17.1796728006021; 
 Tue, 08 Dec 2026 03:06:46 -0800 (PST)
X-Received: by 2002:a05:620a:2a0a:b0:93f:1ed3:a9cc with SMTP id
 af79cd13be357-94a827eef96mr2143335385a.17.1796728005447; 
 Tue, 08 Dec 2026 03:06:45 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:45 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:36 +0800
Subject: [PATCH v10 12/31] drm/msm/dp: introduce dp_mst_drm module
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-12-22c4606f51ac@oss.qualcomm.com>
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
 Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=10546;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=JAlpMluwfa+6n80SBJGYJDbdwnMFZI9U1lhs67dckUI=;
 b=fTddY4SKWMoTFCGbjIvIOOkI3FWUpNZqj6NNGg4PxNY+43eutSUWM7vCCfwalJpg9Oiafmdx6
 WxojUWew/GGC03ypQ1mlOhl8kdFWU4+opM6rXXiJoyU4bjvzXStoQsA
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e4c7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=3P1sIPYFwr-c-XGmuxMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXx2lKa0sPE+Kk
 XoltQ5UYRukMYjXR7LqJblCR7Tkqab57K+Lh7S7GCHcrNsMkkMJFh+QIOF+PVjLViSHwapnPNoh
 FkHXun29dFIsc+QxXU1AIo1Ty/jS4xg=
X-Proofpoint-GUID: iXQojqu3-VuHSta6ScLMcxi_xIZn18WW
X-Proofpoint-ORIG-GUID: iXQojqu3-VuHSta6ScLMcxi_xIZn18WW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXx5krMlWi1Afy
 aWkb6/H9D0M1y4vfudGlMo9RW/yJ8msBOWgDwPF8wXsJpyHSWXibxj+ZrAoUUDkh+1tZxgDoRpj
 13SBjC1GiPHrXAulpdS2sR0SPCL8qqOXXMNg/VgAuAJ5sCR6AiCWSjeyq3a4tmwFr9wX8WKyXsH
 BLNmMYVWACBy0+MjlmIThrGPrdVDRV7zsJObXliwRxewhdR99LxsUNhBO2zt1U9klqwOXt0YEVG
 ySzQKj0KLzOwmUyND43zAN26MO18qfdnDgS0dd0GUpRAVr5mxSYaFVd1Lk1KgNZt329b7LOFbzO
 L55dhELyy2MClL7E7MRBczrnEBf/n1YXE+fF54paBIS50zrJZR1N0TNp7CxlUOxtTx5g0GOGSnt
 xsydRViCgb5nE1wClptzi/VlaiwSJevP9fbuboUDzQj+7ok4ApwkBErIIWIiXmqYEWZKXcdd/CR
 e5wqlWa6ofhBX6zCdSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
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

Add the dp_mst_drm module and the core MST manager data structures.

Introduce the MST manager object, per-stream encoder state and the
initialization path for creating a DRM MST topology manager associated
with a DP controller.

Also add the registration hooks used to initialize the MST manager
during DP device setup.

The number of streams given to the MST manager is decided by the DPU:
it is the smaller of the number of streams the DP controller supports
and the number of DP INTFs the DPU catalog provides for that
controller. The DP block may describe more streams than the DPU can
drive, e.g. on SC8180X the INTF of the second stream is shared by DP0
and DP1 and is not modelled in the catalog. If at most one stream is
left, the MST manager is not registered and the controller stays SST
only.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile            |  3 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 41 +++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_display.c     | 27 ++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h     |  5 +++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c     | 74 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h     | 14 +++++++
 drivers/gpu/drm/msm/msm_drv.h           | 18 ++++++++
 7 files changed, 180 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 042fd8fd3f57..b394a7ccebd4 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -149,7 +149,8 @@ msm-display-$(CONFIG_DRM_MSM_DP)+= dp/dp_aux.o \
 	dp/dp_link.o \
 	dp/dp_panel.o \
 	dp/dp_audio.o \
-	dp/dp_utils.o
+	dp/dp_utils.o \
+	dp/dp_mst_drm.o
 
 msm-display-$(CONFIG_DRM_MSM_HDMI_HDCP) += hdmi/hdmi_hdcp.o
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 20bff9f61f4b..554c61597a50 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -647,6 +647,19 @@ static int _dpu_kms_initialize_dsi(struct drm_device *dev,
 	return rc;
 }
 
+/* An MST stream needs its own INTF; count what the catalog gives this DP controller. */
+static int dpu_kms_catalog_dp_intf_cnt(const struct dpu_mdss_cfg *catalog, u32 controller_id)
+{
+	int i, cnt = 0;
+
+	for (i = 0; i < catalog->intf_count; i++)
+		if (catalog->intf[i].type == INTF_DP &&
+		    catalog->intf[i].controller_id == controller_id)
+			cnt++;
+
+	return cnt;
+}
+
 static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 					    struct msm_drm_private *priv,
 					    struct dpu_kms *dpu_kms)
@@ -655,7 +668,7 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 	struct msm_display_info info;
 	bool yuv_supported;
 	int rc;
-	int i;
+	int i, stream_cnt;
 
 	for (i = 0; i < ARRAY_SIZE(priv->kms->dp); i++) {
 		if (!priv->kms->dp[i])
@@ -678,6 +691,22 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 			DPU_ERROR("modeset_init failed for DP, rc = %d\n", rc);
 			return rc;
 		}
+
+		/*
+		 * The DP block may describe more streams than the DPU can drive
+		 * (e.g. SC8180X, whose 2nd-stream INTF is shared by DP0/DP1 and
+		 * not modelled in the catalog). Only enable what both sides have.
+		 */
+		stream_cnt = min_t(int, msm_dp_get_dt_stream_cnt(priv->kms->dp[i]),
+				   dpu_kms_catalog_dp_intf_cnt(dpu_kms->catalog, i));
+
+		if (stream_cnt > 1) {
+			rc = msm_dp_mst_register(priv->kms->dp[i], stream_cnt);
+			if (rc) {
+				DPU_ERROR("dp_mst_init failed for DP, rc = %d\n", rc);
+				return rc;
+			}
+		}
 	}
 
 	return 0;
@@ -905,6 +934,8 @@ static void _dpu_kms_hw_destroy(struct dpu_kms *dpu_kms)
 static void dpu_kms_destroy(struct msm_kms *kms)
 {
 	struct dpu_kms *dpu_kms;
+	struct msm_drm_private *priv;
+	int i;
 
 	if (!kms) {
 		DPU_ERROR("invalid kms\n");
@@ -913,6 +944,14 @@ static void dpu_kms_destroy(struct msm_kms *kms)
 
 	dpu_kms = to_dpu_kms(kms);
 
+	if (dpu_kms->dev) {
+		priv = dpu_kms->dev->dev_private;
+
+		for (i = 0; i < ARRAY_SIZE(priv->kms->dp); i++)
+			if (priv->kms->dp[i])
+				msm_dp_mst_unregister(priv->kms->dp[i]);
+	}
+
 	_dpu_kms_hw_destroy(dpu_kms);
 
 	msm_kms_destroy(&dpu_kms->base);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7d035240b6c3..62f4e6f22923 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -28,6 +28,7 @@
 #include "dp_drm.h"
 #include "dp_audio.h"
 #include "dp_debug.h"
+#include "dp_mst_drm.h"
 
 static bool psr_enabled = false;
 module_param(psr_enabled, bool, 0);
@@ -1287,6 +1288,32 @@ static int msm_dp_display_get_io(struct msm_dp_display_private *display)
 	return 0;
 }
 
+int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display)
+{
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	return msm_dp_ctrl_get_stream_cnt(dp->ctrl);
+}
+
+int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams)
+{
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	return msm_dp_mst_mgr_init(msm_dp_display, max_streams, dp->aux);
+}
+
+void msm_dp_mst_unregister(struct msm_dp *msm_dp_display)
+{
+	if (!msm_dp_display->msm_dp_mst)
+		return;
+
+	msm_dp_mst_mgr_destroy(msm_dp_display);
+}
+
 static int msm_dp_display_probe(struct platform_device *pdev)
 {
 	int rc = 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 96be45c3dc92..4aa7e71d109c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -24,6 +24,8 @@ struct msm_dp {
 	unsigned int connector_type;
 	bool is_edp;
 
+	void *msm_dp_mst;
+
 	struct msm_dp_audio *msm_dp_audio;
 	bool psr_supported;
 };
@@ -59,6 +61,9 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
 
+int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display);
+int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams);
+void msm_dp_mst_unregister(struct msm_dp *msm_dp_display);
 struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
 					      enum msm_dp_stream_id stream_id);
 #endif /* _DP_DISPLAY_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
new file mode 100644
index 000000000000..1d9d216a2934
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -0,0 +1,74 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include <drm/drm_edid.h>
+#include <drm/drm_fixed.h>
+#include <drm/drm_atomic_helper.h>
+#include <drm/display/drm_dp_mst_helper.h>
+
+#include "dp_mst_drm.h"
+#include "dp_panel.h"
+
+struct msm_dp_mst_encoder {
+	struct drm_encoder *enc;
+	int stream_id;
+	struct msm_dp_panel *dp_panel;
+};
+
+struct msm_dp_mst {
+	struct drm_dp_mst_topology_mgr mst_mgr;
+	struct msm_dp_mst_encoder mst_encoders[DP_STREAM_MAX];
+	struct msm_dp *msm_dp;
+	struct drm_dp_aux *dp_aux;
+	u32 max_streams;
+};
+
+int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux)
+{
+	struct drm_device *dev = dp_display->drm_dev;
+	struct msm_dp_mst *mst;
+	int ret;
+
+	mst = kzalloc_obj(*mst);
+	if (!mst)
+		return -ENOMEM;
+
+	mst->msm_dp = dp_display;
+	mst->max_streams = max_streams;
+	mst->dp_aux = drm_aux;
+
+	ret = drm_dp_mst_topology_mgr_init(&mst->mst_mgr, dev,
+					   drm_aux,
+					   16,
+					   max_streams,
+					   dp_display->connector->base.id);
+	if (ret) {
+		drm_err(dev, "[MST] topology manager init failed\n");
+		kfree(mst);
+		return ret;
+	}
+
+	dp_display->msm_dp_mst = mst;
+	return 0;
+}
+
+void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	if (!mst)
+		return;
+
+	drm_dp_mst_topology_mgr_destroy(&mst->mst_mgr);
+	dp_display->msm_dp_mst = NULL;
+	kfree(mst);
+}
+
+unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	return mst ? mst->max_streams : 1;
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
new file mode 100644
index 000000000000..d8fc04855f9d
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ * Copyright (c) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef _DP_MST_DRM_H_
+#define _DP_MST_DRM_H_
+
+#include "dp_display.h"
+
+int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux);
+void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
+unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
+
+#endif /* _DP_MST_DRM_H_ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..5a82664d6a90 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -357,6 +357,9 @@ void msm_dp_snapshot(struct msm_disp_state *disp_state, struct msm_dp *dp_displa
 bool msm_dp_needs_periph_flush(const struct msm_dp *dp_display,
 			       const struct drm_display_mode *mode);
 bool msm_dp_wide_bus_available(const struct msm_dp *dp_display);
+int msm_dp_get_dt_stream_cnt(struct msm_dp *dp_display);
+int msm_dp_mst_register(struct msm_dp *dp_display, unsigned int max_streams);
+void msm_dp_mst_unregister(struct msm_dp *dp_display);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -389,6 +392,21 @@ static inline bool msm_dp_wide_bus_available(const struct msm_dp *dp_display)
 	return false;
 }
 
+static inline int msm_dp_get_dt_stream_cnt(struct msm_dp *dp_display)
+{
+	return -EINVAL;
+}
+
+static inline int msm_dp_mst_register(struct msm_dp *dp_display,
+				      unsigned int max_streams)
+{
+	return -EINVAL;
+}
+
+static inline void msm_dp_mst_unregister(struct msm_dp *dp_display)
+{
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4

-- 
2.43.0

