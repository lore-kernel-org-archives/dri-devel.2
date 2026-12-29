Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAD5606A696
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HthFVXA9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtwkYTBh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E63810F773;
	Tue, 29 Dec 2026 15:50:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10FC710F786
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:50 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTFVKZA1333934
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=; b=HthFVXA9b5Dhfy+B
 DU90OmqsC7vE8mi6L7MyDz7VfZMCAIjsB/43NmAWoB2uqYS7NLs7FQ+mx2rho2Lv
 N1cmAhSUAKJI7rS6PmXLC7M86pbg8mNDcrVSgVlScCdyAy6/beYaCzSTiW+rXyJp
 sky2AlF5t3qf/06gPy6z8S62QGIfT+5VF3rnJ/MF8sVdiu/lxQTiZYpbWrzRQN+R
 qViNfzPKWJyyV0za1lxA9BTZy8+sOIYnWLnjU7QLbj2e8b0eb7DgPBfPL/D2F7vX
 UWZF8YNquknt1tq6UMwwDc2ARm+W6LnmJklv1uNT5YIanxKIiWJFdzy6GtY5RZPb
 U89e8w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3khn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:49 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e273be9b1aso5624049b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798559389; x=1799164189;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
 b=MtwkYTBhoKYEo0EUAllTMRhTs/37DElYyswVs3D32okXKKU/0yikNQzYBjx0LhFW3P
 1+J2aryTciVAtkPTNERHCWm6LYmimJpbD2fIQgIOusQz1ETvPgQBGZ4V2msrhv2AhRFW
 vMbPocejUe5+h5iAT4RNqTKi8yx5mWwPoMRjjizhjoOq7MwlZLshIIhpQyDCpvldHYoa
 HbfmeUjEvqPIGUhCoCdH1SbYVjPPzkOMi5LypvAtwDkx61JhXvQ2tjBpklR6mkgrsCo+
 xu5/s0LFWHqztnadXtOw8pxHrUse3OokOEWtS1k0T6w/WU3W8dco+0EzXPgMkedI1jnt
 D0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559389; x=1799164189;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
 b=BPS+1kilQFI+kzQP5XnuUPGanPQuGg7ah7pd0u/Oc3IXuW58qTbY7GstCnXnRXgqiB
 cK1Q9CkD+W/seSjX/ncBbh71VlZuZa5rmsBAfKm55a+tV+mGPYiEgRJ1njSHTorEw55M
 VF/5xB/QT07LGOC7AEYZs8YoUMQ7c3voECK9WpkfCKl0ojJb5mS7wL5Xy4SuKKZzE3wr
 xbndlH5pBfKxLqcBuEedQnZ3VS5KTFNFofVYiFGA9unLDQcy/XyGHsh7Ezw05g+Fy+c+
 2tPXxdWXKuzn+Bj3tL7EP7AgFguBHPra3+aUg3QaAN4yF2j3Tt0KsWXiAQ7BwnTh9Yz0
 QUkg==
X-Forwarded-Encrypted: i=1;
 AL+hErFFgpmpW/FymVxnd036jcz9lKAym4llhFQxnUsJyP5rKb/nYaLK9Hkah9NEGHLVTYAVYFTmrCAyHGE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfA/YH5lFqPdg+XQEf6go1zlQxIuN2Z75P7yC5UHm2vDF2SFiN
 V444H6CSTQsib3ut4X1/BnDClPnIHc2Tyr9R1jQIR6cAWRfs8Y87FHrUEGxu/Rr4CoaeFkzKy60
 7D+7NIgID3oqcThhhUG6AmLQXN5isDs9XMpxQPEsXZI4NIEtCM457z7C9C5k41lqJAPnHAUEi83
 Wslrs=
X-Gm-Gg: AZFdTZd/OdLpir8XvLZd9Juu2fQBgsaw+om4cYv64Tp2HAhoc48l9L2w6CD/6MurKHg
 uBOQRWL77bSlKk+VLqymz4IT9W/W5TUQaeEKecPAkzKAxywCW2aZGQkia91oiH4z0ArAcZdLR3C
 sHCpH/p09guCnLQwC9vqmRx57LloK1sppOCJHLfg0rttxzmTXlieu/Vd90idwgoFsBcLSaCp5HM
 rfFFgzScGNlOgutdt+enpxy/1QOoMNA3auAZOO0UU0UBnudgb3x6qfHsJYCBBBxx7UU7FTg/LRA
 4rumyU++sUdygx39EttykOmt442EoYH6tVm1f+T/jH9j2r73+gG3eBz6WlA4c12a3OzxNBsgLHe
 5QRWYkY/VMUTiyx2TVJ4Iviy7U6oOlv0p/GWvc12cSxEHSvIgAN6I4/tVH5Gj0kRpQLV4InOT0+
 1uOGfw36HOkQ==
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3bbbaead3b1mr11865080a91.1.1798559388593; 
 Tue, 29 Dec 2026 07:49:48 -0800 (PST)
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3bbbaead3b1mr11865062a91.1.1798559388078; 
 Tue, 29 Dec 2026 07:49:48 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:49:47 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:21 +0530
Subject: [PATCH v5 2/6] drm/msm/dpu: do not assume a merged datapath when
 validating mode clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-lm_fixes_final-v5-2-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1620;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=7YqCy8O61Yh7IKGieQe6k5bLrfUr5QWhNz5HCLtWhPk=;
 b=pmqhWgosHqRnKqJk7FafTpAmLPt9yIp0ECJWqvU/9yhz0S/tEsRM320liSZnDRJDB3uouU9TN
 En5yl2BHArIA2zfqcY0rkJPDLMusd8PIxW6EbH6+qmheincuXjEIpWJ
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX3TlDdZWFn/S5
 CbkM5aAnk/MSWQwjONcRF9X7OrIYh6XpDjA6tirfJefq2ifBRbTWXV8U/+/syHMVwZmTCI7LG4+
 17UiMxkDXeIrH2C2DLHbi17zueE/Vmc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX9foUoVn1gogm
 BuETxTu4EOYyMBUA7/9YmKGIxh3OwF4z8myGAeCAuFR7glDnSqtuUf9FdNZCZQo9SN+7laHVNIz
 CbfiSd17l/7XPaw12OdMafKVahJG1lzHbeEzH33msbwvoCJFEHXVzfXCUjIt+ib5yfexEnQcCT4
 cWb8Hs8YIKQGbHMMfofFqVmsUQm824eBq3k5Vvc9989YUCfWh7BcRTnwuT3z2kUr4MWuHg2ebqd
 quSYivP3nCgD1r2nviO51p8MCnXkTN1EKreLGj96FVxQvtgZUJf7LPKdIsQfv5YiQvO7BXNCfg/
 VoJ2d23Fw90ze97XHjZXT6FKr/zQILO6kVHIBve6aY0x5GTMZlbAnaDApjt/QVwLYU5ZC9YWbwc
 KEYzBjgvqD9bzYRkJRFv20+DSCuMYc1YyZruVJMDhxH5JP1MxihRTsBs7YccVncPlxnCsTa7HRM
 IShtgP3b0p7fHsWDQfw==
X-Proofpoint-GUID: ABwcFj-LpZM4Knl8dPc9aztVRmdpbYxt
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d69d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nDKeDdROtNiGmcSYc70A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: ABwcFj-LpZM4Knl8dPc9aztVRmdpbYxt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062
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

dpu_crtc_mode_valid() halves the adjusted mode clock whenever the
hardware has a 3d_mux block, assuming the mode will be driven by two
layer mixers. Modes no wider than MAX_HDISPLAY_SPLIT are driven by a
single mixer, so for those the check permits twice the pixel rate the
datapath can sustain.

Divide by the mixer count the mode will really be driven by, as reported
by dpu_crtc_num_lm_for_mode(). Split modes still get the halved rate,
single mixer modes are held to what one mixer sustains, and parts
without a 3d_mux divide by one.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 241e0e5f1043..361d296da8b0 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -10,6 +10,7 @@
 #include <linux/sort.h>
 #include <linux/debugfs.h>
 #include <linux/ktime.h>
+#include <linux/math64.h>
 #include <linux/bits.h>
 
 #include <drm/drm_atomic.h>
@@ -1657,8 +1658,8 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 
-	if (dpu_kms->catalog->caps->has_3d_merge)
-		adjusted_mode_clk /= 2;
+	adjusted_mode_clk = div_u64(adjusted_mode_clk,
+				    dpu_crtc_num_lm_for_mode(dpu_kms, mode));
 
 	/*
 	 * The given mode, adjusted for the perf clock factor, should not exceed

-- 
2.34.1

