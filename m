Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A230606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRj/gGeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlfjNNf5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 763C410E343;
	Wed, 30 Dec 2026 06:15:47 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C3FA10E3D6
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:27 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNb9ut3092219
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=; b=TRj/gGeEveQdaxf1
 292czyGjbF2enLKthn44QzPnMm6z2glgYVZlCF9q32+Bco3cDeSsA3x9yaM8eU/Y
 WylagGuCjj27Tz4XWsbqmGKzXzsrtoaQl21yeS/VMaCPn8gE0vwb4UP1i95B10cX
 DHtJ59Ydt60KOjkQ+BLEELGob017NTbvxbQjfFfG7ajro+Yrihcpyf6NbUCgfO6S
 y6Ey2Cob/5jbjo0VWH9o/qXgYXE+Zzamybuu0+swhY++f+/w/QCNjLNo1vuJTwqK
 7PSoOJqeq0UppbSESkTr+LfeIVkd1UTlVveAE0Qo+9cN17bRaKWiSHmi+pr1SpCQ
 NwSToQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh91r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bbf7ced1a2so4651067a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611325; x=1799216125;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
 b=WlfjNNf579RY4zrz86LaQxiaGnVgp61ztJEoi3e36Yv2XJZComKN+szPsFQL3BasTS
 35UZhSTbD2FZDXdVuVEyw1FiVDpm2gNbLbh/uP8abQpqZajzGBYDDuP9ULOhkt+Zwt9B
 7DqM1oPT0V3/qltsBy02SHfqLWj2fAKss3xFgL4+H/XgUjhgvqaZ4z6DFnCQ1GYFEwPy
 xUDqsKhQki6AY+4Gfg3Gg/kM524HOnayb3T8WcDsf78qNnq2aax84IZXup3lgQlJFJPi
 df/rWDZOzo7PyoKh8r/5oRGdtd2V+TLscecU9oiRNzpjcp2S4n6fMnybBL3bMmWAUUf9
 xELw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611325; x=1799216125;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
 b=pUPlsZA3Jcaa1LcxGyvsw56R1lAWL0/0zT4wRA9aVDkjfCtz93y8nSuewOyz/69cZl
 xUqg1yR58O4rgcRL3tpED17IsxvrJrESPU/7bn4kvNbrZpiUw0IrEOWUus1TV3/rtQ2A
 T5SnxVLT7ppLwZWNAwovxhFSkYxLGMSxvYRMDrYLk1Itb2MK7paMk8mSzVbn76ES0M/p
 eS9q8Z+B1PIGC/oBfx6bQPnVvikcvaTt56nvbpDIC1v7Nr5qPz2j0u1KW7/l1Pr+fHwN
 mciKmcSa4mmKct4bP4JMGy1X+Z81fPgY/equJUtNudBgPHdQKPvir7dudnb6UXip/odT
 eCug==
X-Forwarded-Encrypted: i=1;
 AL+hErHBeImLe3l0B3LHY8g2KmeFwgXO6dJezGAmJ9vrVPid2mQqqJPv7ah8QGR6BY7n5kxT1jeTa9WxJXw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHMM2xDgrl2/f1RC4ApHiYXc8DywrQZCx9YrsHQIvgPt/cNuGyW
 LccuNAooDy2lyYWe1ERy3HSGpviFIejZMOYmqg9snh+ZCx3MQT+bGpuipbmjY/JVX6NycEi1Ohp
 7Z/imdOMCqrwJjiLueLd2hWDCfcynT2UpkZvqDTzDRuod5ufBvywiLNB5NtrDR+tXNKMTXqI=
X-Gm-Gg: AZFdTZfCzAWtnn2CzseLepz29oTsUIEQAegBGKfqNBuBNHSrQy3284TkfxTuHJVGNSw
 JZZyiE8W+W8v61BeVOgmcOAfm+O2MIB+csen+/3nJwCh+cTFZa06WB6wZ1WM+9yL7VL52fkMCtA
 SmnXDi2or7Lpdc75KeACN25HTjtzU4n4qHt3y18jXdnzHQ1I6Zto0Cr0C+VJP3UI6sE90qs8MBq
 ni7enaNHKvHo+EfkuopZQAMWRBE37mqNibWwwRhLWENryuv9gV1yurRzo1sraV0altdcDQlWZeB
 mJp4euvAyn4w8jwBkzkJOwMnqmM8ZyBeM2OjlY8wItmg+g8PgqD75IpqTUWaXps2ehZemxuQAWW
 jFH9wEqPu5jDDU4WcdQzl+YYPaPqRVYsmSnTgbkYrJU0i79oDKl2iLOgr0UeKL9dCTPjivT6arJ
 E2GuZQNjmUOITOwpAgswg=
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id
 98e67ed59e1d1-3bbbb0e89bbmr18177017a91.9.1798611325336; 
 Tue, 29 Dec 2026 22:15:25 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id
 98e67ed59e1d1-3bbbb0e89bbmr18176974a91.9.1798611324807; 
 Tue, 29 Dec 2026 22:15:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:15:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:48 +0530
Subject: [PATCH v5 14/25] drm/msm/dcp: Route HFI display events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=3977;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O9FZqj4a84klm1g9S/m5t7TszQ5ZIdTW2uOqb5/RiYg=;
 b=OghWXFsqzVokJv6ULmdyYosBKXDzNxCz+Xw60amruzZPi6cTeR2RtMqSyUuZDXeS3qqKM4Jq4
 zVB40xfwDcBDljF/cFgCR9svsVX+3FKh8SFIXGV82dgOc9lkrukJhSi
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: XEIrUnUbAMc_dHKvuoDOk7hFnrpLz9Sv
X-Proofpoint-ORIG-GUID: XEIrUnUbAMc_dHKvuoDOk7hFnrpLz9Sv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyZliCNo4mHKr
 49J2KaFZZP9eT2GSAsRVDu1HxQxpVr7XaNX7Pkhh1bDB0svHzBz0eiBjxvOo7amgM5siuW6Cq0X
 9f8AYUGlJ/hfdQJ05D42KP4T+RaUd68=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a17e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qPt4B6ajvCSo5NWf_noA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX40dfPBEEqfLo
 84TCjw+1ynad+R4Iir2VAzg+BCpR4BZjX0fLGZSwqTTO0i0CXtT5N4zhlASLD1OTZWjw1D5/7V3
 uAPms80jK/CR5jZ87eIanIz9GBf/Kmc7LhpPwxEtblC6csb8yCPssYBNexKsN9pYM2aJ5uKO5kX
 cqiff2xGk9J125ekIVN6znpWgQjBP1GoHPzp2g0mbgjqdiEn8Bx+zfbriW75CXyFNBYyyyOG4M6
 D2plOYEXLC60weO2nL+98/NbEN8xuBn3ixLB1ggYSOmShuwPQcOz5eHCWURL4gNFMUN0vbrlc0d
 4OIn0zJUKYXgb6gXDTmAXPFvsE0hWn9EEgMpOWaM+sPevVnbFHOXiDF872282zY/vEUHc0A7hIY
 D4OSWceQ+uWBI/Ga+ZBYgXJdDz5UbjO/hzVKih4tCxNUetkK/BNUEkfxYqmO+a8DBv3YJ0iPior
 gyjR5Q32M0FcK8/jvOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024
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

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c     |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 49 ++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 55286ef2a8b1..527a73fb566a 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -708,6 +708,7 @@ static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
 	u32 session_id;
 	int ret;
 
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 	if (dcp_crtc_get_session(crtc, &session_id)) {
 		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
 						  HFI_MODE_DPMS_ON);
@@ -751,6 +752,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 
 	drm_crtc_vblank_off(crtc);
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index c33cb1e70828..9b976cfccffc 100644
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
@@ -287,19 +288,67 @@ static void dcp_hfi_mark_pipe_caps_received(struct dcp_hfi_caps_cache *cache,
 		complete(&cache->pipe_done);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame;
+	u32 sequence_id;
+	u64 timestamp_ns;
+
+	if (!pkt_info->payload_ptr ||
+	    pkt_info->payload_size < sizeof(*frame)) {
+		dev_warn_ratelimited(hfi->dev,
+				     "dropping malformed frame event cmd=0x%x size=%u\n",
+				     pkt_info->cmd, pkt_info->payload_size);
+		return;
+	}
+
+	frame = pkt_info->payload_ptr;
+	sequence_id = frame->bufferflip_index;
+	timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+		       frame->timestamp_lo;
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
+		const struct hfi_display_vsync_data *vsync;
+		u64 timestamp_ns;
+
+		if (!pkt_info->payload_ptr ||
+		    pkt_info->payload_size < sizeof(*vsync)) {
+			dev_warn_ratelimited(hfi->dev,
+					     "dropping malformed VSYNC payload size=%u\n",
+					     pkt_info->payload_size);
+			return true;
+		}
+
+		vsync = pkt_info->payload_ptr;
+		timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+			       vsync->timestamp_lo;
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

-- 
2.43.0

