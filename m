Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836C1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASg9Zhcv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyO7Ivc6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDCDE10EBDC;
	Mon, 14 Dec 2026 14:38:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E332B10F563
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:04 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjvxU962913
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=rQ03+LcCx/CT+oZ1TkoMoA
 6auppu6KhisjC/ZOZt0i4=; b=ASg9Zhcv8QqsMdPdml5QOCvtxIf9O8Na8knDS0
 8Pga9Wmo3JoS4hrmXlyaGGAjoqUCwEri7Q/NiZfhJ4bYOOsfrJMlQGoft4+BwI8+
 EfyCu22zBMiZXlkgSZP3Ntt/CiBYPeyxe2TDgyYt9oBG/n+MhPrUBpvVw5KuyAj6
 nAdHs9ZkxwEEDFDyLvsqO2G0DB2UdzBTk41ggs3NVQ2n/QNcx01E1FdoadrDVV3J
 wGn0S335dIjgji7y9FoQSu32IXsQuSMkHn79Z8FLC3Ri+LXQKwXoCIEqORv/jm8U
 6KnnGSvfPDXqEoUgrNRWToMyIB0NJ7gkOVrHNSSAuRmoA56g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjn3r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:03 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-ce19537cccdso1375810a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797259083; x=1797863883;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
 b=VyO7Ivc6ubIhEEK65ARl1fdy8h0NZtOO2cnP2n7NHgrSRVyOCwSNO2k9Iixu0ReIsr
 JSgqqGjA+NqHYQHWJAe9NCH+NCK1Oyo3q4iPBUq89AafpPhwIdLl8njItdSshPoscYP7
 U5n5zkxJnLWgcUN7xlCzy9AklzzD2Z81bVC5LnBTeT7ANxLzfixHJb2cCDiZrpx6fItH
 eCdJKeX4BWDnDdwvQ5GjLOx7zJWfgEFCf9p4nxyEr6rJru32nPxzMHmwMdh3P8+0uf/z
 2Y55x1jekbutnUQAy0Vm3mNypEhisINwPZnRCTvb1mWfwp2QfdEM3K6SHczY8JY2yIYR
 mw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259083; x=1797863883;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
 b=JwBJu22RRrETXPKc2HE4IZlAbYzI+Pw2smNxIYC8JHH2w/ZDzCc0U2F7li9JwTstp3
 ZUoRPG3aYPkS4BZA8saSWuAyuzu371pTMSbETLsJ1sBTIwTTMNQWxmIf3VHsA351jNSe
 J5aD5iqbS7LVsviiYMmBLEbaSQ7Rpq290zbBBUgz8t93SbVopwojYLtOc6H3v0fIQS9A
 EoEPaaTacHJVoBPYWp1Z5c+9VSI6985neyZ4X0zDa+yKGzYDmwxzjxipsIddEL3MbFoQ
 VJw6R2d6eMcvmNd6R2vS57Rz7LYxImOqe4rnifub3TwR4qeI9s+w64HmynS/Bb9Q5JOA
 +v2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHdDn1T1/LGJssgENuCBVuWED4+r7HKnVfSDFrhGjQZcDLbeC2fj+xXEG0XGDTH3jxtLxuEWs4tq14=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGqjpWOw/4GMP5DtxnmRrc49pGbE8cvYasGshUEeCsrFmb3lA+o
 ov6is/fUPpqPY7aoJg5O9TYG8hMIbBVBnaFLz583fYICpAWCaMzxrTpJjB+Q8vAMj+bcsaXeU3p
 2T/hhRCjlUtdEwf77fgboTz17joCwqZ3pIIsUQcTS3W9x/B2675MtNyrKfXIW1dxW2yVBmks=
X-Gm-Gg: AZFdTZcqYNuUK/A1xEyLRhJ5rmSYp2AetaHYffbeZUKVA7pEAcpOWvxpLPu+Q10xs+I
 tXO6RwGKV9fBOxPYzmd9MPGxY9Z/smp5sB238Z/A0Rsyt35CrZBwotP7gPNtrJuICUSkQlhXtja
 LSl/++WE+ZAco7WB4kOFRxzVshNmX9qipJIA2qhALYs2n/Smpv+2U2RT6b73yetOPSi8jGtP0cd
 ZYG+5Z16x9aS858JxIsMuU4e1LhthA9ZL03aaboVRUfPOOPhNkmujIfZY5xMoZlyLFxnpyyz0PP
 PvLfLd/CjCy4Mn5fI9E2U/1ZEj0xU7UghFkg3gFd4FKDhOyZdFS2RhRb1KCe4vT5sZ12GvJzTTx
 q2fJU+eZjYofwbpH31gs3esTX+4iIAnUmf5bHU4t4wqBEJC00cDZnLHeAVCZTSCqTjQQfHSaB
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b8e9fc1419mr4983854a91.12.1797259082631; 
 Mon, 14 Dec 2026 06:38:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b8e9fc1419mr4983832a91.12.1797259082129; 
 Mon, 14 Dec 2026 06:38:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:38:01 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 0/3] drm/msm: Support for Kalambo GPU
Date: Mon, 14 Dec 2026 20:07:20 +0530
Message-Id: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACD/H2sC/y3MQQrDIBCF4avIrDugLizNVUoWYzJNh1ZN1YRAy
 N0rTZf/g/ftUDgLF+jUDplXKZJiC3NRMDwpTowytgarrTPWGHzRm4JPOM0Lsr7etGManfbQHnP
 mh2w/7d6fnfmzNLSeI3gqjEMKQWqnIm8V/7CG/ji+agmVl44AAAA=
X-Change-ID: 20261211-kalambo-gpu-e07906ead60b
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=978;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UeRf09QXgiGFnqR1T+kV7zV5rut2OItONEeWP8ISkMo=;
 b=CDta8yplym/lvOziqnNxh5R3oMVei8aRl8eYHAYkddFkOczplSlY28TnVAWzhwD+soH1axxCS
 vP2V00nMkBVAvEdUNsTX1RBhnczOR9Exn9vO7YGUsl4pmfvmXtMwjD1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX8ZLAVVVvwmdL
 YXDODbptZiGy9UYCS6EAEDnV7FD65S4R0N/Kk4WD9F3eLi42AgmYseqYcAsO+qe2SVlmYSP3pV4
 UcIIQf3L31hPqf2nBWQ13MQ9IVte3rI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1EhlrkDXtZKd
 BUdXnAuplGN/CCXT5VxMpgw7hZe5v3CDv+z5XqSuQnJN1XInndWKOyuLl+NL4zc4Y+BEh/mrpDi
 q1q1mrDqBNL6ksysQDrUgMid4cEjPM89UVsOEl6b4TF5VcWJAlBYVmkVv9FbmYSoNB2HCFqPPBC
 Hym11WfCbApCeGaezhjkkaspkZizBteA8VTsjPtX3I+UNnovoNYhpuGZsww4TOGC5baleinT4JI
 V6tyHZQd+j8xwSjGlhNaOy8g6nmFR+N2e3gTFa3l0rmAkieK4yqxyNr/c2lBwFh/k2p911imcjO
 /NT+T5JclWbv7lw24KRKUCOS+CVnxlmq5u/4RWWN40TZLCRlPFS+BDmqm3x0w7+qDZdmjJIDVhv
 L0GGUwQDNTpzCTFEuBMSeKMf5i4B6NK+DQDbjWp/cmgLwFAaUV5ObFTMtDCt1XlXItafeFO3GpQ
 nbjWExSC/hJ4IKxwx9A==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fff4b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=QwylUFceow54kgWVFjgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: Ijdh-Fn75f5sSAPThW33qIje4gJ2Yz6S
X-Proofpoint-GUID: Ijdh-Fn75f5sSAPThW33qIje4gJ2Yz6S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058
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

Kalamabo GPU is same as Mahua's except for lower 2-slice count instead
of 3. Since the num-slices is detected at runtime, the only change
required here is to just extend the Mahua/X2-85 catalog entries with the
additional speedbin configurations.

There is a fix for Mahua BW and ACD configuration, which is applicable for 
Kalambo too, included in this series.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Akhil P Oommen (1):
      arm64: dts: qcom: mahua: Fix GPU OPP table

Jie Zhang (2):
      drm/msm/adreno: a8xx: Extend GPU speedbin table of Mahua
      arm64: dts: qcom: mahua: Extend GPU SKUs

 arch/arm64/boot/dts/qcom/mahua.dtsi       | 147 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c |   5 +
 2 files changed, 152 insertions(+)
---
base-commit: 9ee9806cc2bca9def4bc3d5c2871330c2ef82f74
change-id: 20261211-kalambo-gpu-e07906ead60b

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

