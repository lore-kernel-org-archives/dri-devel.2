Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DE0606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyI6Kj/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnHdl/60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52F5F10F96E;
	Tue,  8 Dec 2026 11:06:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC7CA10F970
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:37 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87OHwI1432305
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=; b=FyI6Kj/JvJUGPcrE
 75n2T6Ryq8EsHUMEwHqiOyshSNjZxD5CX3D/y1ofA1RF7xOEpWLIN1Ii9Wj/0vqB
 6MQvtxBUT7LaRZE9Av5Sx2YhWENmzQQTPEj4AKcD7Hv4jcG9zT1W8i/ChVPKv9FQ
 5AD2QDLGCHAXaoG1R3TqTUtfcmhDmcMaBBaXfGaigBYFhNn3XdHkg/eG3ZjHDCx2
 1vQHGS9c+3YWEDfgZOUG1cxavtqVvoRG6YicJJluj8cLtpl2YqBSJWW5S5BIXucg
 Wts5e3sJqrV6qUqLyVA9OJtQIVgzEaFI2DLenDkeXhF/69PEwY60QftM+B/iIl/d
 ni9KRQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8scj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94961511b61so734125585a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727996; x=1797332796;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
 b=FnHdl/606kEoOr0y9mIL274gYXYiMP1Zk7Ql/F3ZfeBZWxnimjkGM6PcJTVLUbFBER
 d4xFZZf2rUjVpeVaeX3s8/tyLde7V1Xw+B7Jho/nwgOxyuTaef7fSX+iMXT7ebrjtkbo
 JrIkpDgh7eMQAtCFrmnZzowT8ccWaSuD+nWgnptl3SBSfwxNZPAOrkrWlCOfnDyYmZ1t
 q2jFf6pr4pd4oB46p/+HjG0e3MzC8XLDf+DVqgsaImaeuybhZDiwLCS09ro8PeqAFXLg
 E+h4TwCzdTCiKR/Lo8DMiTiuxPBsY+9liVFXazqo+2iXvT56U+bbwC/SU3xZ9XOb4eR7
 EA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727996; x=1797332796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
 b=eSw4oLXmUPL9JcCrBwCiO0pLfp6ShICfwV6QoP0zmyGQSe4kWnEYqFaryWcSxuHR2d
 ltxrvSqxjiwnFD8bYhabLuXe/JHq7J89R35qddXh8Dc5v2DfhV4+3n9kFRPiBwtjwxIy
 3bKqcpkc6K8HNZvTowvublPMCXBGpeMH/xuQ8HiddKZ7bGmsnoLDAeAo8LAnJOBPVl1h
 KJzACKIsjjup4QrH8V5gEyLuxqf+ZDIy4mIOIO4yp6ZkVc0/npNnekr68zICxzG2tAQh
 FGRizUiIBYe0dtjiW2A2oQ/P6peqoDDnYiAnAkR3o+Eu3CFh+PLsG+i+x4UpcwKh3lky
 obVg==
X-Forwarded-Encrypted: i=1;
 AL+hErHBFgFfARmChgnu+xTpNDhX7fXsAk+u3Kh4hHEr3nbH9FgLkZUjAXXm+rpYeg9YT5WWQ7JIloH4YcA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Z2cbonKnwzWvNQ9tZ7mDdij17x8Sv/uOsCzxyv72L5QkJ5L2m
 HVH5eVJFk9QLbfBC+QnwU6gDNXlLQE4hTc8S9VsgLHJUZhjvmDpcQEdx3PF7Rs1zMPF3Fv7D3hk
 1s9MBluVUFgvGzcyCJackkoR9BBeWAS2+ACLnKzKJTmnMZ/zMqlP4hKoQyt1iKY1oYVY2DNQ=
X-Gm-Gg: AZFdTZeSip/LIC/1NfQ204Qb9zlFa89/kgouBgek5HqH2McausqVrxF6vv/EQh1uSpj
 GDWN3Rsq8+uB6UML8Bfvtsmt6tw3F0MpwutIlaHiqoBM656tvTny0VLSujv71n3xY+hnnUvWuhs
 fm6UJEKdtBo7Ya4qrBdZhWn497sRZcKnUsR+MTo3rd38pQNsoTcaSX8ORRHR6GlpI7uNovpoWwj
 d2p822UdVoW/hcA3Kt3cw89Kuo7hgzCRsf1XiCxRJzoOO6Ey77j3SwuORXdXWVi5EmyqZ5fQrHQ
 DMrOBehvuCq8KGfFbY/rJWGf7nAS5xUCXlMUaghE36fhFUAlBX0obi9z6vNgn5ehIqFOPQQW16O
 Vzl+MEEBbGSvBMMl6LFveQf6dWbUuuS4N4lHXuvfBWmbHVyS6lX/gOVbvGWC8eBWki+zOiFCyoE
 AkJ8FEWyrGYXR5yKWYcT4KXDo0OAn/c1aqFs4R
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id
 af79cd13be357-94a827d7769mr2032467585a.38.1796727995963; 
 Tue, 08 Dec 2026 03:06:35 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id
 af79cd13be357-94a827d7769mr2032462785a.38.1796727995477; 
 Tue, 08 Dec 2026 03:06:35 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:35 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:34 +0800
Subject: [PATCH v10 10/31] drm/msm/dp: add link_ready to manage link-level
 operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-10-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4145;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=PmRBMDU52NeTNuf8/IhQckkMEL4rnMC6iBgV3VvVQzo=;
 b=mJ4uDBSf1Vuu6Ye8CdAWNESx/zLnng0I8XrulzSKlw1e5dTuFZBY9va2z6PHsQuUc0+Hv5ywP
 G5S/pCRT8+LBnGQp+AikkVqaOmebKQqeP82LW73RhsGVrPA1jjRINXK
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1Jat+/exMmYt
 sdSnieP7Pzmw9jKkpUPtShueQcu+0h+AyC4+kX7mktp+qwYoDt/H+K435b6KT4CjJleTJZr8qyx
 t0heSfXHeah1usxcvVCs4arJ+dJKwwo=
X-Proofpoint-GUID: cwt3o48Wq9QIgvDKgq7hajCFTgN8rQyw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXz2tslnocz8Lx
 R2OMAIG5aGVnyS6/6ZBbcKXE5qNJOsMK4GtSrvo/AVGhzimAt/Mb3MSxnB/FLb4Xkkmrrq8mQb+
 BJZvV6owzilY6nxgHPlXEGYIUiaBLr8bCFZWlB7KjJFpxCc8HunFSp0iDZ0sy5MgZmYTGtNy1cy
 d0yZgU+qxIMvGMctzCS0CeExcq7yoqPI4En69wcsAt+mc8K6wHglnHFecC6G6ApT8qP8OyMWRiG
 96pKdtKZJO0xMFQaV+89W9DAZvBZ27/Q6lQpifja8l/EBdlo6BNqzT4UicRw0nUhXdZywyBC3V2
 y63V4/72a89oO4bVAV3Q3aIBvpr7DrP0bT58EGS9xEja28RMfs2Yjt9dotazyfV7Hop1LzZ9t7g
 ZEsgetNnou0UJzlfOkFKhv6GEQlzgQ2F+cNRx3aUPFvk+Q4t49bCS/LPTRg+0NnD5NPfXyeCE7T
 0gBk90FLbZB80038zjQ==
X-Proofpoint-ORIG-GUID: cwt3o48Wq9QIgvDKgq7hajCFTgN8rQyw
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e4bd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EJHzXNQmAnllz_DQdb0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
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

In MST mode, multiple streams share the same DP link. Track a link_ready
state so msm_dp_display_prepare_link() runs only once per link and
repeated calls are skipped.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 48 +++++++++++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 27811304be4b..e60927d26a75 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,15 +645,19 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	/* Serialized by modeset lock or mst_lock. */
+	if (msm_dp_display->link_ready)
+		return 0;
+
+	if (dp->link->sink_count == 0)
+		return -ENOTCONN;
+
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
 		return rc;
 	}
 
-	if (dp->link->sink_count == 0)
-		return -ENOTCONN;
-
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
@@ -662,11 +666,22 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			// TODO: schedule drm_connector_set_link_status_property()
-			return rc;
+			goto err_pm_put;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	if (rc)
+		goto err_pm_put;
+
+	msm_dp_display->link_ready = true;
+
+	return 0;
+
+err_pm_put:
+	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	return rc;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1504,14 +1519,16 @@ void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
-	if (rc)
-		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+	if (msm_dp_display->link_ready) {
+		rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
+		if (rc)
+			DRM_ERROR("DP display enable failed, rc=%d\n", rc);
 
-	rc = msm_dp_display_post_enable(msm_dp_display);
-	if (rc) {
-		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, msm_dp_panel);
+		rc = msm_dp_display_post_enable(msm_dp_display);
+		if (rc) {
+			DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
+			msm_dp_display_disable(dp, msm_dp_panel);
+		}
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
@@ -1570,6 +1587,11 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	if (!msm_dp_display->link_ready) {
+		drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
+		return;
+	}
+
 	if (msm_dp_display->active_stream_mask) {
 		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
 		return;
@@ -1588,6 +1610,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_exit(dp);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	msm_dp_display->link_ready = false;
 }
 
 void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index f6ebb3d409cf..b0b7570cb16c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -20,6 +20,7 @@ struct msm_dp {
 	bool audio_enabled;
 	u32 active_stream_mask;
 	bool mst_active;
+	bool link_ready;
 	unsigned int connector_type;
 	bool is_edp;
 

-- 
2.43.0

