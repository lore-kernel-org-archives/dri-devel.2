Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C89F606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzLt8APy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMB8azES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B89E10E9D5;
	Sun, 20 Dec 2026 13:39:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7992110E95B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9p9UB4180242
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=; b=nzLt8APyk4gCi6ew
 1ttWDiuDkHCpix0lvCY7ndsVZ62bVaT1oekKwdllLms7JIArBnQsu/jOQWDeXRGQ
 teI5+MVKRbZ4lpeIfCW+KKCYjjPY2xxlhbHqJBOdMy+CveBT/F/mJDsiRJUS+x3x
 AlMovKNFMWpcVZ4r0RzFXD3Yx5VQqZD0xo3F4MFVZ1edIEZKR56bnmCx5MGTLLJi
 TtryL7nINKmVOV+dvnShXJFMYGjZm0Xa7aQ5dgrhEoxuMDcXs/t40J7vX4GyzllG
 f1YvEWreBM3KqPh9JBLSZUSrl18CFwYBGeb8zEE7Wq0e7qZGz3pTO8OHFCF2ZQSf
 g3gp6A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9jg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso3193383a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773976; x=1798378776;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=;
 b=FMB8azES5OTnvtIac1MLr26sozhLqFFYER1Ayn0QhYGqpjHwL0o08KzAsfrHOCV+Ef
 aKYJJoCjG/kyD9l0ymyb369OoHX9sZLNTTaYNRTc5kE8lmnb4eKUtR4guBL5Bo3rCklR
 /5mBfuq9UMKvJgOhfCAYxA1YjIWEI2+mDCUjzzBXr3IY8dYmNQ6SD+XITY/UpxUmB0Ny
 Vp+ZBkHoDQ0OErNcjpdVW6x2JqghgJ7XwaBrA/trMi+vOEvNd3j/GCS2us4HA1rbWqB4
 knaa2bVZ/wZvpBUbX/cJvnHxM+GaBtBx6Kui+z0ateEOKOACYQKSkY5AlkCV9oNmLy0U
 p3cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773976; x=1798378776;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=;
 b=v+dwxxRHEKDhF6oHDirfIBzC1lX13RKR5nikpyPePOI2E/l25T9LjYGW4tN6PNd8cg
 J5ku2++Hs7koLpeRA6clZQIDJxVHgJMjvEZNv0n4YKpBzFW35MVUGgPmqxV9Tqonec1p
 MNAcv3m1UKEQPVtv1chZf5u+K8cOiU240aIvxlKfnPX5cgX7YWZQrfhILun8T4NWDldO
 ExJ1srpkDCeOdt1hz3BfPwOLrZ7Xxv3x5WdDYy1RsYIMrvMxSiYc13TCFBrk9aCdzbM9
 YNGge+obNGGCNNPdB+xY5759NULhnU6sjhe1KUcvFY2vPXVeURPnl3ZyjeKlpoee7sMY
 GTvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMwEmW1lqwQ+12SSkg+HNXUWm3sejzv/Dt6d/QYgZPVEv9VAsEe3A0uMTAute1IOVvxXBx6TfjyR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfAuX8E2X6sjAc/k8FU2Gx25XMHbYVejN/qjkapBZ8tnEkircE
 IPTojdiJIDLF67puGHBPayx5P1Sl161m6z9iE6ruGlFTETgi51g09DEGwbubDvpKcdCn6q3LYqV
 accARKeANP52xk9i4zmgE/oRzeyW18zBL1U70NbW6s88ML5R2/CIAkauRxfc7vbBZ0qF7mLAeJc
 juZ8s=
X-Gm-Gg: AZFdTZc4s85KIhOHTCoNkAdJNWHUwKSd+OgNX+RGEIpmh6qSEqLd61Z9ZohipIfm+XK
 eRNVgHrRbsKc9nF1nUOYswIYXn+SLzmFPS5wtXYKx+ydLYf2F94L3WbOPO0RZMS3LobR4BsxzhA
 Y9wDmcrGETIycRTea5YwxnGlqgTn70VZa+L/iw/QLWZVetyhfqy2nAEuvFWZck4AyW2ZSNxSNpT
 cG410OpfeY0pvTpTEX2KdKm8nXzBtPqiTrbyGdR5UhDMhgkPFRencyG84NAb0yKe9uCkM1MNReP
 1vxyZvCpDrqn5Dm9Wh40CvZpm3Lropig2TDaf7E6ywFrrgPWhdB3ZhTn1lMYNFo6CpNy+gmoI2W
 Ec3DnkGYCSCP9vU7vFKoFDa+kJZSRWWr6RTtvsbq3owoKkSwsixKJ5SS33iRrZRwvfXT4HjEigu
 rOf4n13sY6KLSKGtzjJV/X
X-Received: by 2002:a17:90b:5348:b0:3ba:3145:1892 with SMTP id
 98e67ed59e1d1-3ba31451981mr2214537a91.12.1797773976389; 
 Sun, 20 Dec 2026 05:39:36 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3ba:3145:1892 with SMTP id
 98e67ed59e1d1-3ba31451981mr2214514a91.12.1797773975886; 
 Sun, 20 Dec 2026 05:39:35 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:39:35 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:25 +0530
Subject: [PATCH v2 14/15] drm/msm/dp: sequence MST DSC with enable
 callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-14-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=7837;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=9fyo6SBsSTO7bWiKOPecewhBV3OYh4KaHEajPLIg1Xs=;
 b=gCiPAo5FXV2qkhMgWxK4F4B+NSsSYY76BdwGau/xUlx5Xjov7eCnFXiYlwY2aVtgOgkpkYRRg
 5FXSuEHi6jqCnrVvpMHeoAcY7JMwhImt+LYzWNP8LmXTgU2PiycT3qA
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzMXe6GlUYUtR
 3GWWT6ZuQdDxgEsn5xhyub+ybEAz+zMn82iG5z+L6KxtjnFT7UqwYozo6N8ga1JXjUpQHkQ9l/T
 2Nf2CWglJo91KtMYwZJZwWtOITybkTRYKD04/80/V08gW71ACvcgUYKe9eIlhfF8ChoIxTdLLTq
 E2c9iusTM4kGY6JMkpXHrUM/zeLTuRL5TBpPMFI/7Ow/8Qc8zfm8qvR6beugIF0OxYLfMr8NMaH
 daZF67AwrLszk9FnxEG/IPki+l4dz3X50X3YXTCFbL8w3O5pMCnVXhGrKak2QmFdpQj3mDSdYd9
 CvShE4nxzNUEf4IkaTToGsq90vBZYYCex+acOf+Z9nR4hLof5a3QtAAov4G6m2mgczqGQxzs9Vm
 zxKtR+dU5gBwnuVYcw5Aw9jOLUoTph9+oGRFdP8QvKVtJH7lEuvQ8GNF8Gk3dl80V1+P+JpgbTK
 cGdLfX4Fzx+6cPYKeWA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27da99 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AfyC6ZrZlBmDB59onKYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: CfnfFbfAsy_NeaXw7_4KH0J5iXvteYHz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX33PDXXgWG2Os
 JdPegDs+hzutSDqYPaauMa7kkQ9vwYhdYxRG4I5/olVbaxfPdevc8cxUpy9U8GnvQfgn3X6QW5g
 xNBqAk0yFqJc9lG0WlP8iYRppAAZsrc=
X-Proofpoint-ORIG-GUID: CfnfFbfAsy_NeaXw7_4KH0J5iXvteYHz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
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

MST DSC has to enable branch decompression after the source stream reaches
the FEC setup point, but before DP post-enable completes.

Add a DP display enable helper variant with optional callbacks and use it
from the MST path to run decompression at that point. Keep the helper
responsible for source enable, post-enable, and error unwind, while MST
supplies only the decompression operation and matching rollback hook.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 40 ++++++++++++++----
 drivers/gpu/drm/msm/dp/dp_display.h | 10 +++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 83 ++++++++++++++++++++++++++++++++-----
 3 files changed, 115 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 8ebecbd082ee..e45ba1b10091 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1951,9 +1951,10 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 		DRM_ERROR("DP display prepare failed, rc=%d\n", rc);
 }
 
-int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
-				 struct msm_dp_panel *msm_dp_panel,
-				 const struct msm_dp_mst_slot_info *slots)
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb)
 {
 	int rc;
 	struct msm_dp_display_private *dp;
@@ -1967,21 +1968,44 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
-		drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
-		msm_dp_display_unprepare(msm_dp_display);
-		return rc;
+		goto fail;
+	}
+
+	if (cb && cb->pre_post_enable) {
+		rc = cb->pre_post_enable(cb->data);
+		if (rc) {
+			DRM_ERROR("DP display pre-post enable failed, rc=%d\n", rc);
+			goto disable;
+		}
 	}
 
 	rc = msm_dp_display_post_enable(msm_dp_display);
 	if (rc) {
 		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, msm_dp_panel);
-		return rc;
+		goto disable_cb;
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 
 	return 0;
+
+disable_cb:
+	if (cb && cb->post_disable)
+		cb->post_disable(cb->data);
+disable:
+	msm_dp_display_disable(dp, msm_dp_panel);
+fail:
+	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+	msm_dp_display_unprepare(msm_dp_display);
+	return rc;
+}
+
+int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
+				 struct msm_dp_panel *msm_dp_panel,
+				 const struct msm_dp_mst_slot_info *slots)
+{
+	return msm_dp_display_enable_helper_cb(msm_dp_display, msm_dp_panel,
+					     slots, NULL);
 }
 
 void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b3b1a47de2e7..019b9a580e11 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -60,9 +60,19 @@ void msm_dp_display_atomic_enable(struct msm_dp *dp_display,
 enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 					       const struct drm_display_info *info,
 					       const struct drm_display_mode *mode);
+struct msm_dp_display_enable_cb {
+	int (*pre_post_enable)(void *data);
+	void (*post_disable)(void *data);
+	void *data;
+};
+
 int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots);
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb);
 void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 				   struct msm_dp_panel *msm_dp_panel,
 				   const struct msm_dp_mst_slot_info *slots);
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 4cbf569d354b..e054a00de5a4 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -681,6 +681,62 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 	return ret;
 }
 
+static void msm_dp_mst_clear_dsc_state_locked(struct msm_dp_mst *mst)
+{
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		struct msm_dp_mst_encoder *enc = &mst->mst_encoders[i];
+		int ret = 0;
+
+		if (enc->dsc_aux)
+			ret = msm_dp_mst_dsc_update(enc->dsc_aux,
+						    DP_DECOMPRESSION_EN, false);
+		if (enc->passthrough_aux) {
+			int passthrough_ret;
+
+			passthrough_ret =
+				msm_dp_mst_passthrough_update(enc->passthrough_aux, false);
+			if (!ret)
+				ret = passthrough_ret;
+		}
+		if (ret)
+			drm_warn(mst->msm_dp->drm_dev,
+				 "failed to clear MST DSC stream %d: %d\n",
+				 enc->stream_id, ret);
+
+		enc->dsc_enabled = false;
+		enc->dsc_aux = NULL;
+		enc->passthrough_aux = NULL;
+	}
+}
+
+static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
+{
+	guard(mutex)(&mst->mst_lock);
+
+	msm_dp_mst_clear_dsc_state_locked(mst);
+}
+
+struct msm_dp_mst_decompression_cb_data {
+	struct msm_dp_mst *mst;
+	struct msm_dp_mst_encoder *enc;
+};
+
+static int msm_dp_mst_enable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	return msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, true);
+}
+
+static void msm_dp_mst_disable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, false);
+}
+
 int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 			     struct drm_atomic_commit *state)
 {
@@ -697,6 +753,16 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	struct drm_dp_mst_atomic_payload *payload =
 		drm_atomic_get_mst_payload_state(mst_state, port);
 	struct msm_dp_mst_connector_state *mst_state_data;
+	struct msm_dp_mst_decompression_cb_data cb_data = {
+		.mst = mst,
+		.enc = mst_enc,
+	};
+	struct msm_dp_display_enable_cb enable_cb = {
+		.pre_post_enable = msm_dp_mst_enable_decompression_cb,
+		.post_disable = msm_dp_mst_disable_decompression_cb,
+		.data = &cb_data,
+	};
+	struct msm_dp_display_enable_cb *cb = NULL;
 	struct drm_connector_state *conn_state;
 	struct msm_dp_mst_slot_info slots[DP_STREAM_MAX] = {};
 	int rc;
@@ -738,15 +804,15 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 		    panel->stream_id, payload->vc_start_slot,
 		    payload->time_slots, payload->pbn);
 
-	if (panel->msm_dp_mode.dsc_enabled) {
-		rc = msm_dp_mst_set_decompression(mst, mst_enc, true);
-		if (rc)
-			goto fail;
-	}
+	if (panel->msm_dp_mode.dsc_enabled)
+		cb = &enable_cb;
 
-	rc = msm_dp_display_enable_helper(dp_display, panel, slots);
-	if (rc)
+	rc = msm_dp_display_enable_helper_cb(dp_display, panel, slots, cb);
+	if (rc) {
+		if (!dp_display->active_stream_mask)
+			msm_dp_mst_clear_dsc_state_locked(mst);
 		goto fail;
+	}
 
 	drm_dp_check_act_status(&mst->mst_mgr);
 
@@ -755,9 +821,6 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	return 0;
 
 fail:
-	msm_dp_mst_set_decompression(mst, mst_enc, false);
-	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
-	msm_dp_display_unprepare(dp_display);
 	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
 		panel->stream_id, rc);
 

-- 
2.34.1

