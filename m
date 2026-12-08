Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512CB606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzu9T1v0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMlLgFCM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D7AF10F995;
	Tue,  8 Dec 2026 11:08:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF36610F98D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:49 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886uKG2871964
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=; b=Rzu9T1v0KTHzCmhb
 7hiF2dTEAN5tu7CA+SFtGifYmDWDZ+kI75ljt4gY1JVcSvAuFoZwYxo2A7WGvcQ6
 xLFFyoOyfir2xVLMMyWrKywaabCB4kx78FSJ2ZxbuL8oSbaCJebRhVtGydDob3dM
 l7QP5Oz6/Y2t2Y5LJqXxsOiLQjyJoLykYbDb0fe5KXJZS5fcVOActu3L8mI3GnIQ
 xhDHfit1hqVQn5nwO/jh67dpctPmMLOcaeGTyNGjruOHSR0jYzSz1kaPsUSTaltz
 ws0xJf4u6q3Cjl5zmlAPupaG2ysJpBrPo3VRTm/s2MGDX9r0S+az4ZKkiGt/fDVW
 I4T9Dw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8mhu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495c71055bso154388885a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728068; x=1797332868;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
 b=KMlLgFCMgf2mE58eP+Ah4n3j3J2yDW7iWK8DEwG+Jcb0C+emfHVxo+hKWU3Mvtpzca
 687l0kJKEIWaC/t4a/Ywlbcm5HY9LWgOgiNrbH0tbIAIuymjgAjnD5ieflFw8aE1xAU+
 J1AIdbroWT6kN2CZcUkTLpnGsumOvMEBe5fqYOsljTvjWeQFjwjk5O/84MFV0KZ/vDX9
 T7TztYk0NpudJx/pmoUAqj44hyXZoCHAvVBRTcb8Q3nFoxe74JZjBsqf168U/dHCjIx6
 kEhKXa2qVHUS1OQVGiFmn3v3oy01lPR8UZ3CrHugYuUjOH/+FacrFDpEdbI3sjYbJ5n1
 dzHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728068; x=1797332868;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
 b=H7gujaRqBZayXRfubpn0tyFUgyrgYhbDDad060B7tMYZACi7iD/KoloLkcR9Cb6g9o
 Aci2zVKZEVriIIN3K/V+AfZp+1LGaGqtggGpheaxXQFeiVgvaQakJgoMkptMyRWuomUj
 6DfDse82/YBjxcRGsleW6NpwLrMYXppKhTOmcptFRG0UTKifkiH4rOojQUkTk/jWusSB
 I4QKX/OlqULQexMYTNTMA38vI1yARyG0tKrCOZB47s9sBUNpRYLkkHnc3H96chNo43FW
 0Gmr8adARdOHsSht5zn2jVOnEonE3hsjwdx/W744cmHXRXS/vwDOIDvkTaY3MHqdwQQk
 f/4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFoAHAFm1RtnNro4pRRMEoTItX7e+jl6lPdVFjIIRpq2YZxW485YHkSopu4AgcHNoFZC70+zGaZGvE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+H8ohlSPZah4YArkZ2WFJvE/XMnrD5bPiMleZCiRexjUETLHep
 LccQDtwC69Ycih9zVckwHiFdP2qLMec+r0TDK0rz/M5U2wHIXVb1dK1HTQkjqNDnRAwXixrLokK
 M49jHoacGo+aPtdXUhDjC7Reykv78G5bfkj4q3xXcQ7M+XG+OgaIUqJ89DcDnjdzfNxUyi+8=
X-Gm-Gg: AZFdTZcARfOsE8SVZJdZsnZ9j9j6SfLHQeYhT/ETxHCdGBXD9vMazBac6FmdLrOyheg
 PLXIDOYV/b3NdKVVgUJbhPKxNKUH8qX18/XxlvB8XDEiBUO4WFtlCW2m47oCGCIP8iC3oRg1KsT
 hpABYnTa/tcX4tABjI2N/xyfR5AkLblvyaJj7zh80hCN4fWJM82E9o7MMXJwDzZXghUDy92lojA
 sAsV1JbeZSa+tlyzTkNsq0d37yBADT1Y0Ov+l+w5yPUu3cGN07VqfrMN3RvZHBbHnJbA8Nfoqwa
 M7RjkmVEN+uyRcRX7TqIOmWX52JiTLNg78kS1IICiXldfHOmYL+bhR4EOm835z82vhlbxPpWfm4
 0Uo9sKhABySe1BJPYUqNRqxDeSHJJF7stPUPMQWuiKBr8MUWSRrYuVf557GMqxAcJW3F/52qXaW
 IGKHUPxjGoFyQ3hC3UeI+fkxlv78SG4mGmKM/4
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id
 af79cd13be357-94a8269907dmr1964308685a.1.1796728068131; 
 Tue, 08 Dec 2026 03:07:48 -0800 (PST)
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id
 af79cd13be357-94a8269907dmr1964304585a.1.1796728067555; 
 Tue, 08 Dec 2026 03:07:47 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:47 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:48 +0800
Subject: [PATCH v10 24/31] drm/msm/dp: enable MST on capable sinks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-24-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6803;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=YbDxOcHL3XLMXF9fdgcvPIrj3VIkkbzhQ8J1OI5akOg=;
 b=dJs0nOScWPHAaVbv56LHjZdDoe0CYhJdCldUB8yOb2HMltl51hd9L6VwCzps20J8BnQO71Otx
 2qoeZjc0vdXB8pZ2DHlCzNJSkTwhA4dXi4YMDaDjJaaJq31chUKhsaJ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: c5TpnHNuVTahrYT85YTF5NUi0eLuKvM0
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e504 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7j1SYuFnmNb8ZMggdUIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6VGsLmxJR6O0
 ONVzXhdFPAreJqPdJtwN0nyWrkr0WCi5mclc03B0yLLUY1FYqEga1+i2LeBthfz+vY0eSmM1s74
 +XRqqHhXFAm+XbaIJsPgL5jbV8D7EB8=
X-Proofpoint-GUID: c5TpnHNuVTahrYT85YTF5NUi0eLuKvM0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzqqYn4rdW/n4
 0pF+5UGh4Aqs7q4zgaT9ad+2NIoFzCeAcg1GCaVGjJBLMfqhOMhjVwOy+wCpCZyf0G87Ir2FSZV
 6LqRHg1KugzLVfRcDo91951QAiyQThqxQYnIN83naFYX/ZPxTOuz2WKZL4SqpfxJNmSOllX9YMS
 p/D6M1qqLlDDfbKHnfRIHQJWh4y531ofhs/AOEDaJ6Mzn7JWf1wiYOPHT2osZQ0HyhS69zilpQ6
 mX7eh9dhnsFsYH452Pd11+a0M8U+NG8ofLjnH1L3qLUX416CHJIU1o9NO+PYRq0NyptYp+r1fal
 nXIdCy7kX+xcWfQDbSayVIaBneb+lBPJcLmeBw6W9+BqrCUBaxx2LcR1mRWmZN7ckawkEe/rCCx
 /2DwORoXUnDnfiyISNANJNyt8JXuWmLZiXF+GYJmDIulb1ufrmj9Tn/niOkJD4wmcSuXkZY45J5
 MkBrTdpxN1xqXMIJY3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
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

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

MST topology discovery requires the sink to operate in MST mode.
Enable MST on sinks that advertise MST capability and are connected
to a DP controller for which the MST manager was registered with more
than one stream.

Once MST is enabled, downstream sink discovery and EDID retrieval are
handled through the MST topology rather than the primary DP connector.
Activate the MST topology manager on connect and disable it on
disconnect to track the sink topology lifecycle.

While MST is active the branch device can still send sideband messages,
such as CONNECTION_STATUS_NOTIFY, after the last stream is disabled.
Reading them needs AUX, so re-initialise the PHY instead of shutting it
down when the link is torn down, as is already done when the sink
count drops to zero.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 59 +++++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 15 ++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  1 +
 3 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7357f20ada69..e99d18ceff44 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -14,6 +14,7 @@
 #include <linux/string_choices.h>
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
+#include <drm/display/drm_dp_mst_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_panel.h>
 
@@ -270,10 +271,37 @@ static int msm_dp_display_lttpr_init(struct msm_dp_display_private *dp, u8 *dpcd
 	return lttpr_count;
 }
 
+static void msm_dp_display_mst_enable(struct msm_dp_display_private *dp)
+{
+	struct msm_dp *msm_dp = &dp->msm_dp_display;
+	int ret;
+
+	/* Clear any pre-existing MST state before enabling MST. */
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL, 0);
+	if (ret < 0) {
+		DRM_ERROR("failed to clear DP_MSTM_CTRL, ret=%d\n", ret);
+		return;
+	}
+
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL,
+				     DP_MST_EN | DP_UP_REQ_EN | DP_UPSTREAM_IS_SRC);
+	if (ret < 0) {
+		DRM_ERROR("sink MST enablement failed\n");
+		return;
+	}
+
+	msm_dp->mst_active = true;
+
+	ret = msm_dp_mst_display_set_mgr_state(msm_dp, true);
+	if (ret < 0)
+		msm_dp->mst_active = false;
+}
+
 static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 {
 	struct drm_connector *connector = dp->msm_dp_display.connector;
 	const struct drm_display_info *info = &connector->display_info;
+	enum drm_dp_mst_mode mst_mode = DRM_DP_SST;
 	int rc = 0;
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	const struct drm_edid *drm_edid = NULL;
@@ -288,14 +316,19 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
+	if (msm_dp_mst_get_max_streams(&dp->msm_dp_display) > 1)
+		mst_mode = drm_dp_read_mst_cap(dp->aux, dp->panel->dpcd);
+
+	if (mst_mode != DRM_DP_MST) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
 
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -317,6 +350,9 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	 */
 	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
 
+	if (mst_mode == DRM_DP_MST)
+		msm_dp_display_mst_enable(dp);
+
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
 end:
@@ -489,7 +525,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
 	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
 
 	/*
@@ -502,6 +538,11 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
@@ -1689,7 +1730,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || msm_dp_display->mst_active)
 		/* re-init the PHY so that we can listen to Dongle disconnect */
 		msm_dp_ctrl_reinit_phy(dp->ctrl);
 	else
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index d0cb9f943408..0347a9456d62 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -383,6 +383,21 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	int rc;
+
+	rc = drm_dp_mst_topology_mgr_set_mst(&mst->mst_mgr, state);
+	if (rc < 0) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to set topology mgr state to %d rc:%d\n", state, rc);
+	}
+
+	drm_dbg_kms(dp_display->drm_dev, "[MST] set_mgr_state state:%d\n", state);
+	return rc;
+}
+
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display)
 {
 	int rc;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 7de3544ea89a..4f2848c34fde 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -12,6 +12,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state);
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 

-- 
2.43.0

