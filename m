Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7A7606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVV8fF13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmOuN2J7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13E9A10E25C;
	Wed, 30 Dec 2026 06:14:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50AA010E2BF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:32 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNc9Do2380554
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EJ5/bcD7XB9REaNdWO42qhdGqGQpIWqOzFTRIwy7ztc=; b=nVV8fF13Hd9nQJHy
 /0byYuvUS/JG9XeFO0fhuHzkcGRVlYhq2I6+wAxvuQrTR31/1eKCVZhNDYYzM1ia
 5ZWk2J/3lrds503HSuC1NTGh7l3SB+oLFUPOVPelOijEvN26quuho/wyD2mckUQT
 4S+DUrgDlXkpFdzsw+5P86DFrsI51FYBeMMAEmm1oB1E2lixXCqAh7lIYiyBa0VQ
 OIrlSwx0Z6PFJ53X6I90Qt2fq1saGmPymY4illH7FhyiED3vqGKZ090G0z0II1Tz
 3QeTZeKa7PQJ6+kSj/2f0mYTP7kbek87zkr1eQUa+2Vd7KasvfmDpYuvDvU2WUBh
 2mQejg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsmx4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:14:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bc73849f6fso2565740a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611271; x=1799216071;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EJ5/bcD7XB9REaNdWO42qhdGqGQpIWqOzFTRIwy7ztc=;
 b=EmOuN2J7O6/JcDxz1rVg1CU9jcW+Iz72MaaaJJ2REKGxYpTQAyrA7+xxObIu7H+Lhl
 Il/5k6dPArvv8P/S+XEm1vS574Vqqm9KNpXReeJskLEGS+Z2GFub8SuUgCJn3LqCdko9
 031i3EpShk9jn2PGiQ1vZf6Q4xK7B7PZssQNVARvszluQuceJWS24jyj6dmwnYMH3p8U
 UnZixyCj7RKEtwY6WqrxjrhAJFvbxJr7HA2++lI+W1nNNXscF7BR730gqISMPSb1OIY3
 AxvVExPZBFNJvkcmnXAysfYa5f+5yZ8NkgK6x5ByHOzwpjkfGuG0WNywy6WWoBrS2hPe
 Thbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611271; x=1799216071;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EJ5/bcD7XB9REaNdWO42qhdGqGQpIWqOzFTRIwy7ztc=;
 b=Lfht2Y+KIRyRHM3gwYLkxLrzR7C57Xq1Jg+MfPFtYMyoYRhG73Ooo8hKIzlU2zMZlz
 RV1DEYcGB2WqBAc209ww0eFSEx2bzPK2LZz2+WIcsTsWYrw+VCpHSDEzvANuaEP+62AF
 k4XCyq+QM2FVJ/SgY8StKtV2TLZAZw0GGuKOhUZhdumIbROdGelagX4m+MvMvVQzLXhS
 UycKZc11yxp9nIGl5/4Um0ANOsG9LCMnpewWkoulcpbUMZ83pn7Y16eb3H4iooTuqUHa
 U+w5DZA5lSkMqHHawkcWmYW1dsSF4XKpo2RQCcibtBJfHufTzPXJeOf5EBlH23Q7b3hL
 VkQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHcEOKgRcxnfIrvKye/IC0bTFYHQbYNq+GOigouBQxmN8Rt2ueSkZnOSCYTHec2+0hH/B9SQ9+96Ic=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAhLv3BBNYVPT1ji2EiudOpOSav2FkpYHYCwX236hdkHsQ1run
 yFs0uLzQ0IwxKrT/HwtCwmXs6Lu044TTg+5oZkFv/vobA4haLEdJxQi80WLIOA6cLYgwJhcsGBs
 R9LRMwrkeq0L2ML/W+L38Qm9AlLhUz++6/1ccPHM8TqkrZETMIbGofYeSbejnle9PB+hzL6A=
X-Gm-Gg: AZFdTZdt3fMYzHxmEi9WYnVV+wX3w/1PjOysio9U7yXh+ltm/4rM8xMQEtgUMwakFXk
 w0YV1SBQa7IkFiDIBLwSc+GLmoSvh1oiAO/MAV3IWp1zngu80bu7uofLwBo0w6h184yXUpp9bhK
 KHc+X/PnuDlxjbm6xYIzqJzLyojHGK3Z3fRzmwxRy4lIURsQYiVTvykVwcaAlEUbnIPYSg8qS3Q
 JtasVDw19ulmQX80AoSErqekJOzjev2nUEn4QlhEG7AVy1Nyhf7mux+SbSwPv9HBCmFXisY1Sta
 vP6zl8fV5E4aD/qVcG/g8mg8slZtNfFOc/lrx9aw4n7oLHV5/lelekYmHAMO9fsMIfbLN2pMfEU
 XdYX6qUjYY3Lsl3iakb9cI7tKprFbkisABQ/LH4F+JgsRrWCVPkeCIiqnPTlhE90zSaO3HlJh4l
 ke2on7rXlgouA5bHWhmLc=
X-Received: by 2002:a17:90b:5745:b0:3bc:2539:514f with SMTP id
 98e67ed59e1d1-3bc253957afmr13174459a91.49.1798611270837; 
 Tue, 29 Dec 2026 22:14:30 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3bc:2539:514f with SMTP id
 98e67ed59e1d1-3bc253957afmr13174427a91.49.1798611270228; 
 Tue, 29 Dec 2026 22:14:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.14.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:14:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:43 +0530
Subject: [PATCH v5 09/25] drm/msm/dcp: Handle asynchronous HFI responses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-9-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=14976;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=oM297WzVotbaqI/+zEvn9lIYZb9eNEdwpgBj5gf6P60=;
 b=yMQdrGJudFboqKIv/ciSZy3Y6jb1YKhWhUgWWRNJ7xbhrQM0SpCh6UlOe5DnQkrZNOwZf3WMk
 /CtwVYGTwtJCeBNVYCk2Z4o4nGQqqE9oWswQzYUZhmxRUsCGTbgOkqX
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7TWFdG0EiEps
 wDNH7R0jSQSyRjHtwoHO1SqDG1X3+1ZX5C+iRxSg+eNkp7pkvKBl4/FaV2vJMtSH0oIqc6Sy7uF
 p8Tay8EKOsU4YH/2/pos+w7SFAM3GY8=
X-Proofpoint-ORIG-GUID: i20tm0m21lHTo0hPHs38haDta97gNodb
X-Proofpoint-GUID: i20tm0m21lHTo0hPHs38haDta97gNodb
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34a147 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=fOaWbk2seOe7tqeyceUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX6TqfaYQqN79J
 Sc/hktPCdzxp/mLLnWACOIGDlwX0A75RdkqySzKMQzZStgyg5lql+aGWHBYU0RI7GuyVkegK5x3
 2SbesNlAYKWdW9SBM3kgyB1KTaSJQedVxlOKwNlwraYsNMZqNU9VEN4hWuGcKGifYUeEwxkiqzc
 ly9Y9lCU8s2seZomHHAdA0dMvc/f8uG3rjcQ2cDahx1SL0MvZxE3MwYQPTkWfIzrja79JHaFzDh
 K26JcNvPbGip+fjstvSCIapkVwe1jMkKM6MGN2F/Gy0fKnNwUXV2ku3G1S1/WeX+QM055Gjrkyi
 xF3pdnFNuOogs+88BfbF+wLoVZ+Xd5XjXK71xg7g00cHblhhrvQ5dfZhw/FGqzjZqyJAIDNvk4N
 +iiOm9phBcV+xLeqm/QhdiPIPil9Ygy5ZiG1B/ZZe3zrQ9hmwtpL5h+RAeQZgDjxUGFg4YX2NTU
 k0fFUEiXFUaCKt/82gw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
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

Handle HFI messages that are not synchronous command
completions. Capability discovery and resource voting produce
asynchronous responses that must not be mistaken for ordinary
command replies.

Dispatch display events, cache capability payloads, and defer
resource-vote processing while preserving the existing completion
path for synchronous commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_hfi.h      |  42 +++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 283 +++++++++++++++++++++++++++++++++
 2 files changed, 325 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi.h b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
index f660c8613705..46378e0aaa05 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
@@ -19,11 +19,24 @@
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
 
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_pack_unpack_common.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
+#include "hfi/hfi_commands_device.h"
+#include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_commands_panel.h"
+#include "hfi/hfi_commands_display_events.h"
 #include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_defs_display.h"
+#include "hfi/hfi_defs_device.h"
+#include "hfi/hfi_defs_panel.h"
+#include "hfi/hfi_properties_device.h"
+#include "hfi/hfi_properties_display.h"
+#include "hfi/hfi_properties_panel.h"
 
 struct dcp_drv;
 
@@ -35,9 +48,24 @@ struct dcp_drv;
 #define DCP_MAX_DISPLAYS	4
 #define DCP_HFI_CAPS_BUF_SIZE	4096
 
+#define DCP_HFI_RESOURCE_VOTE_BUF_SIZE	256
+
+/* Wire-format resource vote entry. */
+struct dcp_resource_vote_pair {
+	u32 key;
+	u64 value;
+};
+
+struct dcp_resource_vote_wire {
+	__le32 key;
+	__le64 value;
+} __packed;
+
 struct dcp_hfi_caps_cache {
 	struct completion device_done;
 	struct completion display_done;
+	struct completion pipe_done;
+	bool active;
 
 	u8 device_buf[DCP_HFI_CAPS_BUF_SIZE];
 	u32 device_len;
@@ -136,6 +164,20 @@ struct dcp_hfi {
 	atomic_t packet_id;
 	/* Blocks new work once transport teardown begins. */
 	atomic_t shutdown_in_progress;
+	struct work_struct resource_vote_work;
+	/* Protects resource_vote_buf, resource_vote_len, and callback state. */
+	spinlock_t resource_vote_lock;
+	u8 resource_vote_buf[DCP_HFI_RESOURCE_VOTE_BUF_SIZE];
+	u32 resource_vote_len;
+	void (*resource_vote_cb)(struct dcp_drv *drv,
+				 const struct dcp_resource_vote_pair *pairs,
+				 u32 count);
+	/* Protects capability payload buffers during event delivery. */
+	spinlock_t caps_lock;
+	/* Serializes capability transactions. */
+	struct mutex caps_cache_lock;
+	struct dcp_hfi_caps_cache *caps_cache;
+
 };
 
 int dcp_hfi_init(struct dcp_drv *drv, struct virtio_device *vdev,
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index 5f5e7ef4ece3..c33cb1e70828 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -9,6 +9,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/unaligned.h>
 #include <linux/slab.h>
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
@@ -21,9 +22,13 @@
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
+#include "hfi/hfi_commands_device.h"
 #include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_commands_display_events.h"
 #include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_defs_display.h"
 
+static void dcp_hfi_resource_vote_work(struct work_struct *work);
 static int dcp_hfi_prepost_resp_bufs(struct dcp_hfi *hfi);
 
 u32 dcp_hfi_next_packet_id(struct dcp_hfi *hfi)
@@ -233,6 +238,232 @@ void dcp_hfi_cmd_callback(struct virtqueue *vq)
 	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
 }
 
+static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
+				       struct dcp_hfi_caps_cache *cache,
+				       struct completion *done,
+				       u8 *dst, u32 *dst_len,
+				       const struct hfi_packet_info *pkt_info,
+				       const char *name)
+{
+	u32 n;
+
+	/* Ignore late or unsolicited capability events outside DEVICE_INIT. */
+	if (!cache || !cache->active)
+		return;
+
+	if (!pkt_info->payload_ptr || !pkt_info->payload_size) {
+		dev_dbg(hfi->dev, "%s: empty payload\n", name);
+		return;
+	}
+
+	if (pkt_info->payload_size > DCP_HFI_CAPS_BUF_SIZE) {
+		dev_warn(hfi->dev, "%s: payload too large: %u\n",
+			 name, pkt_info->payload_size);
+		return;
+	}
+
+	n = pkt_info->payload_size;
+	memcpy(dst, pkt_info->payload_ptr, n);
+	*dst_len = n;
+	if (done)
+		complete(done);
+	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
+}
+
+#define DCP_HFI_PIPE_CAPS_ALL	(BIT(6) - 1)
+
+static void dcp_hfi_mark_pipe_caps_received(struct dcp_hfi_caps_cache *cache,
+					    u32 bit)
+{
+	u32 old;
+
+	if (!cache || !cache->active)
+		return;
+
+	old = cache->pipe_caps_received;
+	cache->pipe_caps_received |= bit;
+	if (old != DCP_HFI_PIPE_CAPS_ALL &&
+	    cache->pipe_caps_received == DCP_HFI_PIPE_CAPS_ALL)
+		complete(&cache->pipe_done);
+}
+
+/* Route asynchronous events and capability packets before flag handling. */
+static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
+				   const struct hfi_packet_info *pkt_info)
+{
+	switch (pkt_info->cmd) {
+	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		return true;
+	}
+
+	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		return true;
+
+	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		return true;
+
+	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:
+		return true;
+
+	case HFI_COMMAND_DISPLAY_EVENT_PANEL_DEAD:
+		dev_err(hfi->dev,
+			"DCP: panel dead display %u\n",
+			pkt_info->id & 0xFFFF);
+		return true;
+
+	case HFI_COMMAND_DISPLAY_EVENT_HW_RECOVERY:
+		dev_err(hfi->dev,
+			"DCP: HW recovery display %u\n",
+			pkt_info->id & 0xFFFF);
+		return true;
+
+	case HFI_COMMAND_DEVICE_INIT_DEVICE_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache)
+			dcp_hfi_store_caps_payload(hfi, cache, &cache->device_done,
+						   cache->device_buf, &cache->device_len,
+						   pkt_info, "DEVICE_INIT_DEVICE_CAPS");
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_DISPLAY_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache)
+			dcp_hfi_store_caps_payload(hfi, cache, &cache->display_done,
+						   cache->display_buf, &cache->display_len,
+						   pkt_info, "DEVICE_INIT_DISPLAY_CAPS");
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_VIG_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache) {
+			dcp_hfi_store_caps_payload(hfi, cache, NULL, cache->vig_buf,
+						   &cache->vig_len,
+						   pkt_info, "VIG_CAPS");
+			dcp_hfi_mark_pipe_caps_received(cache, BIT(0));
+		}
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_DMA_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache) {
+			dcp_hfi_store_caps_payload(hfi, cache, NULL, cache->dma_buf,
+						   &cache->dma_len,
+						   pkt_info, "DMA_CAPS");
+			dcp_hfi_mark_pipe_caps_received(cache, BIT(1));
+		}
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_VIG_R1_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache) {
+			dcp_hfi_store_caps_payload(hfi, cache, NULL, cache->vig_r1_buf,
+						   &cache->vig_r1_len,
+						   pkt_info, "VIG_R1_CAPS");
+			dcp_hfi_mark_pipe_caps_received(cache, BIT(2));
+		}
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_DMA_R1_CAPS: {
+		struct dcp_hfi_caps_cache *cache;
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		cache = hfi->caps_cache;
+		if (cache) {
+			dcp_hfi_store_caps_payload(hfi, cache, NULL, cache->dma_r1_buf,
+						   &cache->dma_r1_len,
+						   pkt_info, "DMA_R1_CAPS");
+			dcp_hfi_mark_pipe_caps_received(cache, BIT(3));
+		}
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_COMMON_LAYER_CAPS: {
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		dcp_hfi_mark_pipe_caps_received(hfi->caps_cache, BIT(4));
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		dev_dbg(hfi->dev,
+			"COMMON_LAYER_CAPS: received (size=%u)\n",
+			pkt_info->payload_size);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_INIT_DISPLAY_WB_CAPS: {
+		unsigned long flags;
+
+		spin_lock_irqsave(&hfi->caps_lock, flags);
+		dcp_hfi_mark_pipe_caps_received(hfi->caps_cache, BIT(5));
+		spin_unlock_irqrestore(&hfi->caps_lock, flags);
+		dev_dbg(hfi->dev,
+			"DISPLAY_WB_CAPS: received (size=%u) — all pipe caps received\n",
+			pkt_info->payload_size);
+		return true;
+	}
+
+	case HFI_COMMAND_DEVICE_CALLBACK_RESOURCE_VOTE: {
+		unsigned long vote_flags;
+		u32 payload_size = pkt_info->payload_size;
+		bool valid = pkt_info->payload_ptr && payload_size &&
+			payload_size <= DCP_HFI_RESOURCE_VOTE_BUF_SIZE &&
+			payload_size % sizeof(struct dcp_resource_vote_wire) == 0;
+
+		if (!valid) {
+			dev_warn_ratelimited(hfi->dev,
+					     "dropping malformed RESOURCE_VOTE payload size=%u max=%u\n",
+					     payload_size, DCP_HFI_RESOURCE_VOTE_BUF_SIZE);
+			return true;
+		}
+
+		spin_lock_irqsave(&hfi->resource_vote_lock, vote_flags);
+		if (payload_size)
+			memcpy(hfi->resource_vote_buf, pkt_info->payload_ptr,
+			       payload_size);
+		hfi->resource_vote_len = payload_size;
+		spin_unlock_irqrestore(&hfi->resource_vote_lock, vote_flags);
+
+		if (payload_size && !atomic_read(&hfi->shutdown_in_progress))
+			schedule_work(&hfi->resource_vote_work);
+		return true;
+	}
+
+	default:
+		return false;
+	}
+}
+
 static void dcp_hfi_resp_work(struct work_struct *work)
 {
 	struct dcp_hfi *hfi = container_of(work, struct dcp_hfi, resp_work);
@@ -308,6 +539,8 @@ static void dcp_hfi_resp_work(struct work_struct *work)
 						"HFI error: cmd=0x%x pkt_id=%u\n",
 						pkt_info.cmd, pkt_info.packet_id);
 					dcp_hfi_complete_pending(hfi, &pkt_info, -EIO);
+				} else if (dcp_hfi_dispatch_event(hfi, &pkt_info)) {
+					/* Event dispatch runs before flag handling. */
 				} else if (pkt_info.flags & HFI_RX_FLAGS_SUCCESS) {
 					if (pkt_info.flags & HFI_RX_FLAGS_INFORMATION)
 						dev_dbg(hfi->dev,
@@ -355,6 +588,7 @@ void dcp_hfi_resp_callback(struct virtqueue *vq)
 	struct dcp_drv *drv = vq->vdev->priv;
 	struct dcp_hfi *hfi = drv ? drv->hfi : NULL;
 
+	/* Keep HFI response parsing and dispatch out of the VirtIO IRQ path. */
 	if (hfi && !atomic_read(&hfi->shutdown_in_progress))
 		schedule_work(&hfi->resp_work);
 }
@@ -661,6 +895,46 @@ int dcp_hfi_send_no_wait(struct dcp_hfi *hfi,
 			payload_type, payload, payload_size, HFI_TX_FLAGS_NONE);
 }
 
+static void dcp_hfi_resource_vote_work(struct work_struct *work)
+{
+	struct dcp_hfi *hfi = container_of(work, struct dcp_hfi,
+					     resource_vote_work);
+	u8 buf[DCP_HFI_RESOURCE_VOTE_BUF_SIZE];
+	struct dcp_resource_vote_pair pairs[DCP_HFI_RESOURCE_VOTE_BUF_SIZE /
+							 sizeof(struct dcp_resource_vote_wire)];
+	const struct dcp_resource_vote_wire *wire;
+	void (*vote_cb)(struct dcp_drv *drv,
+			const struct dcp_resource_vote_pair *pairs, u32 count);
+	u32 len, count, i;
+	unsigned long flags;
+
+	spin_lock_irqsave(&hfi->resource_vote_lock, flags);
+	len = hfi->resource_vote_len;
+	vote_cb = hfi->resource_vote_cb;
+	if (len && vote_cb) {
+		memcpy(buf, hfi->resource_vote_buf, len);
+		hfi->resource_vote_len = 0;
+	}
+	spin_unlock_irqrestore(&hfi->resource_vote_lock, flags);
+
+	if (!len || !vote_cb)
+		return;
+	if (len % sizeof(struct dcp_resource_vote_wire)) {
+		dev_warn_ratelimited(hfi->dev,
+				     "dropping malformed RESOURCE_VOTE size=%u\n", len);
+		return;
+	}
+
+	count = len / sizeof(struct dcp_resource_vote_wire);
+	wire = (const struct dcp_resource_vote_wire *)buf;
+	for (i = 0; i < count; i++) {
+		pairs[i].key = le32_to_cpu(wire[i].key);
+		pairs[i].value = get_unaligned_le64(&wire[i].value);
+	}
+
+	vote_cb(hfi->drv, pairs, count);
+}
+
 static void dcp_hfi_free_pool(struct dcp_hfi *hfi, struct dcp_hfi_buf *pool,
 			      u32 count)
 {
@@ -751,7 +1025,10 @@ int dcp_hfi_init(struct dcp_drv *drv,
 
 	spin_lock_init(&hfi->cmd_lock);
 	spin_lock_init(&hfi->pending_lock);
+	spin_lock_init(&hfi->resource_vote_lock);
 	spin_lock_init(&hfi->resp_drain_lock);
+	spin_lock_init(&hfi->caps_lock);
+	mutex_init(&hfi->caps_cache_lock);
 
 	atomic_set(&hfi->packet_id, 0);
 	atomic_set(&hfi->shutdown_in_progress, 0);
@@ -760,9 +1037,11 @@ int dcp_hfi_init(struct dcp_drv *drv,
 
 	xa_init(&hfi->pending_xa);
 
+	INIT_WORK(&hfi->resource_vote_work, dcp_hfi_resource_vote_work);
 	INIT_WORK(&hfi->resp_work, dcp_hfi_resp_work);
 	INIT_DELAYED_WORK(&hfi->resp_repost_work, dcp_hfi_resp_repost_work);
 	INIT_LIST_HEAD(&hfi->resp_repost_list);
+	hfi->resource_vote_len = 0;
 
 	hfi->cmd_pool = devm_kcalloc(hfi->dev, DCP_HFI_CMD_POOL_SIZE,
 				     sizeof(*hfi->cmd_pool), GFP_KERNEL);
@@ -811,6 +1090,7 @@ int dcp_hfi_init(struct dcp_drv *drv,
 err:
 	atomic_set(&hfi->shutdown_in_progress, 1);
 	cancel_work_sync(&hfi->resp_work);
+	cancel_work_sync(&hfi->resource_vote_work);
 	cancel_delayed_work_sync(&hfi->resp_repost_work);
 	while (virtqueue_detach_unused_buf(hfi->cmd_vq))
 		;
@@ -832,6 +1112,7 @@ void dcp_hfi_stop(struct dcp_hfi *hfi)
 	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
 
 	cancel_work_sync(&hfi->resp_work);
+	cancel_work_sync(&hfi->resource_vote_work);
 	cancel_delayed_work_sync(&hfi->resp_repost_work);
 	dcp_hfi_cancel_pending(hfi, -ENODEV);
 }
@@ -844,6 +1125,8 @@ void dcp_hfi_quiesce_queues(struct dcp_hfi *hfi)
 
 	/* virtio_synchronize_cbs() has stopped new callbacks before this point. */
 	cancel_work_sync(&hfi->resp_work);
+	cancel_work_sync(&hfi->resource_vote_work);
+	cancel_delayed_work_sync(&hfi->resp_repost_work);
 
 	spin_lock_irqsave(&hfi->resp_drain_lock, flags);
 	if (hfi->cmd_vq)

-- 
2.43.0

