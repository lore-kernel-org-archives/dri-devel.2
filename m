Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5094606A682
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRLDoTJj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpyI/57M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FA6310EFBF;
	Thu, 24 Dec 2026 06:00:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEED510EFBF
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:28 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SluI805206
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=; b=HRLDoTJjvXvzwUj8
 mnZlzJbn1ArFgGyoN0oiQVmua3AfXO+fRj3RVweB6yimK3NbCEEbAIs5DnvIEskQ
 n5cG08pYp8lUmOUjTi870Uei5oSJALIAzcAN/J5YT0CE7vxe4KUJiWugZD/yL3EQ
 Vsb8L2RxslX+Ynh/RYDjOQ5LJ2Si9N4mhmvxJ4cvFTkQfRA4Lq2/wPCIDeHihqAk
 Q7gnOfiCN+Q68PB2ohatmBweTt2MIP8PtimTDO0NVHMgH0rjIyt/SOtnhgpxdyYz
 9BPit4kzW+vdFoGp+75E6VHVtB8gJler9hky6bmN3bXj2rvCiTTf1LgDM0IdUTSM
 C8OSfw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbr14-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e1b177df04so1901628b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092027; x=1798696827;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=;
 b=SpyI/57MKPe99IONu1wpXoXXufMZOY4q6uzoH8xNyeBp/OKgDF7PDPrIgMqURFVJkn
 sVMDX7DjVnFEPPHhpTyreifOVfmvGDM1nsCnZMDt756SaC4kHHqjzTgTujocu4N+4foF
 RHpY+tL2H9FGiNpT/i96efrmO7rw+tziP0larcBDrshgsGERljnv61AMFL0+p2saquWt
 elwyZEUPXOBoS3Cp3+YqC91qFNvrxtWcxlOgJ/P8jMTlhstqfrJQgNF4xRlgzrxIVu3z
 x3UYRq6O7X9gQHY7Coi+W3ZExZQZaI+0MZKpkB2UutpmJaB/ZkA9z3gOjzsAEtXKF9rs
 L33A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092027; x=1798696827;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=;
 b=K1+VILKUB0C2L2i8CBanbl9/hQqxLPLZLt5exwvPLamtXFmGBgz0nGk8FV3pZNb+mW
 ZcbtLxkeW9iq+dIlE19fDzDXKoAWv9mSS/I2X8dlaySaf1TH+I3w84FuXFJ4tCSLHuaB
 JHsLb7IkYFgCPGmtEexs3ylFpeAEOaSHKXAiCAOYEH41H4Af1R/9maiUaJib6gpeIMjw
 kPm0fQPnrSWha0qGm5hYN3ZxiCrZqhABEX+FAYUfYFD9CNs/+uXXRRMVCMQnqAohq/bH
 JX1pyyIzHb0ixBqttyJnSHkXx2F1ID39PJPFL3NS2w17dkY+n8ooXx4HBMbGQTXAKwFo
 GLug==
X-Forwarded-Encrypted: i=1;
 AL+hErEmN8G2uykapQ4S7nD+45B7w/LvcT1sxK9w8awy7eAizOWq+J5ofdG3F/qmWga5HKGIHv1RSV9Z3gE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhGivyZHjDg0YR3FMJiTnyaoGdoxTaVw65SilxTjwKO+qyGGpy
 tjjM9tVtqklYe1i9DQHKblTeJlrZNWCKiKIRKPvdE5gIoLePM5/GR7qOpUu3t1XuHdCJfVd7zME
 Z8WbxPV3Nok/q+wQk93rYq44scCsXFtEwE2Xtu9xdz9ZUbwDf9rUtxJzESN1FQ0CeZ7L+3EQ=
X-Gm-Gg: AZFdTZccUjwnecbk+wHuzZNo05mM/mE+f3tZUSCThW5vmvhuY3F4yE1t58kL17cozOx
 Vaf1i8NWLPfRkZnHC4j7F2kK0iWNkSWmpLkbLm7iNkV7AQfUCm0ShXlPlVk1Ry2IkxXdRZ7aPgt
 g3t7bO6QWEiIoUN5/hqrxPu2GVFwWgc58f6V6TgnF8hz2DX44ovFOTOGW9m/GTRVy/kk0a/71IP
 3oC31IQ1wz0P5n1rIjJO+FfWJGEnyUizpfaLUilTlnM+s/tEHOIr2jLMbe4TbNM06lQ72N7eS0g
 E5/v5sddcD73iNlRC6QD7JPD52OOHqhE4Y0RkUlEz5zhY/oIE57zGjQtgj8MVEhJPoP+IYF+uUv
 jkOTso4/Q2DXt5ScAdShghIZ5ydHDz5rew0uv/2nU+qAksGoTzJCU8xgpzltliJMZOJD75ekl7A
 uyf+WXo02JljLCdK2snIY=
X-Received: by 2002:a05:6a00:a244:b0:8e0:196e:9cbd with SMTP id
 d2e1a72fcca58-8f274d9e0cbmr5937584b3a.9.1798092026534; 
 Wed, 23 Dec 2026 22:00:26 -0800 (PST)
X-Received: by 2002:a05:6a00:a244:b0:8e0:196e:9cbd with SMTP id
 d2e1a72fcca58-8f274d9e0cbmr5937531b3a.9.1798092025814; 
 Wed, 23 Dec 2026 22:00:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:00:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:17 +0530
Subject: [PATCH v4 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-17-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=4750;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=3vrjms+4MdL6jOVOMUZML8gWO3XZ8D4F2Bzgtdl+p6c=;
 b=qfBO3cBiVrvRf9qwjSI3zKpqLM/7FcGRQXVNjGmsOXyeMdJz+njStz9DronR6JdGGUVWQtPVd
 BEsZe6UeSeVA01ipNFJjn0obYc47VtdBh5N1ImbZqjujV0dyaqW9y5c
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/7rQPgBj9MWU
 1ARZkncMPsUp5PMnkaeZBrPXXJwzXekZWIfYyjSUyZ/6mVsK+jTxHB3HD7nmM/MC1Vmz7NQv9BK
 DUC72lI4vFG8CThjEAqS87wtlP2s94Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX5bkN2dAVNd0L
 dmpllU/ojtQqi/2OUFST3mnCmmIHELSN9SL/0pyCXfgHI67/l4sDF0jE7gphdzmY6SbpKIuWdNu
 RUIkPvnzNTLw96uoHjkrkHVjp2dJVZ0jRV9SFEeVwR5EI553X+HtMoVaUls+gp0vTFOB2+7JCsu
 K/sSLmESNQdgtQx3Pkhw3SYHs3PzVeHwU53Wu7J1GY4J4GnySsZ3NPYCCIcFa/ZBfuthAPW/k94
 QNHeqiOkwAaKP9luG2njSCmb/eqRdTImZLN11wPmv7YbNzH1aC7iSOPkuM4vaC/q+aw9QzPwoEO
 0irIibnl8vNqeeVE6hbZ3zvU90qzmyF6eWWQeEk8NNGsrMtQhtBVQd79Ic+FyPKQsNCzQWBqsJI
 wGImDyXDQliJgcHW5bszS5UbbUHYumYg54Z5sqHGER0sCsV78ds3WeAKkmIF+GB+M3ZkK3Z/FSW
 xejXERMd7+CDwxI7JfQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb4fb cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=_pBgebsfWxT5-yjw7VoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: g57FzujcAlHjYhyR_zp94PkJc0hO-Tw0
X-Proofpoint-GUID: g57FzujcAlHjYhyR_zp94PkJc0hO-Tw0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connect the DCP DSI host and panel bridge to the DCP KMS
pipeline. Without bridge integration, DRM cannot create display
sessions, attach connectors, or run the bridge enable and disable
sequence for atomic commits.

Set up and tear down the bridge and CRTC relationship, pass panel
configuration through KMS, and connect bridge-backed display operations
to the DCP HFI commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    | 21 ++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 40 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 3 files changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 8a03dca28037..07536e0cc428 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -24,6 +24,7 @@
 #include "dcp_drv.h"
 #include "dcp_hfi.h"
 #include "dcp_dpu_kms.h"
+#include "dcp_plane_state.h"
 
 #include "hfi/hfi_defs_display.h"
 #include "hfi/hfi_properties_display.h"
@@ -149,6 +150,12 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+	if (ret) {
+		cstate->hfi_error = ret;
+		return;
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -564,6 +571,9 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 		drm_atomic_get_new_crtc_state(state, crtc);
 	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc_state);
 	u32 mixer_count;
+	struct drm_plane *plane;
+	const struct drm_plane_state *pstate;
+	bool needs_dirtyfb;
 	int ret;
 
 	drm_dbg_atomic(crtc->dev, "CRTC%u: atomic_check enable=%d active=%d mode=%s\n",
@@ -573,6 +583,8 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 	if (!crtc_state->enable || !crtc_state->active)
 		return 0;
 
+	needs_dirtyfb = dcp_dpu_kms_needs_dirtyfb(dcp_kms, crtc);
+
 	mixer_count = cstate->topology_mixer_count;
 	if (mixer_count < 1 || mixer_count > DCP_MAX_MIXERS) {
 		drm_dbg_atomic(crtc->dev,
@@ -595,6 +607,15 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 	}
 
 	dcp_crtc_aggregate_bw(crtc_state, true);
+	drm_atomic_crtc_state_for_each_plane_state(plane, pstate, crtc_state) {
+		struct dcp_plane_state *dcp_pstate;
+
+		if (!pstate->visible)
+			continue;
+
+		dcp_pstate = to_dcp_plane_state((struct drm_plane_state *)pstate);
+		dcp_pstate->needs_dirtyfb = needs_dirtyfb;
+	}
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..61a4d8565359 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -7,6 +7,27 @@
 #include <drm/drm_crtc.h>
 
 #include "dcp_dpu_kms.h"
+#include "dcp_dsi_bridge.h"
+
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge)
+			continue;
+		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return dcp_dsi_bridge_prepare_session(bridge,
+						      &crtc->state->adjusted_mode);
+	}
+
+	return -ENODEV;
+}
 
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id)
@@ -19,3 +40,22 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
 	return NULL;
 }
+
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 528a90e71537..8d50039c5f67 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -45,6 +45,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 

-- 
2.43.0

