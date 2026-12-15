Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D303606A32D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbDDJVXB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF30310FF07;
	Tue, 15 Dec 2026 13:33:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39A7A10FEF3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:20 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1Ul7065268
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=; b=Lr8Y39MTLZ9Mdbzr
 c2TFy9zrX8SCDNvnFEYcUqWH2y54o3+4CYyNx26s7/pWtmNHpxpLAer53/CLMKmt
 7JFtL5NwZv6Oblp+rDJRAlqzImwQZITuu7H9qh7ovN64qocb0dv3PCIwqm+ztEgy
 VcRyR4XAtMPsbn0bitXjLkQHK8TIwQ6cCkx+zUQkZZQMFT+SXvLgmr5eLmGt8jq7
 ZizGKZHJK05aCRPZ5im20qzrWgSxNmRJCa8XOAKpKvKXR4Vejraql4LlbhtPK0DV
 tYfcz9o+JTGMSfPq9eYMscAcULiUmBcfLRG6Y6TLjwjmAwI4C7UU05G88BFQ1HZ1
 ySCwSA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52h2m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:19 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e0d2faaaccso703660b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341598; x=1797946398;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
 b=cbDDJVXBnDVsV/pIRNrM/wQGI//3SOAiGJea4R8tsVSP/mmnG/LC0LMYsr8muDlo7J
 xCFPUOcX5CvQUkASLPWeQBx6l3sg1wM/qHz1CS5w65pBt6nT0RQ/d3Wnha6kbhzQzBzq
 UPLWveb5MklK9DqNEDZOS9MsToJUItDO2bKJNWaZOZ60f08VJZ1sg5F3uK0BHCe7J9yR
 /3SZdhA8UQiqkRmCWwhxEZJDOr//LL/GT0P8tEvf0tcfqgiAwLADYNitGUgf91aDADd0
 ARyEDSaqfOhgjI2l2hmPfLLQJyq/AujGnDpMeGrC/dIAP7+tsGASBujOwctus7gc6B33
 JgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341598; x=1797946398;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
 b=fwTLV/0aZQDn9e6eLDKFKzsaEK3xV5L7CdlLYgqFl7pMblQmU+ln67ihmkXsHHPcGP
 dOPS+EJCmhfvv6/L1jnO/Cx13mqZOf4iRDdcm9aBBMf/aB7ZEUfWn6nF8DEFRqEglvJ3
 +ZoMXqVOQKCGnu6EkMLQi68hXMpTGvCdObUZ6N5bnieCaDraqnyV3Dg8ESvQiQMt9n6y
 GtNdhjMj6RV+d7zeFKzN0PWRMnlzpnzOsFRBTpWKDdAShHu/MgosguhYmPk1B1iYuIhh
 E/PwzoYe5wGFg/DovIw9PIe59XfZi7FQeffVLIyg6xs1yyy2RUN0SOT2iA0CIRZxTSsC
 AxmA==
X-Forwarded-Encrypted: i=1;
 AL+hErEi9VAb9vmdrq7VtTH9xlj4gRGygybcZu9p2OsuSAjiq/oGn4QFu9RXckVZXoWLkK8xkfmuXqff6lU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGShFOhcU+N7tAH2iPgc05oDSGZ0zn4/jK4EdjDvqom6+r+z4/G
 McnWq1EpYa+MAIGwpmW2xX3m3MhO0oVXrqGY6N54LHHlEVU6YFfumCot9bUSEcZBjTPhti/aswq
 6sWwOVKwwuQQM4hOMZDP+ERCTabNzum2spQuQ40rTxySwxr+BdSyRT1oUOk3hlkOsZjhX1nA=
X-Gm-Gg: AZFdTZfKoartZcDYBr8j4VHikVwxZbtJq6pkBD/QxzIVkrsnlft0kAnquG+Z/6+/TbE
 yocrDr4JlAg8tBl/oXmSVFeKPIoDpZE6U3edsGnaTcpkBxvNXC8kal6CTOBuMBBOWH1UTkbftPy
 RV576l5y52xkVNJhMUS6TWkN3Ng+s+R2RZUM6itN4w3xgBZDuJ0DI2TVrOIE8s1/L3PGubvI4Rm
 iAffBfnaIEpTdZuOFvtjhQ7OEEyetsDwql+IcOes/sTsyT1LKVGO0Ho5CJPT6DWQkE7TzBpwxsf
 VVM48PQWBfxB4rWit7SjLErTkr4xFJf/SIDfMPr0VLOqKN+PidXZS++tnJ+gfaYKh7vk46PiLjR
 6LfSi3o4TniQ7m7U+34jRt+fYtOVUq/zAsu5Exin0/aSOgjHBX/HHVeZ9Q7q5mxVxoXwvBl0law
 ==
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id
 d2e1a72fcca58-8e9eb780a51mr7917844b3a.58.1797341598130; 
 Tue, 15 Dec 2026 05:33:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id
 d2e1a72fcca58-8e9eb780a51mr7917777b3a.58.1797341597586; 
 Tue, 15 Dec 2026 05:33:17 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:17 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:30 +0530
Subject: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2494;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=LVXR6kiK3zKzVeRRo7F32Q6QRFe+rbeU04EUN3Smws4=;
 b=Kf/iSoewHt4EKqywHBFkliWYxe8birXferlLgRVg53f5HKjnS/FZ0ug8wiGJsH+g6wrp/c3uh
 9fZh6PCLIq4D4JPh/hgOyEwIi9MN06CgW2d7ayq/N2/KZVmf8LDt3Wa
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21419f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=a0VKUS6qsCGvuuptfEYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4MXmtxHqB04J
 e3OplcCTpqoMR8RymKa4MmqR/VUw+xsTUzlWrit+LUsfjwTvqXVaDSDlt+exnCKHquEiVBL5XAo
 Q5GUcp6dGZ0pNzltLj2xRfF4Jx9vnNyW0tcrC2i2/3Tdv0/Sr/c0OMfFVeMd1No+qeCy7UirVVu
 kLolu3opJeyrnYX/eArlXAc2xrDv017cG09+OIlAuzqciIj5NzIJRvxFa4OSjwxMjqBIK532NPp
 z+A9fN8uj3xklnCXOrzyGQuCDrC5JP/fIHNjW2K0VS3vdYtIsGzb67FTIeVxeW6cgQlJtrlkOhp
 nvZDJKgy3TL2k2KZ9EsSn9cXU9562Fhj6rrb1SXpdai8fsheupy7rzS+OLaguRgsuEmlFKxUQvs
 Y7tW0wuptiTay3mbkRyWzBvcg+q7PihVEygf0toug6zNLCJADghcrHEvRylnPrJpr7eclPOCuGf
 LdZBgyOo2IrDw7H/QVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+pfbD5TCVKpZ
 X3kaCHVqOnqUUo0okdjqG2HJH5X/z/owGnC6z1C8Rg4l5lV2L0GBlkZ868E/wCvkyorz44KxRAb
 Itu/hEUTDUAjbfXCVlRVOwoDMpjkBHo=
X-Proofpoint-ORIG-GUID: u-h2roLSTJDC5kVaN11oM66R-nypjRJb
X-Proofpoint-GUID: u-h2roLSTJDC5kVaN11oM66R-nypjRJb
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

Use mx_count, mx_index, gx_index and bx_index to make each rail's table
entry count and corner index explicit when building dependency votes.
This makes the complex dependency vote logic easier to follow.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 868026558112..f620b7d06578 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1832,9 +1832,9 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 		unsigned long *freqs, int freqs_count)
 {
 	const u16 *mx, *gx = NULL, *gbx;
-	size_t count, gx_count = 0, gbx_count = 0;
+	size_t mx_count, gx_count = 0, gbx_count = 0;
 
-	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &count);
+	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &mx_count);
 	if (IS_ERR(mx))
 		return PTR_ERR(mx);
 
@@ -1863,31 +1863,31 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	/* Construct a vote for rest of the corners */
 	for (int i = 1; i < freqs_count; i++) {
 		unsigned int level = a6xx_gmu_get_arc_level(dev, freqs[i]);
-		int index = a6xx_gmu_rpmh_arc_index(dev, mx, count, level, true);
-		int bx;
+		int mx_index, gx_index, bx_index;
 
-		if (index < 0)
-			return index;
+		mx_index = a6xx_gmu_rpmh_arc_index(dev, mx, mx_count, level, true);
+		if (mx_index < 0)
+			return mx_index;
 
 		/* Construct the vote */
-		votes[i] = (0x3fff << 14) | (index << 8) | (0xff);
+		votes[i] = (0x3fff << 14) | (mx_index << 8) | (0xff);
 
 		if (!gbx)
 			continue;
 
-		index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
-		if (index < 0)
-			return index;
+		gx_index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
+		if (gx_index < 0)
+			return gx_index;
 
 		/*
 		 * Find the BX corner that satisfies that Gx level, falling
 		 * back to the highest BX corner if none is high enough.
 		 */
-		bx = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[index], true);
-		if (bx < 0)
-			return bx;
+		bx_index = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[gx_index], true);
+		if (bx_index < 0)
+			return bx_index;
 
-		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx);
+		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx_index);
 	}
 
 	return 0;

-- 
2.55.0

