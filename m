Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB74606A689
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7xowo8t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfE4952N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CA1A10E33E;
	Wed, 30 Dec 2026 06:14:55 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 464F610E288
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:43 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU4rStd736599
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 w3pa1/DcJiIgropAKCYGScsdoScGICWnAVZdC5jmsY0=; b=Y7xowo8tyCtEdIRN
 PubfG93Znzyis99Co3EQ9+OQs/6l8y3viinSOr6fta6ImQP9oaHY0yLNrG2LXKw7
 s/3qRGcerDhjA5YYIN3YeJIW5gz8yu9QDJwicZe3AnTRpE8pwnKmrMJ80nYJaM4Q
 +v6YSSEtcI4XymaHvg9tspAJgyhU50fedS8eQhvnLlSQHtch5s5koXyRZ6stn3Kt
 WxWKkDs/7726TPrT2ujQlEuKCcj3cOGvL8WGmDnCJS3fZzs8RrAuNvEJ2WfnfNtk
 R45Nc/AmggG2GQJHBZLOGmyAbkI+9Y0ZH8hYZhh7tUQQ8zqIGTXR2eGrdH5V2QKc
 mHaOMA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7nn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bba327a527so9451718a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611282; x=1799216082;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w3pa1/DcJiIgropAKCYGScsdoScGICWnAVZdC5jmsY0=;
 b=EfE4952NIk9tSxNW0u0M+f6GkkrdhzVXK7EVNa0gnDqhuhmyNPEJ6uwTkHuLU+GPs3
 6CNtX9rzXntyRM0Mc6hxE0MiasXyxryEDz1Dru4F0mTRl8gaa/ol8wOGNh4/VeV96iYF
 08EaTyIy+X2HYYdmJ5v2RGTPIdkFVM+BPouHGqbqGT7dpyaSB79bByHnvW50G3ODEPVD
 +mN8bTNl7w1P5vVfPF5ZGeJnTRp7eVxVQBW3g82su4Zf5rqCezA+rmuNAS3cdwkCvfVH
 0crD5oy2jwdt4yjTFs3BilLWdJs0t/bHNIp7vfcPVVpdWrA+eRpF4lTWOkvb1IBbgOVG
 kEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611282; x=1799216082;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w3pa1/DcJiIgropAKCYGScsdoScGICWnAVZdC5jmsY0=;
 b=1wYo3lTiU263aLuUSW0xlqUjHX+XNAtHqBm1w2c1Lyw46Zsc0PdWRpPQU3/WzEPY7g
 DnxmwMYNH5JMn6Hcb9IoQljmFYEnKIBsjFv14f8ieVgzjXUgiJvASoxGP3/tY98xmauK
 on0tJN2/KWZZaSugb+6eH18Jn3udzxAM32PTe9kKiXDNLsN5sD0SMLiTp3f9mlub2ZCH
 09ZoTTi58PtOrab2uFkjItG4nCuD0nTiuUZQ0Md+5TdFV6G98CvXSxwdv36S/zb9c0MP
 d2HQ0S7gKgjQVg7K/5MPeiLkuYogNz7qLaQ0n4LKOl/bhPSJaXG9I5LDWh2OSsXQJjJ/
 JCsA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZZI+bjEftw8GO410CbJbebC+suQlDOE1Uf8LLtxEwf7KvBRF9TbeZYZk9PcEvTl2CS2u8PpAWivk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6CzJhN64Ah7DxvHVi/7Ox31EDbojkE39IlDr07soVbxVy8cmK
 5gFiIAZQ35Bwxqwn4Nq08pFl465tdkRLusoeSG4p5uSFSPYRfpGnR4RAFipv+j7VpU+AMK+SW09
 DoKINbguF77KZV4rfRdp/vNrmwtYsmCJR9uNsu8lwLJFeOX8abAniT1TNHomHbIUwe7E3bfk=
X-Gm-Gg: AZFdTZcQfrviv4RilU6vROqMUMzaqYMqo+9gnA5rK/CbsVKbXfFo0ALe18eFrbdCUzn
 Tddw/AiYYtuVwuctVlRS7gKNItV0u4szVnbJ6NIXqAgIXL2ZRuPRLBu/wU2LsW3SEIT5ISrtp6g
 ZA0tmx1XsAzr3/hDj2V7cFmy3FY7SXPL/ih9YyQu8yyHWh9hwtErFEO6bBEvXj6qGXaL1z/sock
 MLLHZ2HrjkDTyVDophFbvNOFQ+pcclpIeKvexxPT02ExfUWk9b2uJO55gbyYHBnXqE7z8S840CB
 AqrDzMvZ5fvqiWdVv0wKw4dLm8XAj/YQLOhiPeejiOQj8quC67SWY+cHJihKPOhPHzbHm3FFgsg
 86zcYPX4XLIRwFwF4t19xwQtrQZqBtJiMMoHcCK05JYHm3u3QYaFsrv74rBHOrkRi/mhhTmBiwE
 +DicS2wNMdQMB9B86/gqs=
X-Received: by 2002:a17:90b:1a8b:b0:3b8:ba8a:f10b with SMTP id
 98e67ed59e1d1-3bbbaf8de92mr19906616a91.1.1798611281742; 
 Tue, 29 Dec 2026 22:14:41 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b8:ba8a:f10b with SMTP id
 98e67ed59e1d1-3bbbaf8de92mr19906574a91.1.1798611281111; 
 Tue, 29 Dec 2026 22:14:41 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.14.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:14:40 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:44 +0530
Subject: [PATCH v5 10/25] drm/msm/dcp: Add generic HFI display commands
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-10-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=22421;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=xzAitYh3+dufpGdJGXRW/XhWhySOC7hPSYQ4zVDJAEM=;
 b=YpGw0S08eGwgX8IAGaowx+NMxDMpBUY9PeUlG+zVnMG3bLZGzDux5II9FGs2iNZofgQirqGQC
 LT2c+i+WIWRCPnql6fdeVWYfSGmRu8qQjSyvg9R9LgToTPykjOcXBX9
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX97G2gFgdLe3E
 PCdIkDD9P+vm6q7wLDsHU9B+ng+t7A8bd/WpV5A97nhzNgc/lp00uYkIX9ozTyeaf/crt/BSnOZ
 eVbCFY3IwDE1VYMi/JDxYH0YmVGI4/E=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a152 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=oJ8ha1lwhs3LBIFi_34A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 5btqg9HqFSMQsDtv4c4gcGxblfNyim-L
X-Proofpoint-ORIG-GUID: 5btqg9HqFSMQsDtv4c4gcGxblfNyim-L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX2WanUtj7c3TJ
 tFkcd93ohAEg/fbH+u5OTc4jymH/fUVOjwCttEcGs+bair9AkPRlJu7pUMTjzAnWTZdt9WY0osO
 tsdS15O99M7gfxA5PWGBjsSkE7NGvfdpmR0dzBcZdBZxtATx5r5fXwNZsmK1t7NAUQpL85hlm7F
 rLU73oFuV63NwEMtxczY8Y1JNljuyCMNqH3hSw6d+OwxaTV/HFutqkctce4bvfcdORtF2AVOFwI
 ODxfgjcjXO9Hstpgapb/Pn7ovuJCQob9HVNs/7K95aOzSAjKpK2POS72aKXXyamXHbAfZiM2S5h
 cwY4tn49BKfO+2zg/dJMTg+hYvBAkUCUjLTVksuxBiZykkoY3sajVYBnD//u2oc/dOAOv2xWuN2
 OvT6Sv9vtpKNjiUri/trJPRhge8T/k3NpG2ilZLoS38mMyhUkzBo4SdHjVZEgeBkp0HgH99fYmN
 0VGjNEKeCsvq+QchaEg==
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

Translate DRM display state into HFI commands for the firmware-owned
DCP pipeline. Since Linux cannot program the display hardware directly,
KMS operations need command helpers for resources, CRTCs, planes,
bandwidth, and frame sequencing.

Implement generic display command helpers and encode capability,
resource, layer, mixer, bandwidth, frame-trigger, and scan-sequence
state into HFI properties.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile              |   4 +
 drivers/gpu/drm/msm/dcp/dcp_hfi.h         |  29 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c    | 178 +++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c |  60 ++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c     | 348 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c   |  44 ++++
 6 files changed, 663 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index d4b233c17031..4a6101395987 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -75,6 +75,10 @@ msm-display-$(CONFIG_DRM_MSM_MDP5) += \
 
 msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_core.o \
+	dcp/dcp_hfi_crtc.o \
+	dcp/dcp_hfi_encoder.o \
+	dcp/dcp_hfi_kms.o \
+	dcp/dcp_hfi_plane.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi.h b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
index 46378e0aaa05..be3818d2f67f 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
@@ -211,4 +211,33 @@ int dcp_hfi_send_no_wait_atomic_flags(struct dcp_hfi *hfi, u32 cmd,
 				      enum hfi_cmd_buff_type cmd_type, u32 object_id,
 				      enum hfi_packet_payload_type payload_type,
 				      void *payload, u32 payload_size, u32 tx_flags);
+int dcp_hfi_display_event_register(struct dcp_hfi *hfi, u32 session_id,
+				   enum hfi_display_event_id event_id);
+int dcp_hfi_display_event_deregister(struct dcp_hfi *hfi, u32 session_id,
+				     enum hfi_display_event_id event_id);
+int dcp_hfi_display_event_register_async(struct dcp_hfi *hfi, u32 session_id,
+					 enum hfi_display_event_id event_id);
+int dcp_hfi_display_event_deregister_async(struct dcp_hfi *hfi,
+					   u32 session_id,
+					   enum hfi_display_event_id event_id);
+int dcp_hfi_crtc_set_resource(struct dcp_hfi *hfi, u32 session_id,
+			      u32 lm_idx, u32 width, u32 height);
+int dcp_hfi_crtc_set_dest_roi(struct dcp_hfi *hfi, u32 session_id,
+			      u32 x, u32 y, u32 width, u32 height);
+int dcp_hfi_crtc_set_scan_sequence_id(struct dcp_hfi *hfi, u32 session_id,
+				      u32 seq_id);
+int dcp_hfi_crtc_set_power_mode(struct dcp_hfi *hfi, u32 session_id,
+				enum hfi_display_power_mode mode);
+int dcp_hfi_crtc_set_bw(struct dcp_hfi *hfi, u32 session_id,
+			u64 dram_ib, u64 dram_ab, u64 llcc_ib,
+			u64 llcc_ab, u64 core_clk);
+int dcp_hfi_submit_prop_pkt(struct dcp_hfi *hfi, const void *pkt,
+			    size_t pkt_size);
+int dcp_hfi_plane_disable(struct dcp_hfi *hfi, u32 session_id, u32 pipe_idx);
+int dcp_hfi_display_commit(struct dcp_hfi *hfi, u32 session_id);
+int dcp_hfi_send_device_init(struct dcp_hfi *hfi);
+int dcp_hfi_get_capabilities(struct dcp_hfi *hfi, struct dcp_caps *caps);
+int dcp_hfi_set_display_property(struct dcp_hfi *hfi, u32 session_id,
+				 u32 prop_id, u32 value);
+
 #endif /* __DCP_HFI_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c
new file mode 100644
index 000000000000..1feb872926b8
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c
@@ -0,0 +1,178 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * HFI commands for display events and CRTC properties.
+ */
+
+#include <linux/device.h>
+
+#include "dcp_hfi_priv.h"
+#include "dcp_hfi.h"
+#include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_defs_display.h"
+#include "hfi/hfi_properties_display.h"
+
+int dcp_hfi_display_event_register(struct dcp_hfi *hfi, u32 session_id,
+				   enum hfi_display_event_id event_id)
+{
+	int ret = dcp_hfi_send_sync(hfi,
+				      HFI_COMMAND_DISPLAY_EVENT_REGISTER,
+				      HFI_CMD_BUFF_DISPLAY, session_id,
+				      HFI_PAYLOAD_U32,
+				      &event_id, sizeof(event_id),
+				      HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				      HFI_TX_FLAGS_NON_DISCARDABLE,
+				      NULL, 0,
+				      DCP_HFI_TIMEOUT_DISPLAY_MS);
+	return ret;
+}
+
+int dcp_hfi_display_event_deregister(struct dcp_hfi *hfi, u32 session_id,
+				     enum hfi_display_event_id event_id)
+{
+	int ret = dcp_hfi_send_sync(hfi,
+				      HFI_COMMAND_DISPLAY_EVENT_DEREGISTER,
+				      HFI_CMD_BUFF_DISPLAY, session_id,
+				      HFI_PAYLOAD_U32,
+				      &event_id, sizeof(event_id),
+				      HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				      HFI_TX_FLAGS_NON_DISCARDABLE,
+				      NULL, 0,
+				      DCP_HFI_TIMEOUT_DISPLAY_MS);
+	return ret;
+}
+
+int dcp_hfi_display_event_register_async(struct dcp_hfi *hfi,
+					 u32 session_id,
+					 enum hfi_display_event_id event_id)
+{
+	return dcp_hfi_send_no_wait_atomic_flags(hfi,
+			HFI_COMMAND_DISPLAY_EVENT_REGISTER,
+			HFI_CMD_BUFF_DISPLAY, session_id, HFI_PAYLOAD_U32,
+			&event_id, sizeof(event_id), HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_display_event_deregister_async(struct dcp_hfi *hfi,
+					   u32 session_id,
+					   enum hfi_display_event_id event_id)
+{
+	return dcp_hfi_send_no_wait_atomic_flags(hfi,
+			HFI_COMMAND_DISPLAY_EVENT_DEREGISTER,
+			HFI_CMD_BUFF_DISPLAY, session_id, HFI_PAYLOAD_U32,
+			&event_id, sizeof(event_id), HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_crtc_set_resource(struct dcp_hfi *hfi, u32 session_id,
+			      u32 lm_idx, u32 width, u32 height)
+{
+	struct hfi_resource_cfg resource = {
+		.res_type = HFI_RESOURCE_LM,
+		.resource_idx = lm_idx,
+		.width = width,
+		.height = height,
+		.reserved = 0,
+	};
+	u32 payload[7];
+
+	payload[0] = 1;
+	HFI_PACK(&payload[1], HFI_PROPERTY_DISPLAY_SET_RESOURCE_DATA,
+		 resource.res_type, resource.resource_idx, resource.width,
+		 resource.height, resource.reserved);
+
+	return dcp_hfi_send_no_wait_flags(hfi,
+				       HFI_COMMAND_DISPLAY_SET_PROPERTY,
+				       HFI_CMD_BUFF_DISPLAY,
+				       session_id,
+				       HFI_PAYLOAD_U32_ARRAY,
+				       payload, sizeof(payload),
+				       HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_crtc_set_dest_roi(struct dcp_hfi *hfi, u32 session_id,
+			      u32 x, u32 y, u32 width, u32 height)
+{
+	u32 payload[9];
+
+	payload[0] = 1;
+	HFI_PACK(&payload[1], HFI_PROPERTY_DISPLAY_DEST_ROI,
+		 session_id, PANEL_ROI, 1, x, y, width, height);
+
+	return dcp_hfi_send_no_wait_flags(hfi,
+				       HFI_COMMAND_DISPLAY_SET_PROPERTY,
+				       HFI_CMD_BUFF_DISPLAY, session_id,
+				       HFI_PAYLOAD_U32_ARRAY, payload,
+				       sizeof(payload), HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_crtc_set_scan_sequence_id(struct dcp_hfi *hfi, u32 session_id,
+				      u32 seq_id)
+{
+	u32 payload[3];
+
+	payload[0] = 1;
+	payload[1] = HFI_PACK_KEY(HFI_PROPERTY_DISPLAY_SCAN_SEQUENCE_ID, 0, 1);
+	payload[2] = seq_id;
+
+	return dcp_hfi_send_no_wait_flags(hfi,
+					   HFI_COMMAND_DISPLAY_SET_PROPERTY,
+					   HFI_CMD_BUFF_DISPLAY,
+					   session_id,
+					   HFI_PAYLOAD_U32_ARRAY,
+					   payload, sizeof(payload),
+					   HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_crtc_set_power_mode(struct dcp_hfi *hfi, u32 session_id,
+				enum hfi_display_power_mode mode)
+{
+	u32 payload[3];
+
+	payload[0] = 1;
+	payload[1] = HFI_PACK_KEY(HFI_PROPERTY_DISPLAY_POWER_MODE, 0, 1);
+	payload[2] = (u32)mode;
+
+	return dcp_hfi_send_no_wait_flags(hfi,
+					   HFI_COMMAND_DISPLAY_SET_PROPERTY,
+					   HFI_CMD_BUFF_DISPLAY,
+					   session_id,
+					   HFI_PAYLOAD_U32_ARRAY,
+					   payload, sizeof(payload),
+					   HFI_TX_FLAGS_NON_DISCARDABLE);
+}
+
+int dcp_hfi_crtc_set_bw(struct dcp_hfi *hfi, u32 session_id,
+			u64 dram_ib, u64 dram_ab,
+			u64 llcc_ib, u64 llcc_ab,
+			u64 core_clk)
+{
+	u32 payload[16];
+	u32 *p = payload;
+
+	*p++ = 5;
+
+#define PACK_U64_PROP(prop_id, val) \
+	do { \
+		typeof(val) __val = (val); \
+		*p++ = HFI_PACK_KEY((prop_id), 0, 2); \
+		*p++ = lower_32_bits(__val); \
+		*p++ = upper_32_bits(__val); \
+	} while (0)
+
+	PACK_U64_PROP(HFI_PROPERTY_DISPLAY_DRAM_IB,  dram_ib);
+	PACK_U64_PROP(HFI_PROPERTY_DISPLAY_DRAM_AB,  dram_ab);
+	PACK_U64_PROP(HFI_PROPERTY_DISPLAY_LLCC_IB,  llcc_ib);
+	PACK_U64_PROP(HFI_PROPERTY_DISPLAY_LLCC_AB,  llcc_ab);
+	PACK_U64_PROP(HFI_PROPERTY_DISPLAY_CORE_CLK, core_clk);
+
+#undef PACK_U64_PROP
+
+	return dcp_hfi_send_no_wait(hfi,
+				      HFI_COMMAND_DISPLAY_SET_PROPERTY,
+				      HFI_CMD_BUFF_DISPLAY,
+				      session_id,
+				      HFI_PAYLOAD_U32_ARRAY,
+				      payload,
+				      (u32)((p - payload) * sizeof(u32)));
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c
new file mode 100644
index 000000000000..bb75f69b4f3e
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c
@@ -0,0 +1,60 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * HFI commands for display commits and encoder properties.
+ */
+
+#include <linux/device.h>
+
+#include "dcp_hfi_priv.h"
+#include "dcp_hfi.h"
+#include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_properties_display.h"
+#include "hfi/hfi_packet.h"
+
+int dcp_hfi_display_commit(struct dcp_hfi *hfi, u32 session_id)
+{
+	u32 commit_flag = HFI_COMMIT;
+	int ret;
+
+	ret = dcp_hfi_send_no_wait(hfi,
+				   HFI_COMMAND_DISPLAY_FRAME_TRIGGER,
+				   HFI_CMD_BUFF_DISPLAY,
+				   session_id,
+				   HFI_PAYLOAD_U32,
+				   &commit_flag, sizeof(commit_flag));
+	if (ret)
+		dev_err(hfi->dev,
+			"HFI FRAME_TRIGGER(COMMIT) submission failed: %d\n", ret);
+
+	return ret;
+}
+
+int dcp_hfi_set_display_property(struct dcp_hfi *hfi, u32 session_id,
+				 u32 prop_id, u32 value)
+{
+	u32 payload[3];
+	int ret;
+
+	payload[0] = 1;
+	payload[1] = HFI_PACK_KEY(prop_id, 0, 1);
+	payload[2] = value;
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DISPLAY_SET_PROPERTY,
+				HFI_CMD_BUFF_DISPLAY,
+				session_id,
+				HFI_PAYLOAD_U32_ARRAY,
+				payload, sizeof(payload),
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_DISPLAY_MS);
+	if (ret)
+		dev_err(hfi->dev,
+			"HFI SET_PROPERTY prop=0x%x failed: %d\n",
+			prop_id, ret);
+
+	return ret;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c
new file mode 100644
index 000000000000..2b1926c86e7b
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c
@@ -0,0 +1,348 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * HFI commands for device initialization, capability parsing, and resource setup.
+ */
+
+#include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "dcp_hfi.h"
+#include "dcp_hfi_priv.h"
+#include "hfi/hfi_commands_device.h"
+#include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_pack_unpack_common.h"
+#include "hfi/hfi_properties_device.h"
+#include "hfi/hfi_utils.h"
+
+static int dcp_hfi_caps_cache_start(struct dcp_hfi *hfi)
+{
+	struct dcp_hfi_caps_cache *cache;
+	unsigned long flags;
+
+	cache = kvzalloc_obj(*cache, GFP_KERNEL);
+	if (!cache)
+		return -ENOMEM;
+
+	init_completion(&cache->device_done);
+	init_completion(&cache->display_done);
+	init_completion(&cache->pipe_done);
+	cache->active = true;
+
+	spin_lock_irqsave(&hfi->caps_lock, flags);
+	hfi->caps_cache = cache;
+	spin_unlock_irqrestore(&hfi->caps_lock, flags);
+
+	return 0;
+}
+
+static void dcp_hfi_caps_cache_stop(struct dcp_hfi *hfi)
+{
+	struct dcp_hfi_caps_cache *cache;
+	unsigned long flags;
+
+	spin_lock_irqsave(&hfi->caps_lock, flags);
+	cache = hfi->caps_cache;
+	if (cache) {
+		cache->active = false;
+		hfi->caps_cache = NULL;
+	}
+	spin_unlock_irqrestore(&hfi->caps_lock, flags);
+
+	kvfree(cache);
+}
+
+int dcp_hfi_send_device_init(struct dcp_hfi *hfi)
+{
+	int ret;
+
+	mutex_lock(&hfi->caps_cache_lock);
+	ret = dcp_hfi_caps_cache_start(hfi);
+	if (ret) {
+		mutex_unlock(&hfi->caps_cache_lock);
+		return ret;
+	}
+
+	/* Payload and flags follow the HFI device-command definition. */
+	dev_dbg(hfi->dev,
+		"HFI DEVICE_INIT cmd=0x%x flags=0x%x timeout=%ums\n",
+		HFI_COMMAND_DEVICE_INIT,
+		HFI_TX_FLAGS_RESPONSE_REQUIRED | HFI_TX_FLAGS_NON_DISCARDABLE,
+		DCP_HFI_TIMEOUT_INIT_MS);
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DEVICE_INIT,
+				HFI_CMD_BUFF_DEVICE, 0,
+				HFI_PAYLOAD_NONE, NULL, 0,
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_INIT_MS);
+	if (ret) {
+		dev_err(hfi->dev, "HFI DEVICE_INIT failed: %d\n", ret);
+		dcp_hfi_caps_cache_stop(hfi);
+	} else {
+		dev_dbg(hfi->dev, "HFI DEVICE_INIT succeeded\n");
+	}
+
+	mutex_unlock(&hfi->caps_cache_lock);
+	return ret;
+}
+
+static void dcp_hfi_add_pipe_id(u32 *ids, u32 *num_ids, u32 id)
+{
+	u32 i;
+
+	for (i = 0; i < *num_ids; i++)
+		if (ids[i] == id)
+			return;
+
+	if (*num_ids < DCP_MAX_SSPP_COUNT)
+		ids[(*num_ids)++] = id;
+}
+
+static int dcp_hfi_parse_init_caps_kv(struct dcp_caps *caps,
+				      u32 prop_key,
+				      const u32 *payload,
+				      u32 max_words)
+{
+	u32 prop_id = HFI_PROP_ID(prop_key);
+	u32 count, i;
+
+	if (!payload || !max_words)
+		return -EINVAL;
+
+	switch (prop_id) {
+	case HFI_PROPERTY_DEVICE_INIT_DCP_HW_VERSION:
+		caps->dcp_hw_rev = payload[0];
+		return 1;
+	case HFI_PROPERTY_DEVICE_INIT_MDSS_HW_VERSION:
+		caps->hw_rev = payload[0];
+		return 1;
+	case HFI_PROPERTY_DEVICE_INIT_DCP_FW_VERSION:
+		caps->fw_rev = payload[0];
+		return 1;
+	case HFI_PROPERTY_DEVICE_INIT_VIG_INDICES:
+	case HFI_PROPERTY_DEVICE_INIT_DMA_INDICES:
+		count = min_t(u32, payload[0], max_words - 1);
+		for (i = 0; i < count; i++) {
+			u32 idx = payload[1 + i];
+
+			if (prop_id == HFI_PROPERTY_DEVICE_INIT_VIG_INDICES) {
+				if (DCP_REC_ID(idx) == 0)
+					dcp_hfi_add_pipe_id(caps->vig_pipe_ids,
+							    &caps->num_vig_pipes, idx);
+				else
+					dcp_hfi_add_pipe_id(caps->vig_r1_indices,
+							    &caps->virt_vig_count, idx);
+			} else {
+				if (DCP_REC_ID(idx) == 0)
+					dcp_hfi_add_pipe_id(caps->dma_pipe_ids,
+							    &caps->num_dma_pipes, idx);
+				else
+					dcp_hfi_add_pipe_id(caps->dma_r1_indices,
+							    &caps->virt_dma_count, idx);
+			}
+		}
+		return count + 1;
+	case HFI_PROPERTY_DEVICE_INIT_MAX_DISPLAY_COUNT:
+		caps->num_displays = payload[0];
+		return 1;
+	case HFI_PROPERTY_DEVICE_INIT_DSI_INDICES:
+		count = min_t(u32, payload[0], DCP_MAX_BLOCKS);
+		count = min_t(u32, count, max_words - 1);
+		caps->dsi_count = count;
+		for (i = 0; i < count; i++)
+			caps->dsi_indices[i] = payload[1 + i];
+		return count + 1;
+	case HFI_PROPERTY_DEVICE_INIT_MAX_DSI_RESOLUTION: {
+		u32 w = (payload[0] >> 16) & 0xFFFF;
+		u32 h = payload[0] & 0xFFFF;
+
+		if (w > caps->max_width)
+			caps->max_width = w;
+		if (h > caps->max_height)
+			caps->max_height = h;
+		return 1;
+	}
+	default:
+		/* An unsized unknown property cannot be skipped safely. */
+		return HFI_PROP_SZ(prop_key) ?: -EINVAL;
+	}
+}
+
+static void dcp_hfi_log_pipe_ids(struct device *dev, const char *label,
+				 const u32 *ids, u32 count)
+{
+	char buf[128] = { 0 };
+	int pos = 0;
+	u32 i;
+
+	for (i = 0; i < count && pos < (int)sizeof(buf) - 8; i++)
+		pos += scnprintf(buf + pos, sizeof(buf) - pos,
+				  "%s0x%x", i ? "," : "", ids[i]);
+
+	dev_dbg(dev, "%s: count=%u ids=[%s]\n", label, count, buf);
+}
+
+static int dcp_hfi_parse_kv_buf(struct dcp_hfi *hfi, struct dcp_caps *caps,
+				const u8 *buf, u32 buf_len)
+{
+	struct hfi_util_kv_parser kv_parser;
+	u32 prop_key, *prop_payload, max_words, last_read;
+	int consumed, ret;
+
+	ret = hfi_util_kv_parser_init(&kv_parser, buf_len, (u32 *)buf);
+	if (ret) {
+		dev_err(hfi->dev, "KV parser init failed: %d\n", ret);
+		return ret;
+	}
+
+	last_read = 0;
+	ret = hfi_util_kv_parser_get_next(&kv_parser, last_read,
+					  &prop_key, &prop_payload, &max_words);
+	while (!ret && prop_key) {
+		consumed = dcp_hfi_parse_init_caps_kv(caps, prop_key,
+						      prop_payload, max_words);
+		if (consumed < 0)
+			return consumed;
+		last_read = HFI_PROP_SZ(prop_key) ?: consumed;
+		if (!last_read || last_read > max_words)
+			return -EINVAL;
+		ret = hfi_util_kv_parser_get_next(&kv_parser, last_read,
+						  &prop_key, &prop_payload,
+						  &max_words);
+	}
+	return ret;
+}
+
+int dcp_hfi_get_capabilities(struct dcp_hfi *hfi, struct dcp_caps *caps)
+{
+	struct dcp_hfi_caps_cache *cache;
+	unsigned long flags;
+	u32 received;
+	bool pipe_caps_timeout;
+	int ret = 0, opt_ret;
+
+	memset(caps, 0, sizeof(*caps));
+
+	mutex_lock(&hfi->caps_cache_lock);
+	cache = hfi->caps_cache;
+	if (!cache) {
+		ret = -ENODATA;
+		goto out_unlock;
+	}
+
+	if (!wait_for_completion_timeout(&cache->device_done,
+					 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS))) {
+		dev_err(hfi->dev,
+			"DEVICE_INIT_DEVICE_CAPS timeout after %ums\n",
+			DCP_HFI_TIMEOUT_CAPS_MS);
+		ret = -ETIMEDOUT;
+		goto out_free_cache;
+	}
+
+	if (!wait_for_completion_timeout(&cache->display_done,
+					 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS)))
+		dev_warn(hfi->dev,
+			 "DEVICE_INIT_DISPLAY_CAPS not received\n");
+
+	pipe_caps_timeout = !wait_for_completion_timeout(&cache->pipe_done,
+						 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS));
+
+	/*
+	 * Stop event-side updates before parsing the cached buffers. The event
+	 * handler uses caps_lock for both the active check and payload copy.
+	 */
+	spin_lock_irqsave(&hfi->caps_lock, flags);
+	received = cache->pipe_caps_received;
+	cache->active = false;
+	if (!cache->device_len)
+		ret = -ENODATA;
+	spin_unlock_irqrestore(&hfi->caps_lock, flags);
+	if (pipe_caps_timeout)
+		dev_warn(hfi->dev,
+			 "pipe capability events timed out (received=0x%x)\n",
+			 received);
+	if (ret) {
+		dev_err(hfi->dev, "DEVICE_INIT_DEVICE_CAPS: empty payload\n");
+		goto out_free_cache;
+	}
+
+	ret = dcp_hfi_parse_kv_buf(hfi, caps, cache->device_buf,
+				   cache->device_len);
+	if (ret)
+		goto out_free_cache;
+
+	if (cache->display_len > 0)
+		dcp_hfi_parse_kv_buf(hfi, caps, cache->display_buf,
+				     cache->display_len);
+	if (cache->vig_len > 0) {
+		opt_ret = dcp_hfi_parse_kv_buf(hfi, caps, cache->vig_buf,
+					       cache->vig_len);
+		if (!opt_ret)
+			dcp_hfi_log_pipe_ids(hfi->dev, "VIG_CAPS",
+					     caps->vig_pipe_ids,
+					     caps->num_vig_pipes);
+	}
+
+	if (cache->dma_len > 0) {
+		opt_ret = dcp_hfi_parse_kv_buf(hfi, caps, cache->dma_buf,
+					       cache->dma_len);
+		if (!opt_ret)
+			dcp_hfi_log_pipe_ids(hfi->dev, "DMA_CAPS",
+					     caps->dma_pipe_ids,
+					     caps->num_dma_pipes);
+	}
+
+	if (cache->vig_r1_len > 0) {
+		opt_ret = dcp_hfi_parse_kv_buf(hfi, caps, cache->vig_r1_buf,
+					       cache->vig_r1_len);
+		if (!opt_ret)
+			dcp_hfi_log_pipe_ids(hfi->dev, "VIG_R1_CAPS",
+					     caps->vig_r1_indices,
+					     caps->virt_vig_count);
+	}
+
+	if (cache->dma_r1_len > 0) {
+		opt_ret = dcp_hfi_parse_kv_buf(hfi, caps, cache->dma_r1_buf,
+					       cache->dma_r1_len);
+		if (!opt_ret)
+			dcp_hfi_log_pipe_ids(hfi->dev, "DMA_R1_CAPS",
+					     caps->dma_r1_indices,
+					     caps->virt_dma_count);
+	}
+	caps->max_planes = caps->num_vig_pipes + caps->num_dma_pipes;
+	if (!caps->num_displays) {
+		dev_err(hfi->dev, "invalid DCP caps: zero display count\n");
+		ret = -EINVAL;
+		goto out_free_cache;
+	}
+
+	if (!caps->max_width || !caps->max_height) {
+		dev_err(hfi->dev, "invalid DCP caps: max resolution %ux%u\n",
+			caps->max_width, caps->max_height);
+		ret = -EINVAL;
+		goto out_free_cache;
+	}
+
+	if (!caps->max_planes) {
+		dev_err(hfi->dev, "invalid DCP caps: no scanout pipes\n");
+		ret = -EINVAL;
+		goto out_free_cache;
+	}
+
+	dev_dbg(hfi->dev,
+		"DCP caps: fw=0x%x hw=0x%x dcp=0x%x disp=%u max=%ux%u vig=%u dma=%u\n",
+		caps->fw_rev, caps->hw_rev, caps->dcp_hw_rev,
+		caps->num_displays, caps->max_width, caps->max_height,
+		caps->num_vig_pipes, caps->num_dma_pipes);
+
+out_free_cache:
+	dcp_hfi_caps_cache_stop(hfi);
+out_unlock:
+	mutex_unlock(&hfi->caps_cache_lock);
+	return ret;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c
new file mode 100644
index 000000000000..87848a17d544
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * HFI commands for plane properties and layer detach.
+ */
+
+#include <linux/device.h>
+
+#include "dcp_hfi.h"
+#include "dcp_hfi_priv.h"
+
+int dcp_hfi_submit_prop_pkt(struct dcp_hfi *hfi,
+			    const void *pkt, size_t pkt_size)
+{
+	struct dcp_hfi_buf *buf;
+
+	if (!hfi || !pkt || !pkt_size)
+		return -EINVAL;
+
+	buf = dcp_hfi_buf_alloc(hfi);
+	if (!buf) {
+		dev_err(hfi->dev, "HFI prop pkt: TX buffer pool exhausted\n");
+		return -ENOMEM;
+	}
+
+	if (pkt_size > DCP_HFI_BUF_SIZE) {
+		dev_err(hfi->dev, "HFI prop pkt too large: %zu > %d\n",
+			pkt_size, DCP_HFI_BUF_SIZE);
+		dcp_hfi_buf_free(hfi, buf);
+		return -EINVAL;
+	}
+
+	memcpy(buf->data, pkt, pkt_size);
+
+	return dcp_hfi_send_cmd_async(hfi, buf, pkt_size, NULL);
+}
+
+int dcp_hfi_plane_disable(struct dcp_hfi *hfi, u32 session_id, u32 pipe_idx)
+{
+	return dcp_hfi_set_display_property(hfi, session_id,
+					    HFI_PROPERTY_DISPLAY_DETACH_LAYER,
+					    pipe_idx);
+}

-- 
2.43.0

