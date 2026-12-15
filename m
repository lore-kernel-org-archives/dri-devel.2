Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F20C606A692
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cx4RlrOG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WXOdfkpf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7497C10F596;
	Tue, 15 Dec 2026 13:33:13 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19C8110FD0A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:02 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1UmO065263
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=; b=cx4RlrOGZpRStIjB
 qmpSdx2M7d6hcgDvv8j2gX4zXsiKc3fntgO2keNb+dIFfUoEgiCbvvSI5D4BCBoq
 7PZC4b8tMJYqrlw29xpx7fw2WPkXqrkVqWqya8mNKc2uJT2/C27lLN42J8ZQhN5r
 9Qx/gaULZtv5PJhrLXd+wSMm8zGKK2vSSUzX+KCqIrhxu2AFUatjSc1/jP7rf3ih
 2IN5F4udSqeV/sCjbhX4OyyN186z9X0sFkydTtDOLA7fdG7UAZZGwzDJayKLvjeo
 WpSoqCv4YKPO8vf4uYcvc0trYMLgikHXhKAXCOJFL7plfUcu6ca8cb+z5blqgvcT
 rH1hMg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52h0g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:00 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e3cce972adso1101930b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341580; x=1797946380;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
 b=WXOdfkpf9udRxCc5M0kzqdx4gX62uSSqDjSswN/M09F3heKFd6x75C0NcHRpQVlQNb
 5akDRjVS24onX+eHx8lxrg6gXUOcnH/qkifdLd6LJ0tyy6oyd2m0mVdU21TNOdoR5SED
 cm2Je99KHAHG5qjFhBg7Pe94yhaPeVHbbXuiGWDZykgv5zDpfLnQ8rU49urj3naXVbk2
 UxYAwS+TqLFW6M5+rFc3FQkxLJyyhoWLy0zEYLBv2LGSxRwg5Dv+TIb6wezY9r64AgND
 XtAVjHsiTNhrSyp0H6fjrj8L8U0KadYFSVYk31YSvuPXhf0euqbGGR7WhJczPk4y2AsG
 ynbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341580; x=1797946380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
 b=HCSDddndkQzJv7RlOBJAWLFnz8sRMxIgPSvHN/yDDCnuuPt2PH05i8ja4UplMu2sMt
 WT4C7WeVrJc84tWP+3IOKmOYJgU3GQ+pePsJQd7aGQ5K+Lv5FtH4opSXpVd47hlhqxX6
 CaYmvaedEdagN4z+VlJ9lWe+MtmZr3ktA5HidK4Z/cCM2yAAR44uGtMgdd8qJN/QMXWc
 Dt49/DNLkoOGzZEbPlaM4o9F2en+nwRs8grQ9B5qRwm5zzkLHsBITtYh9cY3nYS1BWIz
 WKi/wUNOZbx6/79lATWTArsj9G0zIw1GzLafMa3o1L/5Zf3zcqUqWUcpXsQnSo5zRJot
 gEUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEbACajAyNfR5KNaE4AQFOzY2cK4RTc2kA5lYwhElqVrgSf3Qaey4NCHagUW3swhtG/XY6mDB5iyNs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhhmm/5wMgmqspq/NnBcAw6igIRU2gs2HeEemSAduXFma0w+hJ
 SHPMKItcI+aoLKZ2cDmKrZKsfcDqiRPXbMiRg6t/gFDzNK11pCXS9/9Tffvj2RjBO4s7DsrAWiF
 FqU13grEM/H2RNMbPSVcDOmvsxU/gsllFsQLFR4nIQPf/iz13HMBp7W0LBU0wELGklU5gJPU=
X-Gm-Gg: AZFdTZe3B7BxQFEDHBYOTe7IRAxBf94ZNN0IWRgt70tExzkyi74Xmc3dGmNbqBLUeDg
 Xn9+OOeX2B9UkCuCCJ9uQrxtZBkpgvYZNIoVwHGW5gKKPzIlIEo+pReGANbQiUuSrpKUcjad964
 4bPuIzM+2TzoQj/zhtkv2nIHDaIqrI/VEM5wvcIHtQ/QeTDD5k6mZYcf41Z1C0F1UrBPFy9OXB5
 YG35t3TvW3JZGTc0hNOdpNvoOP1LiKPt4DuUOEV3VmmGSAM5Ws99jr1n78vcRR8HHfGDaSQIOHD
 RRXEIIgSbP8BllBG6y+KfLDgy1D7U741CUX5GplyJ90bQeSbHj7tz6B3SbC1mmOjRVEHDlFjSCY
 s6UEGyek+afmM8CQJ/lvotEdWbFkwvleJlJrJihhGYgby6pggR1UGwA4st6R2sO6qD9uXAj2kOw
 ==
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id
 d2e1a72fcca58-8e9eb095525mr8560936b3a.39.1797341579989; 
 Tue, 15 Dec 2026 05:32:59 -0800 (PST)
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id
 d2e1a72fcca58-8e9eb095525mr8560896b3a.39.1797341579524; 
 Tue, 15 Dec 2026 05:32:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:32:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:28 +0530
Subject: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1661;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0KnOzxyV3hp7pW/VoaVlw6UxjL0LKM5ezS467rbqUnw=;
 b=WUgzOQCnyUGswv856k7+mOb8q2OsQxRwoNohEnxPmRHo8n0Bws6IFhwTy0vJh4ypBQ4nFoFEp
 lxB0iSHwclmDzDd+4aOJ9hVHgz+vyg2lZKvdDPR3EhMDuGcZqiU8+46
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21418d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=0GhTsVecXL8KZFilkXkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6l2Ta+/AN0k5
 fKfE5xm8Sa+LCElYYKwL2aqxlFeBsoU6LrJE5W+FDz88KRbZM7Q3YNr+x2K0BKYm5xvIGpzY1c6
 p8pYhYB2CiXMK6CoDEUthJR90dyqwkKJZGabsotxPSFtoqfEo4RNcr4bY/4mRwza0e5VZhbuCAd
 9v+x5qvadbweU6qkallJigE2yG3a2uckx0DlYAqyJx2ztj0ujRkUGms/qbTrS5qS6HoKKfVp/uo
 F3XZsnV8YWbPFPsyFMpIp4FFcqH4ZwACvsnkMTbA6OOZWWdlVQN/+vDIjHM7M55Aax+oqjrTRzE
 x1ycXxi6QC3trnwdyXTwVifbSkQIYGqNholUEzoJWjI0neUreMN+6capyKAvdHuAPgbLO07YOxK
 71s4UV6hoFHWbxjNVgvrKbx/7nJliBcDsxl8ONYAAX6/su0k0WO8PPLywr362zHyCkqOmJm+niS
 Ge+xZzQo9L2ZQu/zKJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX31gXnECAE8FO
 ZZ+yrT2j18U1Jk94jUxHjUWOgVWzNawwUU/+kGa8QeM+v6bcSmAYMq2ritkBWTL7QF7MmqHP0LI
 VyaxEwdVj/Y4Fel66uHcBVWcx2fqi1U=
X-Proofpoint-ORIG-GUID: AwYJsWoVb3Gs9LseJ79mb2vmaO147wD9
X-Proofpoint-GUID: AwYJsWoVb3Gs9LseJ79mb2vmaO147wD9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
are inaccessible to the kernel, so the reads cause a synchronous
external abort.

Remove this range from hawi_gmucx_registers and update its register
count to avoid the faulting reads during capture.

Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
index c701b74173ba..706b6a55ab24 100644
--- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
+++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
@@ -498,7 +498,7 @@ static_assert(IS_ALIGNED(sizeof(hawi_gmuao_registers), 8));
  * Block   : ['GMUCX', 'GMUCX_RAM']
  * REGION  : UNSLICE
  * Pipeline: PIPE_NONE
- * pairs   : 146 (Regs:747)
+ * pairs   : 145 (Regs:745)
  */
 static const u32 hawi_gmucx_registers[] = {
 	 0x1f400, 0x1f40b, 0x1f40f, 0x1f411, 0x1f500, 0x1f500, 0x1f507, 0x1f507,
@@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
 	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
 	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
 	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
-	 0x20380, 0x20385, 0x20415, 0x20416,
+	 0x20380, 0x20385,
 	 UINT_MAX, UINT_MAX,
 };
 static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));

-- 
2.55.0

