Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C328606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyJ2sSTI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF55310E3C3;
	Wed, 30 Dec 2026 06:16:09 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2665310E3C3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:59 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU4rSuB736599
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=; b=gd2fpZ5UabO3FiRW
 5lj30K2FADLEog6lwD0S0VVYlmlLLM3FbgfMe8uEpyfOArtlrv7ehwS7/757zRcU
 mq/sb3/g+tvNgSTiz3dakO4ZsLsCCRv+X84wYFbmksBSD9OSiGFe1whW2pGKQrmo
 xNtdWuCu8HjsR2DUUtDhIZhukf4WHSLg9hOe1kRQhnkd7b7+JI3fufT+fA5tBCXk
 6wjT95zrIdce9he1Q86Qe2S8vcNihXPaGFPykFD/JMij2FT2jEiTUC7nczBDPFhB
 yO/zKodLMrwUXWk3x6HIxYqwCa/jo2TUZsB8vU45VNFDunghNuDjuUNKrNe65sgd
 cqjknQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7ux-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bc4d101c94so2778600a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611358; x=1799216158;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
 b=OyJ2sSTIBRDXC2WtNuyJG6WEIeBORawNtkj9dQu5OgvYvuT0c8qVHA/9KGqsvDYrWk
 59qDAcHNoYMzLRimftn27WPQ8d4e5dnmY0BzLSyKACRAQmvdlC5G44gECdvFSjpkdVTq
 FNBlM89rt789CFaQWbWSSg/niok4eCsKuYw2B+7B3v+0o253gHprj7NktmswC6dXCYGg
 yD9K4ORMVeib5lAyC4yqnY1woa16R9q0ExX7dvQ79A3r53eccvxugBsqHcPLWOE1AUXl
 RPQQr3qoPleX9vIOlRjNPigutV7wJ/OXj7PQoGyB65aM6kJecqdrV2/wdRv3GN3q7eF6
 HmTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611358; x=1799216158;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
 b=jrztWuJtEGHIHkTS8R6+pYw5o/XB9yJyX8BvMVQObLPTGHzLSdTaW5FEUdtgWn9QGu
 /DJNecTQ0F5A1sBmk4NRv9HCYbYf+rzUtTvv8/Gobal/1SwGGXSKP6TY9zDwEi5rJG12
 VHECTFXDJaxGPHk9oD3vAcROES7dNMyhK/fILfrYKm8X8pZeoxdO3UxYS3XXjaHEgR3h
 xExWOgYYsFan+l6OoilL7/fcr5EkTe57XJ8MmLdIV6UFwAu/Yax9zSQONe7IxuzxbEFo
 gE32K+IIVeZzAPzbg35vyTuwQf+PG4u7j+g6oAVxPklH99xAVEOFN4eTNjQ9LdlDnt33
 wOHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHosfqkMqoGVmjiMKru7im22iSLEgPWnt0nKiSRu4Cyi9aBXam5XnaH/DN6Iq0/q3Nce27Z+XJcg8M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfsgXQkijDiHop3oJt312tm8r1FT5ROTmucH+3OzS445zTTdfM
 nq/aur4u2piZeHk6wBjhIAB4i+lL/sqa7h/EFyRsVViXt8rRoisIzZjtp5MpQKQLcKZ6doHJMya
 PLH5vwoqMEICaKpJmNFRwzLj9u0fjPBtr19MmpKOCNHCYqVglEIWeGlwSPlIIn37B7ZCtoeo=
X-Gm-Gg: AZFdTZefWiBJJzZNNXDyM2fnzTU8eRNqLPHualqnieuaAYrJoWK3Z4XB5gijP5KJ+8+
 J17sx7Lc/s/vVlOEv4Q3LIB/TqCmCrCCk8JeKi4DpogaVqTI8EB2HHwQbue/LCWgGJRIozYTf/X
 WJYOd0swBohWGXJblRPXhaODGi7C0S7htvDHgepIfzbFuhYhtmppmKgU/tFYCmYXGKnT6LYZXqR
 7gfEWSJmbtqug/+bXuhpjb3/59irZ1aIGw/whXAPQe5NhEU0wFVn8CmUjeysS8v/BV50i7+8zOY
 RjMLhJES2opl+If9RSRlTa8XzEGPl3IHIFPX2xy4eTjyIMPqa0e7sQIKr71b4tJlpXkhe4qbaMj
 kX+dYkSwegr/imXq5TCcBGNmlQk9liCAW/tPrMP8qSiXyPNBRoFostEYQ/Ni75DQUsrTYjw1DL2
 hRGHul7PZesncI0gXbOLw=
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id
 98e67ed59e1d1-3bc5867ad81mr8971162a91.12.1798611357833; 
 Tue, 29 Dec 2026 22:15:57 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id
 98e67ed59e1d1-3bc5867ad81mr8971112a91.12.1798611357296; 
 Tue, 29 Dec 2026 22:15:57 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:15:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:51 +0530
Subject: [PATCH v5 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=4300;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=9rfSOKEgU75rJDhlA3Hby3m+G6O8sbFLSyTjSFCaG8c=;
 b=oS59BeThn7GdJ4Vk6dum1YKINauwIifIqUyRrr5+zJdLloP4F48FYOONyaAuIvlFcV8qDbWbB
 lAHT+9DJ4maAifTPJKThnQI+k8wC+NeqCfkDllI9GbD0wcDs7TDqItJ
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX22F2FfSGAcaE
 R8iwNRyOP5KdvZJF+vu0zINcoPG2LtqxfXCydU2DWPtcgjfofGp6D1FmY8bJ9No8J6Nz0Sf8y5D
 La4qM2L7VnbUO0X5HDCFprywNHMPM84=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a19e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=581yxh4kwjni02jZkRkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: O65yMxkC5L9pVbOCfLY-Pr7CIt_sFPvw
X-Proofpoint-ORIG-GUID: O65yMxkC5L9pVbOCfLY-Pr7CIt_sFPvw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5f7PRW84b1Y4
 c9mcUgAvwa8e+RsXNPFptiLJ0gao17NCU4USdR67H5EUZlTy07oWX2heTUTEE8imb1AAd2XyetO
 qGwqwrN6HUj+9sQa0gG22pAbHZSCiqgmjDi9/lnvOKQDhWEDobui9eUGCsnviezlgnRLPgufN5g
 0WVpKiQMoEW3IwLpflWE0FPWfhfEI1eh2mHnrgsw200fGR4qz74Z+m56JonRWWrKfDV16N748sQ
 AHo6hEglYv1XnolghPSYgu3v0+16YQWuXy+Rehxx71Q8+IHnWQSd7CNR8Dsm8uyilREbzrnGMQw
 UtJ3lYmikopnZQGFo2mj72LB7bBbD+kKuSPCMbgDwiaG4nJ/dSkoDn4sE7axFZp6AUUYskHkUp4
 1cBSy3FtnxK7OZwrcdn9DlgqiKn+WwtmfuJIA1MJXfhzbzVpa9nh8kkdiaIWiCF4TSOtLCMiS16
 WWfbIBWjLGURcrYZV7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024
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
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    |  9 +++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_plane.c   |  3 +++
 4 files changed, 58 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 527a73fb566a..8b1d92f6c2ad 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -153,6 +153,14 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	if (drm_atomic_crtc_needs_modeset(crtc->state)) {
+		ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -753,6 +761,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
+	dcp_crtc_clear_session(crtc);
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..62b9142e34f1 100644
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
@@ -19,3 +40,26 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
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
+		bool needs_dirtyfb;
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		mutex_lock(&bridge->dsi_lock);
+		needs_dirtyfb = bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+		mutex_unlock(&bridge->dsi_lock);
+		return needs_dirtyfb;
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 3ea641ad21c9..13e57cf0eebd 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -47,6 +47,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 
diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dcp/dcp_plane.c
index b9036209f66f..bf3a6719f019 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_plane.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c
@@ -835,6 +835,9 @@ static int dcp_plane_atomic_check(struct drm_plane *plane,
 		}
 	}
 
+	pstate->needs_dirtyfb = crtc_state->active &&
+		dcp_dpu_kms_needs_dirtyfb(dcp_kms, new_state->crtc);
+
 	return 0;
 }
 

-- 
2.43.0

