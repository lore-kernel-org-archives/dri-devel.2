Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456DB606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW+dHT00
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A888A112780;
	Thu,  3 Dec 2026 10:38:00 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EA21112780
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:37:49 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AG7rF1873631
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=; b=bTiLGfk5iV3js8hL
 a2CWD2OTgQ0+idiIzqyv4kjbw4td2hzj+ME23LOmzlif8f24G5vb/LHUXzNmhR8N
 LVpuva7L9vwT11tauAvqdjFFOLtytTI4IcqfMcrUgPLLE9Ia/a1kkR67xTs/zfmF
 /5Xd6QWKrPRKxQJ8gEw62S0uNqGdHYD/MaP1HhE2QlnvyfRdk7Bj7dZdKPqodL2I
 70FNmiCzQVT1Q2hEzD6p5ALXOBVE77iXJVTKAENOr8TOcf5T3E5Z32BaobAspKwm
 rRmx1d2LZ4JCDLLJ9kVt3Bhs9CLoi1KXXlRxaAHZmGUnA6AiBc3lF6jCqXTwbhQy
 b2OyeQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28yg3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:37:48 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-89f84753b43so11338157b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294268; x=1796899068;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
 b=aW+dHT00zzDJIyXs4T2kvUW7bBgfHZBRGr/ifRZ/h1vGu1KLVnqqa5UfMIjnj3KG1V
 Wv3fAZ6cCrYqW+PSpggnzQCTY+X8JN6VuPkmVfQDSmFXzYOS29AAdocRSUTySKLfsOIf
 mbJ/08PqCqf0QtdCRZ0irDL9xpygqTMZ/0kciTFjDDNa/BRhiothhLSPy/onRkrze6kI
 uHCQaAxqGMbnezuGyhp5rcXdHwdl4UlR/+8HwjuAt2W6ehfQwE8qp8zPDU6//IDPcluu
 a9re83EmSy6J9B+fx7ZJ3iuzXCuXHt3esjOQh0X7hmUXnKvwV8DVlAIhWShdB41ZYS8P
 S/jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294268; x=1796899068;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
 b=JfD59q36DYjdqG5FQcZ3FkmAmVjfMmn4z1nSLKYATnIiCnKVIV7jPdy2PqLPZjtG1w
 /rvhRbBuCHz/T1nuI25u8PvuaUHCT1UJpMxzjHnz+hvQMPsdEFQt3zL1ykmzuCytQs5c
 YsDg1PQb8oPpyK1ebMeD5DwxVa0QZUvkEFvQDEGLDvnWo3XWX/DmY71JVqa6oLcxBXpG
 od1E6Ko2KNB6RV85HhgM/BKspSMXTSvJzedXwVtvFCq1pCIL8reIdovo/Do4yZJWwpf/
 MC6ZDbNtigErFVlmwacGQTsGiRysDoPLoN2QzLFaBg515P/j/7l6wOSRmE/1mEVyHIvI
 ycWw==
X-Forwarded-Encrypted: i=1;
 AL+hErELNja389Z244ghrwN977aV4JHu5Qc9WXrs5uvh55OhUlWRhb/Ti4R5eF5OA4g4aQKHBMDJ54BHbm0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+1tU+oTEHazPggoEZBwZ5gXKPmVbT452rchGhoLkbeJvcQwWoZ
 4AzXTg8Ccropyx+RQQTOkwdl119W1fDn3sRjBMHrXMuvU7SXdIhbCzhGgZgKeeoSsB64PIA9z2R
 2U5sozXknP8z+btJBCTLBKvk89eDhyTme/u3uei1cIEJdpsoPF9Cq1qDipLcskBjIzn2tBhTL4k
 IHABk=
X-Gm-Gg: AZFdTZebBpsHirkOU8maWrl23NHQGCuZyXtWN21qGGL+XKj9/EO4smb9/QVMJRAlG+/
 e6523df567B2IJ5IWB/GWowjST3ls9XB453u10s+vNGQ95u7YwBG7pQyGSVOliemF3z3fKfp8V4
 vt8yuZwhxVsF6wNGmOWsNhkfp4Af5VSrN5+UbM02hisPOyumBFDRXxJkcaNndWo581p2E17WIkG
 7D62im8gm684prIpmVscr9ZO2r1Nsj0kNUayvOqe9NzwS0fgmpCqyD0q96+ljAm8Cw+AP4xfXDj
 3HsPYrNOEKL84NBuTN649bcLsxNPNAbtD+YtchV5JyNyDOyDNriTJWDJDgqwsOWQ4d8pno1DyW0
 vouxebPHDsHz75xvHS2sAmcXoc2Hh1USOrul9vMKOk6A0fLyXIHfnKA/QVNSkJNDb1KTrgONRpr
 0r
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id
 d2e1a72fcca58-8c87d80b5f6mr40181929b3a.59.1796294267792; 
 Thu, 03 Dec 2026 02:37:47 -0800 (PST)
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id
 d2e1a72fcca58-8c87d80b5f6mr40181920b3a.59.1796294267329; 
 Thu, 03 Dec 2026 02:37:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:37:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:18 +0530
Subject: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XJxZ9JOwZTbboBKfrzjZDalKlNgV2kQ+8L218FILiig=;
 b=TWA0SI3tj2G2DXKoDxwQT8qWO+E0RLM0C31yXFIOU1HmIe8LmlEhfeYOGJYfxglypUjaQaMD6
 +C1LtfJWuMJDaPDo/x+drPxwXjmJQ4+velDZ5X3EQPLHQQmFu/1Jit6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXzsxD0bRI4E7V
 glGruUn7EPo394ejyJOICeGHZfaXdNC7GQXMK/jAwBFgh7QCVKPQ1SsrU9XZgTrHQrsdHJUIy7B
 RKdZuJq3mc5K/za1WgNuSh4J/p9hTqHT4gsf4n/gN7cHxYaT+FxLqCMyW4g/3F1xTx4mX7bDpqC
 FicIJCi45Bqnqrqr+b5KYWDf8Wg6yyUyhFvFRDh/8p8P6YfEb83UrrKS4vl+HyNKYPAE+JzSqnm
 b3ZNGVYZgvMgfRSYxErqVSMYgmBkCNxVDFOTiVMs5D6wWeqmsr2Caml5E0A2BdBo4YzVDJAvltT
 NFCR4osf4tbm4SYOYScHja6NuEgc1emkivB+O9LxwTB22OfrHknVRFN8DwDdAHq7Mvajdz/Z5V0
 sut1GK/6s71ZGCOjnvDlDoYUVvnjHjn/23RERBuHFAuAF6A/FKrx31zUhONrf06qq7S+2W/aZTq
 ABdhEKEBGtcg+kWI7/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX1yXin0weSuRM
 9CuMzuEqoD3ZeExFOWRyOgcRBmJqqwSBUksRe+tUlIzEGTe2+YfuXOhEqeqUO90T/KZ+WS8Pp2J
 mf87E4ZVWZJk8uKXvjWAS1796rZv7dQ=
X-Proofpoint-ORIG-GUID: codOkgPbjbQrD_6d2VUfE1FdGJB65OIR
X-Proofpoint-GUID: codOkgPbjbQrD_6d2VUfE1FdGJB65OIR
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11467c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bc646d172abe..8b1b01af11cf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{}
 };
 

-- 
2.34.1

