Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FC8606A680
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goWxJoir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B50FF10F021;
	Thu, 24 Dec 2026 06:00:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8F7110EE58
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:55 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5Sp1e3860528
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=; b=pkb1P9QSz74JnkB5
 IV+CBzUOvgZ5IHaUsAURaf8hfv6yakZ3VoE9Yr7r5yeUC7ewK4hWzqnHmdEVmFm3
 JjjIakLr5AvjAItZbG+J+cAmYR06MOhC8xa3BPU97qhZJiclZ5FUGRIT07an/xwC
 Esd898BZavJh2wUZaGCT55f2k/aULfKEH6lQK+3zwCOOBpuk6doJSA3VqjQtlKcV
 DUjP7WwAkIKBTt9dTAlmwYccrnqlqQ09GFZDsuFlihDTTYaYluwVOlw+EMymmspH
 54BcCWcT0DlTHzV+kxIF2ael9HJm3Cle60QQbsbFPjV7QI0+0xij4QlhieGk7Ckq
 UcBfFg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hffv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8f245ba4efdso1375333b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091994; x=1798696794;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
 b=goWxJoirz0L8jIbUEbrPRMRgsg9LhnWcejnepzqF0J5JUXDokjCp25mSJVqorsn+zA
 bMC1rkhN7KLpco2VP5RbYiiQrq03klKFiBluAEMyLu3YEpRMMZLtGpi39x49vE5IH30R
 I5G9rMp8kSIFAzP1UKY4ArXh0EkN4hi61NLgSbh2luuW8eeYnLgjdZyaWwfMtuCC7RSv
 11XBjhv59z4z7jXRvIcOTVpHPfpem3ahGbpHps5Pj9xB4+m1z7wqcPIdfwDqP0c4BNre
 F2UOAyMXz7IAwmcoDotLk3Al2cktcd33rF5kJauXmkJDzWw0Vbi4ZSvEyNMx3ijnGybE
 iO0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091994; x=1798696794;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
 b=wklGRGX0rjlnuTxk3VyJGApHv4LxDI5rNWNt01Xh+6MLLfeT4IHjgbPBZ84lmuE4pu
 oeARzxFhpF5SJhAYvtXnkh7M1A34wc9JM8xt69yZV2UH0wGyhVHNpB5XvQRnGTZP/V2u
 oB47Q9TlRcxxCAAyIxUkIzeStuhkXX9Zf7xKipBTZDMJBHLJfOLOSJ6M9vmV5T5zak1U
 OC+MT9gVMbuUj50AeA5tDh9c1PMU5CbzpRY2SwHF6C1fk9/XNS1AfSPESdrlmlL8f1Ei
 2UuzzX8bFzrJ0EerZARXXvVK42eaWgK8BqahcYVzW/ED3oGVNQcZoU28VNp1ion2732E
 v8vw==
X-Forwarded-Encrypted: i=1;
 AL+hErFsDbGzeMXSHcr9+SMQNXV8UBtV1yWliGakTyYUHiiChUEbSByJyu6+7fY97mQeLX8A4aMZdYs8XH8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHuzD0G7f+T33yPE/3z5zpbJ4E3ONmPsiVPimLjBuIHutsmISJ
 7/OmitFZ510vzEhyIyp6M32zYuP2XtCmcj1mZa5039CZHM27xbwOs1WimXx3yQ4xBzZX3r0sc2s
 Qi1rfrfDhty9dBWLS0xjlIJ8jrPaqXOrXevm8o8zpL4QXOI+uUilh/CNbpwsxMo5AHE/S3Kg=
X-Gm-Gg: AZFdTZdS/JJvEH+Ox2CsLapRIzDTY8Y7qzpLJ1xKNkhy1ETKZp2gMEm55290BUVCHfR
 nTPQkP1Y3Ey1QJaXDpqyZF9zkGPkO78RgigR9QCN8eEdEOw5HYDfi+JNo5g6b8rukMa12W8yMQi
 0SqEJC+Ekk8f2MTMI6YuFTOyK8pQ2Gk/yUE84HYthIqaVBWUlG6exxnV+nXUAHXp1RFYR5vGjWb
 Fs4ixSYGfmw7AVbkOD/73XJkuGV+1SbP4/ioQCBodvyoIsHKV1H0TLJT74DnRDqWrgyCaNe69up
 P92bn0WrIUuUg54PTqPpjPKVetN4mJkOT1sf15pEPOFBo5x+VRFnxKlOg8GLJpYtsMDPiskcv1t
 l4dHtrB5YSR8ZAyWB+2um8p2AGwNUr/rrDyv0T/3/PBFj0uNGrOBZOicnz8Dn+vfKecRcYx0Xob
 jFnUbLQC0d9+amhEAOnLE=
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id
 d2e1a72fcca58-8f274e224a2mr6198176b3a.50.1798091993638; 
 Wed, 23 Dec 2026 21:59:53 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id
 d2e1a72fcca58-8f274e224a2mr6198127b3a.50.1798091993138; 
 Wed, 23 Dec 2026 21:59:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:59:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:14 +0530
Subject: [PATCH v4 14/25] drm/msm/dcp: Route HFI display events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=3125;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=qs2rmaNvH655UI6gF3Ri2Sgb2R6IOZfAmg7n+9sJqAo=;
 b=vWU7DUl0bEa2Yw3RSPnsnXR6bwzryYiogbQ+/G34J9v5+qLJAFCdrS8ZOyUTwn9DjbVXj2jMV
 VyVoqElM1M8BeOHXikCtRjRhE1zB1j17DRKNy5NShpXKNEQP3cT+JVN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzPLGb6szFBos
 6JH4u0uuv3knuoYPSl91F4KB6NVX1KTZ1GQQzQA2E7tg1C0g9MFKH0FZ5u8+c+sKiFiGayOD3zS
 kHZlUdRJOD01Ypq+jSqDlr/G24K4HDdcbeTkV+EKEwhcNkug1eaieqPo8jD3Qhi6HvDpKlbdlvy
 DiNvFa6UJy51nhPovAwd8akcyzU0WpDO4ZqDFpyH7dInfA9kahMrdDeS4nMjC/k/uEa8TufW/CH
 aF25LfZrpqBqkW5paEGu4vBTVsGJ4SowECNTaUmwL7B9GkOy2B8O7smo3V3BM0W5FwjjGNjNKY3
 6CMueb5QQncWHMNb747rpP/6lhOfEcKRYqn8PYvQXsz1A/TyzeELYaOMCdYMHQ9u/++XNFRX/Mk
 oHWFdHd3Gz2BYFcRT7l0sw0/vraV/+8DiBiUCjQZPhLGLepQPBRKuKxC/602g6XXFWAI5r28niQ
 RBq3S5JASP1vh5emjjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX1DbvNclR+RIq
 fIUze9bXjr4t8JPbyZKQBrHvFQ+DZCQjDcvwde1pbb6o1DYZNo5E3awc20wTpGU35B+UtWUVbZH
 4AJ/JXfQcoOj4O5slJMXsqn1uVn4c6k=
X-Proofpoint-GUID: 0oYp4EHzJoj4t2RIWHXisjknFx7j1d_8
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb4da cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=toYrUcbckEjHTJYCA90A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 0oYp4EHzJoj4t2RIWHXisjknFx7j1d_8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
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

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 42 ++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index 75261de74b20..506c7d792dda 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -19,6 +19,7 @@
 #include "dcp_hfi.h"
 #include "dcp_hfi_priv.h"
 #include "dcp_drv.h"
+#include "dcp_crtc.h"
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
@@ -260,19 +261,57 @@ static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
 	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame = NULL;
+	u32 sequence_id = 0;
+	u64 timestamp_ns = 0;
+
+	if (pkt_info->payload_ptr &&
+	    pkt_info->payload_size >= sizeof(*frame)) {
+		frame = pkt_info->payload_ptr;
+		sequence_id = frame->bufferflip_index;
+		timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+			       frame->timestamp_lo;
+	}
+	if (scan_start)
+		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
+						 pkt_info->id & 0xFFFF,
+						 sequence_id, timestamp_ns);
+	else
+		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
+						    pkt_info->id & 0xFFFF,
+						    sequence_id, timestamp_ns);
+}
+
 /* Route asynchronous events and capability packets before flag handling. */
 static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
 				   const struct hfi_packet_info *pkt_info)
 {
 	switch (pkt_info->cmd) {
 	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		const struct hfi_display_vsync_data *vsync = NULL;
+		u64 timestamp_ns = 0;
+
+		if (pkt_info->payload_ptr &&
+		    pkt_info->payload_size >= sizeof(*vsync)) {
+			vsync = pkt_info->payload_ptr;
+			timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+				       vsync->timestamp_lo;
+		}
+		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
+				       timestamp_ns);
 		return true;
 	}
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, false);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:
@@ -960,6 +999,9 @@ int dcp_hfi_init(struct dcp_drv *drv,
 	struct dcp_hfi *hfi;
 	int i, ret;
 
+	if (!dma_dev)
+		return -ENODEV;
+
 	hfi = devm_kzalloc(&vdev->dev, sizeof(*hfi), GFP_KERNEL);
 	if (!hfi)
 		return -ENOMEM;

-- 
2.43.0

