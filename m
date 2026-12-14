Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAD6606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhB5TaBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJh3UBQy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48A3710F6CD;
	Mon, 14 Dec 2026 14:38:22 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8638A10F6D6
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:10 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjpIO2324197
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=; b=PhB5TaBskbVlg5tL
 LBEWuEbvv7LMEa6f9S2rWysl4yu7QkBWUb2tS8EFVBHNCqYNeZAbgfyLkrJ8YOcG
 ytSQKqiA7KWOdJL73r1adHmKGj/Ds0upTOoIjAWQ4W1aQbAseYLhqFTnw+BCRhWK
 EGpWyzlYlhlycwKuT+QLMewU5qgKAylfVeLRBgw3P3ToOi9MKIh+nwdYU2p0nzrd
 tOA5JhKuQmVifUvJ7D8v+3wl2kRXA0Fqu0ag0YCLz+v+8z/IuLOMv1od5BmxhL2n
 XiWpJe5CdGUHnKl10RN68GTd03wOYiA7KqxkHd9FBmNErUp+lkl/YuKXe4UMfUn+
 5lNR0w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1dqg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b9136bc02fso51604a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797259089; x=1797863889;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
 b=iJh3UBQyJZoeqOaSChxAhr4SBBsRUnYsw/P29e4Rs5fIn89EHlQNILuhnfGb49sTmH
 4G+CpiCnd/TP0lGbu2nJ5ADjeg1wZRgB3CZi/deYFPtCEABe1ngW7IwJg+V/8ema2e0J
 /p3djLS4XNP65Hso7Gn7h83wcdze6f0bDcj4G4lDP69Zp1ajDfT3ZR+O6ZE+ozVzeVF4
 bQ9kvMtgAjnbG1N8DnNysAIil1rYwx/lewm0wY/tOtCl7YR54KckrfTsrbFuD+NM3Knd
 8f0n2cOwPrabNRGvGiUz2R5QZC1dJAlTyIAe4k2viAD/OCoqhntCGtZnpdvzhlceTKUf
 iI4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259089; x=1797863889;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
 b=Rk761gKHRkbey+2MFPr6RaN5ovS3L9qgpPkgCaPKwVjwcJs8k8aRejLNgaYJskuaLm
 IgYOrFdh8U4MfXjqm72+l7ZNQrcLwHVCvBkBDqmUfZd1wIcqNHRmTcJ0r2mOMS5ZA03P
 eoe7I8mVE5kgTi95g0JkpIY3ciMBWYUedixGxaWwNqBnjOELv1EhcWNdMQSdp462+HI1
 rlhDZIZGBmYsjeyWH8dwhUP9f7oQ9DpaSKbrUid6m0OawCYbdF3GS2kTEUmD5zUKWkHv
 cUWLVALdaTxhEdcCzdJv6nTakWv/KkerfNMgj5frKIbYzBq3tI2wIdgQfYNYaIC9D410
 P0zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUWx8CBhfX8br+B+Kj9E3zK2BliMrc6P72pzcJlSbFPi86qZ4b1e/0ILoKHLJdD+4pbiUoZSUtrcY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+1EVP4XaeZNbVJP6jzw2w0m6icaI1oIUG+RJLcuMY8MrFfAAT
 UMM4xi6kTsuPTWibUvtgV37JXGM7tmDOosUWTqe3tFWDvmlUIUGN3YU8UoasF6m2D4/Z2aLuF4q
 TmwA0s+8q7+qj1rf/tER9Tt0Rfknta+fLct0cPYbJoDLqi3Jt2ln8o0163EfrgSHrGmeRcxE=
X-Gm-Gg: AZFdTZd2TwfV5nE4zqVTCYCep/xzpz0rIuFcGxjB8nSNot/PyrEXdBM+Hwd+JvLq2ZP
 2dCqJncMoUTzTdEg08NqLZb9A5y94kwybc+Le1aaCHQrcklpCHjPUDPNbKSmxcxaJu0d5gz06jA
 GRWH0hTR2XC0shN4RPNaVGaBEHUI+PMouhnbC2JXzqQJv4ucWDzjz6q5fVqmIMhKvf2aPz+63+f
 yqUeTiSsjmquYZLn/XSG2x/ivtDXgmA8Z/DOIfnp1oJjte3vGjLw1aazuQBTlO/oQDlZ3qCpN+e
 p22QM007WaG2hYe6y+eZO7nG+AWg7LtUZf3w6fuF0VYXD4kEjgyL7KQos9v8oAkDaikGrAhP4wI
 fFWuaB7U9E9v7tRIZ/t8TSwnHyieqkYXWll1wxTMoqOEpCm9nX0nSPm9QuutdzeZsZIDtyTZd
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b92b4234cfmr152510a91.41.1797259089234; 
 Mon, 14 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b92b4234cfmr152451a91.41.1797259088589; 
 Mon, 14 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:38:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:21 +0530
Subject: [PATCH 1/3] drm/msm/adreno: a8xx: Extend GPU speedbin table of Mahua
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=885;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=W+WHiGs450QZZKaL6gpcx/x23rbwxHEvo7nqecQ7msw=;
 b=bstN1ycQcAs3oiFlB8jO2CEihkt1L2gRRHslmyu28YW7wnYieiONxSXtf9U/vfKQNLm97PXG/
 dtCTzx91RKBAMYKSrUngB0SygL7yU9vNqa5whMTdP7pASARkeOpSNjd
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: oz-MRn-9nenPJDBsL8wdUjkjmDc2RGbt
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fff52 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=92do0itG5Mw8xxZS-WcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: oz-MRn-9nenPJDBsL8wdUjkjmDc2RGbt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX14eQiYGjK9kl
 2ToCTlUQ4AExDmvFEfnjDyozIy9AxE1jFFFWJtpkvmrGZDleHjXIk2ehnSbAtw5MM4SdaxWtJMX
 wuBRQ1vTEJv4aEr3JOKVm7rM6aBg5oXT46gZ7+SFxJbRel110yFWRw2psDL1vkRyy2oXE8CsiVd
 2j0xAYlNvOidic3cNwK2BkRQz2bm1gkVsfxWDHBj4gMkGaKPFC3Cs1ZmFfLOm8YAF5fNxhMIhhF
 hMRv0KsCC5rJAJzyL2NWqXcvBO0KoWP1lzn7nWXBQnzIG1WavknOHhsRjqJYnio9440fESBA7YX
 aZnPa1T+qqJKdMsvAiu6Uc55IlIVl/82wmyznP/t0XL8znIYtXyne0mpqMKYJxNsb7bmCXPFvzC
 WiE0YyLpDqk4uNBRXkjlGBcfYQZkxL7A4CP5ksR8x4dlaXnpEPRJniGhucleZpZH15Pf+N8TJl1
 GTeGrR5wxQivv77Qzmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1c12Vq5ea9Md
 Iz0N9WV+ycQvX3H73jeNUUj6nEB3AKYtyy3vrx7JPEVP15IIx8ri8DXmDrg5IM1l/Kv8rbFLV5z
 5NViGJaW49sDCDGyGAKp45JQFxZioSQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Add missing speed bin entries (indices 4-8) to the a8xx GPU catalog
to cover the complete set of supported SKU variants of Mahua/X2-85 GPU.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..b6c5dfc23646 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1662,6 +1662,11 @@ static const struct adreno_info a8xx_gpus[] = {
 			{ 388, 1 },
 			{ 357, 2 },
 			{ 284, 3 },
+			{ 325, 4 },
+			{ 249, 5 },
+			{ 225, 6 },
+			{ 202, 7 },
+			{ 193, 8 },
 		),
 		.snapshot_block_list = &glymur_snapshot_block_list,
 	}, {

-- 
2.55.0

