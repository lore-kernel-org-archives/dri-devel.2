Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69F0606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdIEsKEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1Kz8vRa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ACF210F78D;
	Tue, 29 Dec 2026 15:50:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E90710F752
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:56 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTFV4V82047393
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=; b=SdIEsKELBLBPdsry
 6gTplxkxVRT9Lo9PBv5ILV1R18rphwGeMiRIdnqBcLkZeJKnTp2pKg3kbPJx/TgO
 kztnbWjBTJkS87UR73GhXZl74GwU+Ii52hRnpm9KCvPjcBS+5OHJEinAx1O7Ay7q
 wK+DjHQw739pCCdUA7DJBQy0s9Z35xMFKZGKuEKv4sQhaDioPY/FDosZc9L+klzF
 ykDEo8xNeUxFg9cznzqc+RHDZT7wEdiuvUjX/TPKBABMVlfRMDhlU5WtNbVznOcx
 +mgsXTayXNMaaBAef5CtfC6txJCoGfe8IjmVzeX3BuH2/RUq400jC1IQkKuTiF33
 UM5lDA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu9n4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bba327a527so8724025a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798559394; x=1799164194;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
 b=N1Kz8vRaUa2QIXiJ1EMpjNU0NQV2S53tTxUnx1l+zAKDv0W55Z6nFsOKG1GheoYjPz
 np5YgrUdrY1cjg5puprm7MdI1dmysl7g+UF9RcwkGrBBbafYg/tDLY0pS8XVrWmkITgK
 Dqr9EZ6iAqirT6SS7uJEBkWPAmVpt8uJ9IesEX97GmwTBXN+Lg9TXGfTP/92hed3gl+S
 m/7Ipnr6f40nhr43wbjdRxPhI4HoTnJrfzAXXBtg5pVDNdabwsUfB2FerfLDzuJHj2zn
 UdI2nZle8IKWudgMBiSYSH83wR3xrQz1qORU606rfqVMR1uqVPRw+vkYARTe2ceb1IA3
 Oe5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559394; x=1799164194;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
 b=2r6miefKLVP9PqtFRJjLQd3xEKzeiUSV5y/u1h0VsJWkkRLV+PDws8ce6lmvMatpUc
 Oo0r1av+9bJgUjWD96X2lSpwHBHPZO5N8t7IEu3Q+bAY2rATMFgyW4yvuIHaE1s+mjGF
 yAtkZxJ8QWZOvdTQgia+E9H3yKGTyiFM0qO48d/P3Bww8bSycT7Iiqc/hG2J2deI0cXk
 FcD83BXG3FScE/L2ars/+nTMrRLf1o+CVRoQzqA15WvUb9wOqaO+UczcYPHIZDUqkgTj
 Z+m7XsfKbfgZdjIdZmYKuxA9kjVG/00CaKyili7XZMATuzycuaSVeJxePLaQ0m4mVEaX
 pxow==
X-Forwarded-Encrypted: i=1;
 AL+hErHfIgRM4V0vFK72wAnW5Us7FxYWilTbBc4sgRQH7bqyURVvRkf1HbbDkwQrRS0O/kTOJrsCzxLPpF8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHg9UX5ehnYb4VV2lYZZTAm/wZRp8/QTZZezLgEqFbILOiihcr8
 Dq4LETfMcnGsPo6GFXLmqHYXROjA4hN97izbvcdsTJoxig+uv1DstED3299jg3hJJ8NRpE55vVI
 q2LTrrdcGnb9FROpEUloc1cU3O0AJ2nh4yuqX2tzqPiP3uyq8VJzk8AEOheIRW7R96KmpjrA=
X-Gm-Gg: AZFdTZfvMMONvKelvSqYCmUPTXNuXdMhHeeN7ZzAQm5LBgG6zRVp8+9o95WPvofKb2d
 PbBPsSn+uMAjcuAUDb4kETI0A1BB70PM0PSt6nwTOUqVnxsUHRZ/wngH68koMCqtp8kTRM4OnHY
 WzKK9nHtAsaKFb0xt8P4Bf6BOUZWgz+io18QqH2yB8AN5H/hwR4Bos4ZJ87Css1hjsDUS1LABAE
 E6x+ng2ovD39SRs7duszXOxlxKPOrBhOH2xHYGyQEVvyZ4L7KaERZctuqPF0uI/ASeiEmHlCpkD
 Oqt0351EugRGUvVh8fbWpVDtjRBzGs8U7cuT1Aezp1S86XzWOrLAGMBWLpj1+viooMQvlqtNptj
 T2Hxu0sL7lAyABqWT2HpFihI6I4ky/sOYXgc/xmNTInhi2XjWrRAgpiqpVaHdnOlRquUViS4cGC
 PgCaI8AHpH5g==
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id
 98e67ed59e1d1-3bc587a42cdmr8180306a91.65.1798559393734; 
 Tue, 29 Dec 2026 07:49:53 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id
 98e67ed59e1d1-3bc587a42cdmr8180290a91.65.1798559393230; 
 Tue, 29 Dec 2026 07:49:53 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:49:52 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:22 +0530
Subject: [PATCH v5 3/6] drm/msm/dpu: limit the mode width to a pipe if the
 LM has no source split
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-lm_fixes_final-v5-3-a8f2cdba78cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1703;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=wiW/ZFP0Q/sgi48bjDwukH1FUtKvYXcaXsvKAvkP54w=;
 b=UKcstsSI/3n54bKKqHKAJXg2O2WKgxx4Fxix7iMYZNWIxJoa1CYu8Yyu/AViYgiZCUObjvhhn
 9fxfwrIB8dcCB1TKekNRy3zduJx9ShULuvY/aBFEvuw+x97MwEz2C8E
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXxcjOx/3vbDfS
 V5nCI8301ckYSOvkETQ2w05ygg/lw1c182Xrk9+2s+solgdy9tAWEjm0WNgVGld2vQRUmQwbc2z
 oC1wLl8vvQRZoN5N0T0ILLY0kDthLBE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX1tpze3lGGZAB
 MiyuzGiAtKCrBTBIqAJ2o6DCwWHVqg+NN0ppTxoVV7mhdMa2FNykrPo+57LcTKggo9/xnBCCMRo
 9OqZbLhlqozVnxX127lQW8+7Y6guqgYMU9jMuDjlQyb1PXLpXQcvT1gcSAjD5lTOvDKLOHddcc3
 puGe3h0CVoxVTjFv3CwZQqRygF43PRI9yLbB3/fjtapvyUSOF83R236xAQvKk0C4M5GXmEY3g+b
 CfQe+C1o1ai9pZ0upCct0+Ie0D8tRB2smKRybsZQOmxrXX0zppAi5ufSDk1dXFruxXCK6FOEGo2
 x8EhDKSPp/Nm1M/bAxuv6gC8U1CasShCmTibLET298jtFmdp0GCSVQC+pm4bW04lYL1tHPF8M6c
 XfzkcVDuwKShr8la2krHvYVbR0htgEdZH/rwHHE/NrGOc9YNtZ2+DPzz3NYrBZegB3YaWNXSN8u
 P/xsMyArUA7YMGtgjzw==
X-Proofpoint-ORIG-GUID: DyVMJI4_GG0yxOmluztYfn1LSgcpN1UX
X-Proofpoint-GUID: DyVMJI4_GG0yxOmluztYfn1LSgcpN1UX
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d6a3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=RCAr_VjVQrktO2oC:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=67skgTjD9neFK7rYSF4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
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

Layer mixers without DPU_MIXER_SOURCESPLIT stage one pipe per blend level,
so a plane is fetched by a single pipe of at most max_linewidth pixels.

max_mixer_width used to reject wider modes. Now that the mode is checked
against the PINGPONG width (4096/5120), keep max_linewidth as an extra
bound when source split isn't available.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 361d296da8b0..fd0905cb0a10 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -775,6 +775,10 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return -E2BIG;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return -E2BIG;
+
 	for (i = 0; i < cstate->num_mixers; i++) {
 		struct drm_rect *r = &cstate->lm_bounds[i];
 		r->x1 = crtc_split_width * i;
@@ -1655,6 +1659,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return MODE_BAD_HVALUE;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return MODE_BAD_HVALUE;
+
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 

-- 
2.34.1

