Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6838C606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlKbniKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoOQUKL2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABB3A10F973;
	Tue,  8 Dec 2026 11:06:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D5A810F96A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:27 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G9WZ226286
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=; b=nlKbniKiwbhyuEIg
 IQZmopZDH+tJRBM6HbqqYrwfV1IOWJpipRd+kbgZNksWA1jZr5kECGyzdmJq6XvX
 LD4sp5fhpavqan0cGoIqnNoPpfpcDIAq7SBYLR7FjQ2kb3tkaTkty0ub1YUXULh0
 BD917oYkXT75A9/c6x4b5WjyIGwr52lKGh52dxd8wqDeL9XKIIjOovhalymDB3Sw
 mD9pigpm8pBSAwFpWD1pNd9pWordhasVNtVKm3pQChHGVvmuiDPHvFxH6CJTd62+
 T1SA+gE2Dvgd+uUVFjYVBN2Uh8iIuwJGtNvOJNqfBrV4owQUAZv/l5majShv0kIF
 zRB+sA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjsp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a92c98adcso170374385a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727986; x=1797332786;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
 b=ZoOQUKL2ZmXdMuaLbTwhZPqtCy2x3V4Xyp1oCouLN0kkcTxVCEn6S/+AfcA/oJAICP
 FEWjD+JU5yD3sfkJKBbMKeRAf6Il1g0Z68W45vZMpXAuUC2jvXtLLkmeEEmaXFuROrXo
 9fl2GtUAXHCZA6W9uTP0PHObGnCtz23rGV6tVc6xN7E8vw5R8reeDF2WfPl037e7Fnmt
 K7d6wMdP5YR5xH7t6azwXLdY81cyu1nsSo9WqNug7afDC0ewEKDG5EC605T2SKNXqCi4
 9y1R/6pf/iVmVDWV77CIyISqgdXjss2w3z8FNba3VYpRfxVLdBoYig+bSJRDObgKI6Eu
 iZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727986; x=1797332786;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
 b=w+flnC3cu18jVK9nNn/QsNCik5ERCKwFmJ5p0aX/opHx1emqPLdtkb/hr1uqaZzWzE
 jvHo1sBUfFygeX8/YelQPudDqpvlV9Zidfd6984J0wRFBbtvgXwQhCL5kJQXBVAn6qW2
 BCWm4g9SZ2ZWL6j3eStMNjCWMTgmk33weZS2RNEQOs1Zyfu+1t/SBVxjkXBalo2wl+MJ
 9RugPT+vTCZSYM4uq9oagEf/xPlXkvTtbS0q2huh87/hWgCFhqZjpmazKLEmNJDyIUz/
 bMjsw7vyQ0QLZ75QXa9KMaWk7WnqeAg31Ne6WMzvIt0IR53DKuCjKb9bZ7Q2KppMHsVv
 IL/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEZkWw1GmfXrZklnqQwAcA+y6mF2UMLu1hQ/oH8iHiUvnBql6SX7/Xff++Fs6JkB82zBRvETo+sH0Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Eg51HV1kJGGMn7RNdJSvJRIqjt/+y0mnctZpnIokJ9vJgENGP
 ysfsHfLHhNSKQJ1NWbMg3NCO7ASCAIXuU3FvewH1CKeRJ3LjNmov3usd5GM2SRo4Hbfky083xGk
 cYo9JBcTNAsGUv5jIvG2UgP/PIntqyLRXE+vOWpirpfnkP6hyYZUcHkp+O98Z7m2wZEewioE=
X-Gm-Gg: AZFdTZc4LqC/W5bi/3mH95B1fIe9NDb47igYMlu46hNc+UjepTwzeGcBzHaScSv5rQ6
 FOe8n43VCaqtn8k6PyvQFGatWcoQ9a90bPB/cOgIMu0DQOHqHITgbztPUMvQNsNkdOpaoc94IW8
 TbVCcAzVKQ+jklABYkyDkLFWx+QGmH5xQNs8YnPDovOiCdzioeRbtcGGDndGcY8VjfIrdlQ3Spl
 h0VUZzutWVX6ooKp/Qrcoau3h/yOAb8YVmfDFD8yG/aIkHGFHmiGrxjhuh2xXDIRJbRan9Zs88p
 D0LsL4tnnbUxovOhWW4F/9uLTDY5AWnyj+PThpE9sGTt9akLI8XWGND5aUi47g9kXgYEU12zN1L
 NLF59aHXtemjHZwf2Nc5U6dv7g14dtFsvD3BVpMi3D+IiCOd3dW9xqGCVyHaqpie6YbqluSaeSK
 p8lZtNYlamMaQS5TWFOKlIeUHn0w2fZrfgAwlD
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id
 af79cd13be357-94ab45f19a8mr373515385a.29.1796727985542; 
 Tue, 08 Dec 2026 03:06:25 -0800 (PST)
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id
 af79cd13be357-94ab45f19a8mr373510785a.29.1796727984984; 
 Tue, 08 Dec 2026 03:06:24 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:24 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:32 +0800
Subject: [PATCH v10 08/31] drm/msm/dp: replace power_on with active_stream_mask
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-8-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7044;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=RfULEZdEjCmlg9MBlNasIllHAjG40WjpFA9NMzB6OFQ=;
 b=ShKt+86+RigFb7tP/dp1B3l09Hlwe7uNq3ZwPRVaAEV1MCaZs2vKgGjtObVAxbgO7YwGyMsU3
 K6AZl/QHYcFBTZoQB546iKIiY5/JfU2tD9KOeZfOAh/ezjNoLKDcyDn
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzb5CNn7TRivm
 KSBWK0Uv/DaQioTiEDogFJ/pTQFCNEyVQqWl33r06W/L7SK9isyVQHKeX6d8mVQh76S+wyeeGwH
 HXGOqrTZX8qK1M3lfmulvWjzv4j2mSpDXaQ4hZ9MKGbA+uznuojy2C8vZa3devTM4G2qfeFbq72
 URkTRiziOYqWUru6G0t3CBq4BeaFabQizjG66pR+E0viGNEraxlQbx9ILdu4uk9sMpGIBqrDIJx
 wOzBvxdkAaZG0gGOeiEau9KDr2mtwlqdn7SHITFcaTOmi45RlFzG+XcVfru3TaZna9CE9z5/cuD
 QVtaXm6j5TepoBWPSZLZPFkCQCbVg1hRpqHNIc/dD8GR35fgcZILmrHh9mnxppA0wYh51I/Dr8m
 2uIRxMNtQDCQ/OuAo1r5xw5dGt2DknWyOE1ubdUYVVbU2yjyIBsR0kGM8Ob1aWAuG+V2TLXk5HO
 UhhJSdU1I0uTk0Qt7EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzGyx6FeHjGRS
 BTyTlIkuCHuvciuFrRn3OjxDCXc+GqZumLNVKNTuZWWcP8q8VmmrBJnx6WKar+ERlZsrU7SQw10
 aMErn3ECcrVErHJL+ztYn87sTPuTkN0=
X-Proofpoint-GUID: 4Mhyqt7sUWRg2GJlZD93J9EBZh63sS7u
X-Proofpoint-ORIG-GUID: 4Mhyqt7sUWRg2GJlZD93J9EBZh63sS7u
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4b2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=OPa7gS6xof81t_cfdRgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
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

The power_on boolean cannot represent DP MST, where multiple streams
share a single link and its associated resources.

Replace power_on with active_stream_mask, a bitmask of the streams that
have been successfully enabled, and use it to track the lifetime of the
shared link. Link initialization is performed when enabling the first
stream, while link teardown is deferred until the last stream is
disabled.

A per-stream bit rather than a count is needed because two callers ask
whether one specific stream is up: msm_dp_display_disable() uses it to
stay idempotent, and msm_dp_display_disable_helper() uses it to tell
whether that stream ever made it through .atomic_enable().

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   |  2 +-
 drivers/gpu/drm/msm/dp/dp_display.c | 56 ++++++++++++++++++++-----------------
 drivers/gpu/drm/msm/dp/dp_display.h |  2 +-
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 8960f015612d..4828b4399aaa 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -284,7 +284,7 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 	 * such cases check for connection status and bail out if not
 	 * connected.
 	 */
-	if (!msm_dp_display->power_on)
+	if (!msm_dp_display->active_stream_mask)
 		goto end;
 
 	audio = msm_dp_audio_get_data(msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0c02c2f81276..0a88df2bc184 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -652,16 +652,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		return -ENOTCONN;
 
-	if (!msm_dp_display->power_on) {
+	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			// TODO: schedule drm_connector_set_link_status_property()
+			return rc;
+		}
 	}
 
 	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
@@ -671,21 +671,19 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots)
 {
-	int rc = 0;
+	int rc;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
-	if (msm_dp_display->power_on) {
-		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
-		return 0;
-	}
 
 	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active,
 				   slots);
-	if (!rc)
-		msm_dp_display->power_on = true;
+	if (rc)
+		return rc;
 
-	return rc;
+	msm_dp_display->active_stream_mask |= BIT(msm_dp_panel->stream_id);
+
+	return 0;
 }
 
 static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
@@ -732,9 +730,11 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	if (!msm_dp_display->power_on)
+	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return 0;
 
+	msm_dp_display->active_stream_mask &= ~BIT(msm_dp_panel->stream_id);
+
 	msm_dp_panel_disable_vsc_sdp(msm_dp_panel);
 
 	msm_dp_ctrl_off_pixel_clk(dp->ctrl, msm_dp_panel->stream_id);
@@ -851,10 +851,10 @@ void msm_dp_snapshot(struct msm_disp_state *disp_state, struct msm_dp *dp)
 	 * if we are reading registers we need the link clocks to be on
 	 * however till DP cable is connected this will not happen as we
 	 * do not know the resolution to power up with. Hence check the
-	 * power_on status before dumping DP registers to avoid crash due
+	 * active stream state before dumping DP registers to avoid crash due
 	 * to unclocked access
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_disp_snapshot_add_block(disp_state, msm_dp_display->ahb_len,
@@ -1514,16 +1514,17 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
-	 * case - the mainlink was never brought up and ->power_on stayed false.
-	 * Driving the PUSH_IDLE pattern into a controller that was never
-	 * enabled times out, and .atomic_post_disable() then drops the
-	 * controller's runtime-PM reference without tearing the PHY back down,
-	 * because msm_dp_display_disable() returns early on !power_on.  On
+	 * case - the mainlink was never brought up and the stream was never
+	 * marked active in ->active_stream_mask.  Driving the PUSH_IDLE pattern
+	 * into a controller that was never enabled times out, and
+	 * .atomic_post_disable() then drops the controller's runtime-PM
+	 * reference without tearing the PHY back down, because
+	 * msm_dp_display_disable() returns early for an inactive stream.  On
 	 * glymur (Snapdragon X2 Elite) that combination is answered by a
 	 * TrustZone-level SOCCP/ADSP force-stop and a silent SoC reset.
 	 * There is nothing to push idle, so leave it alone.
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_dp_ctrl_push_vcpf(msm_dp_display->ctrl, msm_dp_display->panel);
@@ -1535,6 +1536,11 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	if (msm_dp_display->active_stream_mask) {
+		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
+		return;
+	}
+
 	/* dongle is still connected but sinks are disconnected */
 	if (dp->link->sink_count == 0)
 		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
@@ -1547,8 +1553,6 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 	else
 		msm_dp_display_host_phy_exit(dp);
 
-	msm_dp_display->power_on = false;
-
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
 	drm_dbg_dp(dp->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 472429d09200..b163954deafc 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -18,7 +18,7 @@ struct msm_dp {
 	struct drm_bridge *next_bridge;
 	struct drm_bridge *bridge;
 	bool audio_enabled;
-	bool power_on;
+	u32 active_stream_mask;
 	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;

-- 
2.43.0

