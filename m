Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CC0606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEHQeoE8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WAkGZ/b5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C95CC10F976;
	Tue,  8 Dec 2026 11:06:53 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF5A210F95B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:42 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G1K1226122
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=; b=EEHQeoE8yQLsGhGE
 0Hov3TMfS4Wkz3UkqCQuYPBMKMQlxF270xzDps+0T/bwmCKR5JIAVMH9JdoST2FI
 MVLFKn9u4IhXEuVKztCmdEE7ZGM6ASc4F1DeiB02SZXc7aNLOUSbhAUH7OpRNIe4
 CB8WCFpOjS+CWsd8IgjoyTR50ydbVq50a0HtQU5G52fof65GhQA9rU3MxwVlUJvm
 Yf6ZglM4eSyWbGahaFTyu0kGR/mcxXRxnkv5syzq/OHMkzci8l+qCE1cu6A4O/R3
 J6HHNVAAV6sucSpHXAQCCXvVwT9gLWpGH/IZWhFQ+OgCd8Lzct1g7kSSu99aHgkv
 7VKHSQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjuc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94975041698so189330585a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728001; x=1797332801;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=;
 b=WAkGZ/b52e0/m0i1HyvnkHqAW8imxC4BZ76uqZCFStEF66ajLWTQIbkSooZWJ1gjTN
 UPi5kvfMRIN5312cw5rcezVDP8ZNFxcyp8jbCMWKs0viINxWRx2gGDhG/rTziA4OND19
 KGyGoADMLzdbQqcCdcPNEyLAz+KSfB0omDYYe0BEosyZGscfXPES0Mr8QEP1dFGhk9jD
 vZYWW+n6XtnjdslIfakbtpxzXK3e/CKfOm7l7NktLUipaupyg8GRkhayD4mX6CFZrQCu
 yxkgzsmyFLspt8ob7ceO0suGDYPOUCHXoMPkaEajKLQnXroqpVt1d07t2CaJTObuhZeK
 tkBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728001; x=1797332801;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=;
 b=AsoTk+874ry2+dS2aa541AyszPzOsgH+WlY9tGUI7oI+7YrBZ9iaTdaehiUGJNcud0
 YhSlNMPaJHqTrht1KfDJoumxew971XaW2mHvHDdWUK+UKAj4/aUT388zHYAFpb+LGwnx
 kCzh/zbGMrX44i76QpPSVTKFJPodrUs8EYexnUmR/iaxpdP/sCDnGLQJqLJCVfcg13nu
 17Ui68i62nSu/+FAKShYr3Bs5nvtT2HPkLIcQ6M+LR+0sVU/tpx6+BHIYC9vdF4kYkGW
 M1T9NNSj1p9CYZTH/7JIE+3p3KCIwtXtIDO91jGbN1ZfzROg5ZkYYMXr8hnDsEl+15W4
 tDkw==
X-Forwarded-Encrypted: i=1;
 AL+hErErq9ytJR53qae0xKycLCBraBjvQmFj7hZDGC5arDBnQiI4K+AsYKBVjMFGK7srR4G7KGsX+5q1Vz0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+J+n6BgoeSQ/7OQ2bEn2iAHGm+KicwV/NEroMW8mO1dfw/8dcd
 nkZ+fZ03ixHSONHjk6JPyO2/KUulLXp+/AaLbIh5SUGUeoq0bp75jdbk2n+kFLR5fJHZi4PgCFV
 sQYKwc8aW6WOqvXBx4YIZebQckCp6VRfcDkucyvJwlqicwaBt7gm1MwJLISqEP2AaAQZu1n0=
X-Gm-Gg: AZFdTZe0bKUqEasdw0WfkLwJPLiHobfysaKKSDBLLuddYGj+0s5kcZ9xTTuIqDNIogQ
 RdAEvp2eR+1AH68hDtTe7NkvDsM9qUMH2FTcNSAUU/SnfTo34+Syz8zT2mBknDSYdGHhb5SwxLH
 zf6JH7RD6dFKZMnhzS71n6ow7qc0BlevN2AeJbS7KSoyGNNwJLypdwBJfyhJ3AhFtCQnNf9u/KK
 GZ6QGyX3pnHiW2iyBIjNS60OsXitsa+9HbUh0tUu85Kc1I9CXrdTY0TXNW9JEEulZQUo0hjIJK8
 0yp6bp9bz9iMBVBhg+WLVa//iGTJIvQEVe/KENwS3xU/Ojy+nTZhMWGVtbDoeaupiZXXQ/RCKRp
 8yV8gAGwFCt/RLmVp5GXeCOrPd3La5KL1w4+DO48YRdZ/I0q3IKHw6ET2qU+VwAzWneZa56ivL0
 Sm1ojrPwicb7guO2ujVB82Ge6dFxB66FbPwPSP
X-Received: by 2002:a05:620a:2a07:b0:93b:d7a4:9d4b with SMTP id
 af79cd13be357-94ab446fa2bmr399353185a.30.1796728000955; 
 Tue, 08 Dec 2026 03:06:40 -0800 (PST)
X-Received: by 2002:a05:620a:2a07:b0:93b:d7a4:9d4b with SMTP id
 af79cd13be357-94ab446fa2bmr399349285a.30.1796728000463; 
 Tue, 08 Dec 2026 03:06:40 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:40 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:35 +0800
Subject: [PATCH v10 11/31] drm/msm/dp: add msm_dp_display_get_panel() to
 initialize DP panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-11-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3877;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=k4NYsLoFbj1SnNwR3cD8439/mSBErO7qhWjmWvaW3VA=;
 b=aFqbYseHkkja7WxwpxmDL4CgyqeQ7aqMSTJdI8wiz5X9PLht0dBEr7IUCDczdbjOKyDhivZPM
 HwgOsNCEFQ3C41s2yk9OWlFa9JWICgUIxUI/x8pNuPqAva6wpzgKWSh
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6Qn3tNLbfkRs
 twK7QljIlIS6+4M2RnGmeTYWu7w3587hSL5YWnKNc7MJ4Ibp1SDC8gG+M80xEHHdcNeI7t/cnYx
 r9wAGUZJGHt3EZ9wzo4ynn0dd+ddVOntO1AD0d34MrS5SrsVjXwoeK9bpXQ1BXkC1AqTjQOaOVX
 OBceibT+S4yGc6q98hZQ8RNLGvFohtAWdtCSWk498ZL0x0vtjhTrOP/DmfJDfhO8XSWu0MnQV03
 kKczLv+MB2v7pU1ceX3Xpr1fQPyl4ekfVrkf5eRZZ5hG0KWFseogzQmHJH7FTB6Bchfd/QGBwGv
 6VaCT1Fps/mk2db5yu5HZkZhqr+JbExST+OfFPhbHRxGLFeImLvWObFtlAfXaas8rGQRGP5uwLL
 9Bp7cDnuQgP+6sf3WY9A3k2uDC880QJIhX2tYZrEoXEVTLW7SdIYukEQz8lRTkVKtmvbURHbnzL
 NZCE0nC4xfnKIkHpxzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXyfFFCFflJQ/6
 adfDorhPBKZphPm6lfzcHL3qhGxiD8Zsut2QPGM2E8YsLPZLQ0q1reqhEB6aj+nsFemFXjoZ8gQ
 DeHOa23pwj1xgLdO4k6MdbLpnj4flk8=
X-Proofpoint-GUID: lzikVfawcwDBEKQnVaT93tUpcGafeYgw
X-Proofpoint-ORIG-GUID: lzikVfawcwDBEKQnVaT93tUpcGafeYgw
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4c1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=kCKOgzAXqFYlHSlaV6AA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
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

Add an API msm_dp_display_get_panel() to initialize and return a DP
panel to be used by DP MST module. Since some of the fields of
DP panel are private, dp_display module needs to initialize these
parts and return the panel back.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  9 +++++++++
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 +
 drivers/gpu/drm/msm/dp/dp_display.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h |  2 ++
 4 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8919e721184e..969ed095adc1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3131,6 +3131,15 @@ bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ctrl->stream_clks_on[stream_id];
 }
 
+int msm_dp_ctrl_get_stream_cnt(struct msm_dp_ctrl *msm_dp_ctrl)
+{
+	struct msm_dp_ctrl_private *ctrl;
+
+	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	return ctrl->num_pixel_clks;
+}
+
 struct msm_dp_ctrl *msm_dp_ctrl_get(struct device *dev, struct msm_dp_link *link,
 			struct drm_dp_aux *aux,
 			struct phy *phy,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 9478f127c6d3..8db5f714519d 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -61,6 +61,7 @@ void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
+int msm_dp_ctrl_get_stream_cnt(struct msm_dp_ctrl *dp_ctrl);
 int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 			     struct msm_dp_panel *panel);
 void msm_dp_ctrl_mst_timeslot_setup(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e60927d26a75..7d035240b6c3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -536,6 +536,34 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	return rc;
 }
 
+struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
+					      enum msm_dp_stream_id stream_id)
+{
+	struct msm_dp_display_private *dp;
+	struct msm_dp_panel *dp_panel;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	if (stream_id >= msm_dp_ctrl_get_stream_cnt(dp->ctrl)) {
+		DRM_ERROR("invalid stream_id %d\n", stream_id);
+		return NULL;
+	}
+
+	dp_panel = msm_dp_panel_get(&dp->msm_dp_display.pdev->dev, dp->aux, dp->link,
+				    dp->link_base, dp->mst2link_base, dp->mst3link_base,
+				    dp->pixel_base[stream_id]);
+
+	if (IS_ERR(dp_panel)) {
+		DRM_ERROR("failed to initialize panel\n");
+		return NULL;
+	}
+
+	dp_panel->stream_id = stream_id;
+	dp_panel->hw_revision = dp->panel->hw_revision;
+
+	return dp_panel;
+}
+
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b0b7570cb16c..96be45c3dc92 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -59,4 +59,6 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
 
+struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
+					      enum msm_dp_stream_id stream_id);
 #endif /* _DP_DISPLAY_H_ */

-- 
2.43.0

