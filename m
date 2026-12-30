Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723CA606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNdZq7JH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D25A210E14D;
	Wed, 30 Dec 2026 06:13:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF6FF10E12C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:04 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbHiP2379080
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
 PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
 UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
 B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
 p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
 DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
 KtwzCw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsmqe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bbfd324fd9so4842306a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
 b=YNdZq7JHLo19Z2lOAH84ExtHimGlDJ/LVcT9adyI/ZxspCt/hVtrqKfeKFagLH/lDR
 XsNsUUlAVuFAJpIJ7QbZK3WgzOPhveT95E1UMbXBffeyqcEF/YPeYMNgv5V/ULlDy2pa
 YZsOJ7tvfaD6dm/UQKxJWGzY61R7xKOoFCPQM1T2xY6F7qLfVB78VYJnwpTlBi+cJck2
 uAxN+KPAqhvxROmO2bwZVeO/fGKZ256Ypb2lfiwRnd7yanvFcVnqlt34oyBlPNtfUiTA
 UO686jeNoBLx98LgYhQUMqeUSG+UVjvWHNkMFFjA6KoCLdoiMMghMnNTKXFnKAqxUBlD
 Fr9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611184; x=1799215984;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
 b=yz1JfoseDuRxBuCupd2Rdiohf7H6p56ZFe1Kpcj0ah5Jylrrqt3M0IE5/4Qw2TMCG+
 EGBAaOjW539V4odn0HYfBRxtyLz/Vv0DFMIaJenu8ZJYQ5FiRWMKLZuZRPhR/g7x+AV9
 yjfO8K9WtShW7eLNTntaB1ymQb39Wu0sgzZJnaZKESkCq6rXM4lhmOqvGgcZOvrpzu2N
 CPihgtDBZNK8pfsyIQndMtfzcQtdRE99ABhVYRLJ6y7QXhSELptz0Ko6h6XvcptyjyBW
 F9tGqJF77N4mpGOECfCpsSBrVl63pZCo8FZgx02H1s45+AoschDUtSOwiEQECIns6Vwg
 0Ihg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8UapYiaOUAX62ftucZSCrSyxtOhQGWu7jcb2HX+708Ri873+HjM8GAvDFMW4PcX0/ejWBgk4ScE4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmkW5+J1V4ntyPpdSKy32hmgPpSUBx9mO0rwlADbGYeTyIG/sQ
 HqRs3/V9T0uLdDogrJuo7/1NuilxXK0FXMpwxUSmXo8cp7laSeibYi7lWHtwdNrF5qzuXpS/bKH
 W3Ls3Ksi3dfT/a75zoafL6MfhIY/JHzkIxmwH9wO73vyT6jibP+/yN/OGZnTsH4O5q8wKOQI=
X-Gm-Gg: AZFdTZc/v8phoRNB8eXVTazLoilZW18CY/dBoePBKkx+kZUJNTm3JZt23Avxt36czKT
 d/a4InjiS5AYPEygZ15m70fGLbh0vgL9sHGV/JoaMfck9LdOL3zibHfUOnbNIsqi9iCNAlVG6pZ
 c0eMXTSn//LvyvroNsBV/QLBU/ocR7LBXi6w7s3jvBxKySaIFzWqFFhN0jljolbuG2HPVIG3Fxn
 GOqiOrQWf1DKRRu2Orpv91eezzYyQwjlb5bfJ+pp7m7RHSwCGRP474ESx8fJmIc6yP9eYKt/+go
 sw5oHLdRaBQzwiQ2uNzfnMKFBjziJNozuCc9fAgA56psC2wSzLVcR6+soZO4wLhzSfOyQl/uetO
 GjcKnhPipqkEQeC1y/Tho0ndNemO+V1jqCvb+RUtRJOeUWqResLkGZcmGNyCltzxIU1TM/EGhiD
 xXvlVlPkh/pp06LSVL4xA=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id
 98e67ed59e1d1-3bc2105459emr10315666a91.54.1798611183524; 
 Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id
 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017; 
 Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9A8wAc/nVPiG
 VX6yN4nGkC2kuHr8NTYUjrRYgSssQOEAfckGj2iZVCXQQBTCPNBF64oBRGnSl+DMvKUVCNLZ9Lb
 7GatgeHReNXmWDEcFVlMAWOem309ioM=
X-Proofpoint-ORIG-GUID: llHkGPIJ-4RfQwdUSG6kGjqmDAyOJ92V
X-Proofpoint-GUID: llHkGPIJ-4RfQwdUSG6kGjqmDAyOJ92V
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzIW47pD22bqy
 44RcMm+U80s+cTDPrx7D2OjLBNvrxQJ572idSSVZ14wIrXQHcmRaPsWxBVjQqYeXaITeseWAddt
 YuIFPzC0dWPufsGL9cbJiGUbC5hLc8zyvcgxaH+OI9lBvvxHCKYHrCGtj00hd7eWTtajEQXKJrX
 goIFjq2GylmaphJLqsyYrDb4OxspxvrwRoeHlSEPRpg8vC2z4CbZMYW0YMYl1IM8i7eyvVW2SjW
 UhW7e6gl/g2j8bMcYyv1D0vx8bLvXOd7W/TbY3UH/UClUFw+FqsKXvavk030hweVIcXodWLPqrq
 s4fNHCmMf8EDkpsrXRhtaa1KDiYV/qW7pjFPZ91tyYbLC85mYYk5zfzvWZnixYgH/Jw5Cf3vnFn
 ebwbPRnUocXYZgY1nwEo0IMKrYMSX0AZZiIZtiLQnxMz3Jhage51hsAwNhi85yG2jugfFuYH69G
 9sfiVMYfyTNmc0kN7IQ==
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

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

