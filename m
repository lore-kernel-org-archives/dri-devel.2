Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B214606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ms7uG8oi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EC3HUd5s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EB9010F984;
	Tue,  8 Dec 2026 11:07:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1983110F97E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:09 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87p3ij2449621
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=; b=ms7uG8oi03KBKiVA
 PbjSCiOvrLsHf6Ue9lCawR/zJkAhCYcWqmgcLDimckx5w2zE0tNo0Vjg1p9Mqsmk
 SP1Qqup2O5Juz7wrM8XPBYH8pMRtES5pt/Y7k//iH/vhjeEa6OrjZyoRUp/YyP2W
 BK6dZLbixGngbzesEDOqJnR2OXjUj1hxzF87w0IRrbk+sP35yuzzaNx0EGydfFgI
 UGoNqjOqOtTaH7ky2hQjRJzwIoutA5XXT3Serp/yISkafOkVh64wSamC1gugLkBx
 MEhxt8ZjcdX9sZZEyJRViA9GA7QBPSFqgcIvPOi0tH/Izy1/UdKigtVgBHdRjcuL
 0TuTjA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68pyy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f32050e72so1252324185a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728027; x=1797332827;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
 b=EC3HUd5sIHAg8jS1qzelIxi7UdhgND85r0eYSWfx58RpHy6XrZezrgoqHPHMoG59O3
 jI/DqdST/Sxbi33T7ILrvoX7H3zyG6zHE8gZb9tvxzBzTziCpSfbSF+AFX+iKXHC2ENW
 VLxqbl3LgjYzx+A4Ul4xuzVcEn+zq17Q3QJWsvNCiJCTHXjnCvVcKH2Wu8bxPmc83YZr
 CoWnc06dfw3PxnwJARMfCAM8t2WddFK0h4aBSEbLQuZR4J++QZMDQLIi0fUth7E6s0DU
 gshacPfLbXr4xI9SgGeMZXyzLp/Mv+QAWgNBdQfod0ouaH9P6YKahbMsVtNPh3KG+yjP
 dR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728027; x=1797332827;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
 b=he5qjGEt82+MN1ejgjp2PLEvvN8F2NwduzSVFUCkzk1jd/UmkVVKtuXbFU2J0hXxPY
 9m2vH6ohiiEKtTjgsmP/GymuVIlTt+Dgh4oMeiUT4cY/yxV10R5AbNaI7q7Btjok7hUg
 STkJSUzLGRkJjG+1cIYsxeGrEWpYBkY5ySu+dL8nWbxHVXKnEKm8fnU6eWkbcjfUWhi3
 R/5vKlrAk3KZBmT3E+FE4R+UWopnaTknk0LUQ7XZkkqwxHp0WQNO7FqlgnyO9TQOm6J3
 kzv6eZdhFW82n9Rymbhsup+Rcj7Yq3eTrnjawSCFSj4tvpY7flhcVTn5WaRhABtT56+F
 m24Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG03GvhCcfie3UrmkHiHQFTvK3MSUGomxzPrmQ7GlLk7LKueKSLjjhVFvwxV3JaVZOvgKbsqMBV5Rk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9cmO5z0MaUNig8Z+B9Xvd4op9hqjP/8+JyksHhAPvQizjSDIKL
 5XZJwhWHk8XIukS874wZM1skkBv8Aw19o8QRJGeXYyyLUX30QZDCy6tJexmwDZAqMGBLCkmCz80
 7KbgQGPGRlAbhNQGFURcvdoak3kpRCUWf0MJKy4IsG6YzN2Iiya7/nn9A5zgsnj2SoXL0bmU=
X-Gm-Gg: AZFdTZcz46MYtCT/kD1ZnO1iK8cFEDAvcFciJ6NOYXk1qD3z6P03gJDv9VULaJtrpIy
 6wnEbmgEhLy68al1JQAX1etGs5nx54lpgB5WVjmGxRnvkTJkiXdrOiacBtSwjacpqy4aIkfGLwi
 vqQjBieaMh0QZIVruXQbBZDA9c0P8DtUpT+wYAG8g4UJCIrAIbNMl31UGaZAKonKhIgOliFF9m9
 S83RV1Lt9M1bGQyqKHSgJ1a9P4riO+1jXGUjpAb0zpchg5QmlUzSt/8qJwxU1mKlgBsn/ajz450
 bHvUPRCxvy34E0kX0GysDEojweMykfSm5d8sVWeKx4igCcFTpAwz9HzmzYchZ58NwnG9YAHFE4i
 lPvJuiR5K++qarG/RgevzLh6e4wRpFph6LBl/QfqREMSU0dbv8Iu7t+TB7nSbm95SBsnPLlEgoB
 6Y4wYB/e/NO6Q6cxor+Q2Ns0bZ39G5Hsflfbcm
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id
 af79cd13be357-94a827b970fmr2038508285a.18.1796728026861; 
 Tue, 08 Dec 2026 03:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id
 af79cd13be357-94a827b970fmr2038501685a.18.1796728026190; 
 Tue, 08 Dec 2026 03:07:06 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:05 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:40 +0800
Subject: [PATCH v10 16/31] drm/msm/dpu: add per-stream MST encoders
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-16-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6047;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LHFISln0XWlm2BWQrmbKHGmA5mT+j7f+tJmalHcWl5w=;
 b=bdJu1BrisfSK+EE5drIE9/E5hwoyHH7KoRqAf+BLukUcJEKLhSIfnv14PWwj8BS9eY/l83Ejf
 cIB6uPx7LXHBp31ihNJh0Q4Be6ivFDmNUjgr4lTyJsxWKPZabv0o1Tf
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: xxRmCdAe877uU_0ILpDJu4vxiDVmuAkw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1UPRL1u9esp4
 mg8N2U1esmH+UBCuq6DCwkuTV7Wl7Ic40wA+oq/76mazg6aaFkN2O1eY9M/JtdU4T7UYDdziuni
 6p+rN5MZUVTza9oD6nAz2uqe090SJ3M=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e4dc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=M5UlAMNw8M5HoqNq0W4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXy6YwGIxevAEL
 BzHfkfn6/ds3P6DuU/abCHZFpHnIgwG73Mb+ikVRn/YLXuohtNAsJu1b9RCH1VCZ21V1PWJ2oie
 l05Gtv3kO2GgJ1Vm2QPXanU7TDBn4SR3EAMvQfQz8CJXuEQqOwmWUxEZ/32v4qCC1H+qZRhJ5U7
 L5jauOITcQeI/snp3ldu5oW/0730w9yQK1VyqxjRPjYQ5k7OEerkd9epth13u/CiIrxM0wQF9my
 xacKdvVT96nChtK26owTDoAwoH8cSVYkMyNvgu+bYZIbD9QAAhiTOY79C6V1xaxTMN695afTbE7
 MSb3IvWqRgby5/zzjOClqntWaCLYm40ljkESIxJhwfpckZxdkrboN5HoMLLZw0Im5GsCATwy4Ie
 75yfcTwk3QXK8kgj25pwIgf4XRJoteTEWf6orGx9G86GqKum/d07uvDFu+09nbT4B+SQ5uawP9O
 1Ul3h7I6EA6L5KqHXmA==
X-Proofpoint-GUID: xxRmCdAe877uU_0ILpDJu4vxiDVmuAkw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037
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

Unlike SST, where a DP controller is represented by a single encoder,
MST requires an encoder instance for each stream.

Create one DRM encoder per MST stream, associate it with a stream ID,
and initialize it with MST-specific encoder helper callbacks.

This establishes the per-stream encoder infrastructure required for DP
MST support.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 23 ++++++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c     | 15 +++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c         | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h         |  2 ++
 drivers/gpu/drm/msm/msm_drv.h               |  9 +++++++++
 5 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index a8dcc8c684eb..802cb62fc010 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2742,6 +2742,24 @@ static const struct drm_encoder_helper_funcs dpu_encoder_helper_funcs = {
 	.atomic_enable = dpu_encoder_virt_atomic_enable,
 };
 
+static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
+				      struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_enable(enc, state);
+}
+
+static void dpu_encoder_mst_atomic_disable(struct drm_encoder *enc,
+				       struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_disable(enc, state);
+}
+
+static const struct drm_encoder_helper_funcs dpu_mst_encoder_helper_funcs = {
+	.atomic_mode_set = dpu_encoder_virt_atomic_mode_set,
+	.atomic_enable   = dpu_encoder_mst_atomic_enable,
+	.atomic_disable  = dpu_encoder_mst_atomic_disable,
+};
+
 static const struct drm_encoder_funcs dpu_encoder_funcs = {
 	.debugfs_init = dpu_encoder_debugfs_init,
 };
@@ -2767,7 +2785,10 @@ struct drm_encoder *dpu_encoder_init(struct drm_device *dev,
 	if (IS_ERR(dpu_enc))
 		return ERR_CAST(dpu_enc);
 
-	drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
+	if (drm_enc_mode == DRM_MODE_ENCODER_DPMST)
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_mst_encoder_helper_funcs);
+	else
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
 
 	spin_lock_init(&dpu_enc->enc_spinlock);
 	dpu_enc->enabled = false;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 554c61597a50..f8175319c2db 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -707,6 +707,21 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 				return rc;
 			}
 		}
+
+		for (int stream_id = 0; stream_cnt > 1 && stream_id < stream_cnt; stream_id++) {
+			info.stream_id = stream_id;
+			encoder = dpu_encoder_init(dev, DRM_MODE_ENCODER_DPMST, &info);
+			if (IS_ERR(encoder)) {
+				DPU_ERROR("encoder init failed for dp mst display\n");
+				return PTR_ERR(encoder);
+			}
+
+			rc = msm_dp_mst_attach_encoder(priv->kms->dp[i], stream_id, encoder);
+			if (rc) {
+				DPU_ERROR("dp_mst attach_encoder failed, rc = %d\n", rc);
+				return rc;
+			}
+		}
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 94f1382b09af..41ac73c38d20 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -147,6 +147,26 @@ static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
 	return -1;
 }
 
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	struct msm_dp_panel *dp_panel;
+
+	dp_panel = msm_dp_display_get_panel(dp_display, stream_id);
+	if (!dp_panel) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to allocate panel for stream %d\n", stream_id);
+		return -ENOMEM;
+	}
+
+	mst->mst_encoders[stream_id].enc = encoder;
+	mst->mst_encoders[stream_id].stream_id = stream_id;
+	mst->mst_encoders[stream_id].dp_panel = dp_panel;
+
+	return 0;
+}
+
 /* Whether @conn is an MST connector of @mst that is enabled in @state. */
 static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
 				    struct msm_dp_mst *mst,
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index d8fc04855f9d..1a4608e33092 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -9,6 +9,8 @@
 
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux);
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 
 #endif /* _DP_MST_DRM_H_ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 5a82664d6a90..b4f4e8dd6114 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -360,6 +360,8 @@ bool msm_dp_wide_bus_available(const struct msm_dp *dp_display);
 int msm_dp_get_dt_stream_cnt(struct msm_dp *dp_display);
 int msm_dp_mst_register(struct msm_dp *dp_display, unsigned int max_streams);
 void msm_dp_mst_unregister(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -407,6 +409,13 @@ static inline void msm_dp_mst_unregister(struct msm_dp *dp_display)
 {
 }
 
+static inline int msm_dp_mst_attach_encoder(struct msm_dp *dp_display,
+					    unsigned int stream_id,
+					    struct drm_encoder *encoder)
+{
+	return -EINVAL;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4

-- 
2.43.0

