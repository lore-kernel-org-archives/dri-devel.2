Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4826A606A692
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHPQtQSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPOmirxF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E2EC10ED97;
	Wed, 30 Dec 2026 18:35:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EE4310ED92
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:58 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQMsB2880444
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=; b=BHPQtQSas3aKbjUo
 3ayl6ek98//sZ11PoqZN5eNM4ImQmcjNapzRdq2fRbjAJc4VFLJiP0VV8Uk6UOBh
 1y6yFTkhsDzTJWmgERHNYDUDhr37dY8yNhEOasOuYCuVGQDzLx0fvqBRx2zzcFh5
 5SBClF7DFgoHsj3yP9vkiLex5sNGhoe4/wFMl69w6WwXfQby/ctDJpCeYoPg/nnG
 Sm8gdbS3Qpr4mZuLcBaPxAWntcJBA4o9DTdcY+6oE2POP1VyRA6uiVsULmZGQ4AH
 CEDZXTrsLHebMGEX7Jm5WSVqnm0na5HiafZgpVPi1bsvIsLw8mJ8FRYlUaMUhAUp
 Fo11HQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3q38-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:57 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f75b246980so53730395ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655696; x=1799260496;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=;
 b=iPOmirxFtW+Rd/uLGf1dDBA0YpDyTbMT4/TfdgoWsuU45WWTk8Up/qPCFHW7yCAbtS
 7OXQHfDDUx3qdV5O87ba5CYcDExy8kcHyi6+de/GqSFhOkNxhIkSfEhcR2T6k9zwVmKE
 Fk9CbFUktBuSuvlkjNmyyIgoJZCzwqJ5zmqQax2C1kgE2iw+eg0xPg0IGn0Qv+Jq4lpZ
 aGsd7oGjtV5PyL2TJ9zkAWj7DAQiZKurgFaLYGvhIUo12Ytk0XbWGZr+/XE0RXKMjecu
 e+DOKDKyovXEppY4TxnWBpZ8QCB+cNsaYdx3j+Zn0uvyOnfQcGwBZM55HR3JHxIW25xs
 flUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655696; x=1799260496;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=;
 b=dZuKN5AFKreKunt4aCs3xAQ6LRlaYKqTbplIrbk0XB/g9QRh36h+hEWKvmrlsGuDk8
 63k7ShdiNeM9R04EGCSbSVeHquh2BSpf9RCSxhr37bOeC5s8WuNs6HDFsDnN+gYT/g18
 G7kdOtyPyfMvjSUhDOpC+JfeJYSlUHQQRvt0kxj1r0KpOTtYW/0FNzEaMffM4M6qCBTk
 5OilJYTohBv3nzcY7SmAAvAYxiDvbhMINhGyT7N2aPP6z1xbi4Kkr9djrIBwRGetZt5y
 KWQbEgg2YDS8mkmaIlehW/TWQM56CqON/mdegmPAnmYLYNw+qdS+qPBa5nUMFwXq/ZkY
 uY7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFzWFVPitiD9zB68sVU9qMT+/MMk1jsyil4e2TboTMHCg6cl8uinfIdcTPabiknDMgKrsBnz5yEBek=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErzLH8sjr6qL3993VLpuHo0qR5AHgSmd37XhZd+IZeapIBnPmi
 X+sri4ZgMjupj75dtJIQ3qJbdOqCmVLFPgd9wO3JtBIyGiBTc19PnY354MI7lWiB5l3JDeNxTLm
 3t2/I6dtFxsw2ClnssLAhWSTluxy38JpSwhfxBvg4lrZ+NyLqtsY+odhkVzfr7z3oc6OkIrc=
X-Gm-Gg: AZFdTZch0P6UyOV5RdFSDHT7Y03AQkOSfIu3f7/9806eL4ioXwvaKHeVRFzyD+19nQC
 +BIgtWsdmwDnmd4j5Uen8sDGE3fYfa4AYKigIf++E0CIksnZV2inyQlbVwLgDoi1HDPRUWIBp/C
 01xqjS91u7X/+umalBk7B4EDb6PfG97H2PBWOkJit8z20NSw4YfczpFF10UdNMd89a8LIaSxszl
 x/Gj6ZaHgwVxE1o7dZjoWBjPWqJlRjGWe0lUFsrmJSNI3VvND3e3QuK1dBu9VI72Abx4vxrak3a
 fVd6EYmUHh97hUsu7hysaCMSY6jKjciacgSqVVXhHXxVU/F6X9w7Be2NiBa38rxU9fQPNOR6fCm
 zLXEdCZqKnQry2Oo89ULHwvjfvksw2Amy01ppFnM6qBC/LlJuFovTB8QZC6kZDLxdgIAeGTQgis
 tA8uvC0IGmfIqljMYtQ3IJ
X-Received: by 2002:a17:903:2352:b0:2e7:67ad:8e9d with SMTP id
 d9443c01a7336-2f77225aedemr177023235ad.30.1798655696004; 
 Wed, 30 Dec 2026 10:34:56 -0800 (PST)
X-Received: by 2002:a17:903:2352:b0:2e7:67ad:8e9d with SMTP id
 d9443c01a7336-2f77225aedemr177022945ad.30.1798655695473; 
 Wed, 30 Dec 2026 10:34:55 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:55 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:50 +0530
Subject: [PATCH v3 14/15] drm/msm/dp: sequence MST DSC with enable
 callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-14-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=8371;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=fOPNvqWFs9u9UU87J3+hBE7iUHPxcE8sKYbPxbD5GYk=;
 b=yeiLQNfGSYdZLlpNqpBBeroHjbXlHbrL9HOTy7bYrmhSa0J78wfR8mMjfIvcqI3ZqRszMqP/b
 Y7oPpIVZMxiDXiWsBrmwO704Iw5Di+wjeskAyDyQM4dSp/KL/kKRUsY
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX287mTqgICUnk
 YQoOP7v9Y4VlutdcpuFZH1vc9eEv3xt27YeUYbWvN6brSxi/FDsqE6smYD++fKbcFfWRNV911yD
 WPEwGFtw6xTMiR5mCoCOU4F+2EPlXO8=
X-Proofpoint-ORIG-GUID: XM9u7CDNgkq0Kq2c1yEnFzR4nmKfXtil
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b354ed1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=J7UzRb8y7xYreOT9RysA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: XM9u7CDNgkq0Kq2c1yEnFzR4nmKfXtil
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXwOGoGUv6XooA
 7bpC+isf6F8xEhKJx67O5KXjnviGs9FPd7TCPjyk54SSh20TJ78MjbxMrCP+IX8U8Vbn41PSGps
 XiMCPxD50/PACZCwCeAyeqsWFtAbLT+RPJZ601ie1WMVg1wmF4bOPoUVmC75o9JTHu8WofS3IbN
 zZN0t3Jtr9W240ky2HDqeohIoqwGpjavM3WDG0/stJcbZuRu0TfF190GTm1AjxLlJM93Qz8Djwg
 Kll6P8Vr0SVqxkyxnbaPFRD6hj5OdggSqlHfqwSHEDyTa9BQ6JFe4EN4P3AxTNzubXeXheSur6m
 Q6rqc2YlhXo1bpsODaddMQfzr7VBeeHgRq+p9U08D1ibBPYq1XRcHQR3tOI7g4A3nqV/w8fWKxD
 HnuQYyuF238+fMGbWZd7lhki2geGyEsGYCnEotQMw7LLvrKctSweBhWN+vjNdCW2RKAZzZEJMsO
 JrWHEUWlIrS6bji3LOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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

MST DSC has to enable branch decompression after the source stream reaches
the FEC setup point, but before DP post-enable completes.

Add a DP display enable helper variant with optional callbacks and use it
from the MST path to run decompression at that point. Keep the helper
responsible for source enable, post-enable, and error unwind, while MST
supplies only the decompression operation and matching rollback hook.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 43 ++++++++++++++++---
 drivers/gpu/drm/msm/dp/dp_display.h | 10 +++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 86 +++++++++++++++++++++++++++++++++----
 3 files changed, 123 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9e26f13a8f47..bbbabe2dc588 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -2119,9 +2119,10 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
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
@@ -2135,21 +2136,49 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
-		msm_dp_display_set_link_status_bad(connector);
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
+		/*
+		 * Disable the source stream before disabling downstream
+		 * branch decompression, mirroring the normal MST teardown
+		 * order in msm_dp_mst_stream_post_disable().
+		 */
 		msm_dp_display_disable(dp, msm_dp_panel);
-		return rc;
+		if (cb && cb->post_disable)
+			cb->post_disable(cb->data);
+		goto fail;
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 
 	return 0;
+
+disable:
+	msm_dp_display_disable(dp, msm_dp_panel);
+fail:
+	msm_dp_display_set_link_status_bad(connector);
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
index 5e6238c02c47..b45b9445e1a8 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -11,7 +11,9 @@
 
 #include "msm_kms.h"
 #include "dp_mst_drm.h"
+#include "dp_ctrl.h"
 #include "dp_panel.h"
+#include "dp_aux.h"
 
 #define to_dp_mst_connector(x) \
 		container_of((x), struct msm_dp_mst_connector, connector)
@@ -732,6 +734,63 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 	return ret;
 }
 
+static void msm_dp_mst_clear_dsc_state_locked(struct msm_dp_mst *mst)
+{
+	/*
+	 * On hot-unplug the branch device is already gone, so AUX writes
+	 * below would just time out against a dead link. Skip them and only
+	 * clear the software state.
+	 */
+	bool connected = msm_dp_aux_is_link_connected(mst->dp_aux);
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		struct msm_dp_mst_encoder *enc = &mst->mst_encoders[i];
+		int ret = 0;
+
+		if (connected) {
+			if (enc->dsc_aux)
+				ret = msm_dp_mst_dsc_update(enc->dsc_aux,
+							    DP_DECOMPRESSION_EN, false);
+			if (enc->passthrough_aux) {
+				int passthrough_ret;
+
+				passthrough_ret =
+					msm_dp_mst_passthrough_update(enc->passthrough_aux, false);
+				if (!ret)
+					ret = passthrough_ret;
+			}
+			if (ret)
+				drm_warn(mst->msm_dp->drm_dev,
+					 "failed to clear MST DSC stream %d: %d\n",
+					 enc->stream_id, ret);
+		}
+
+		enc->dsc_enabled = false;
+		enc->dsc_aux = NULL;
+		enc->passthrough_aux = NULL;
+	}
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
@@ -748,6 +807,16 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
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
@@ -789,15 +858,15 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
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
 
@@ -806,8 +875,7 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	return 0;
 
 fail:
-	msm_dp_mst_set_decompression(mst, mst_enc, false);
-	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+	msm_dp_display_set_link_status_bad(connector);
 	msm_dp_display_unprepare(dp_display);
 	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
 		panel->stream_id, rc);

-- 
2.34.1

