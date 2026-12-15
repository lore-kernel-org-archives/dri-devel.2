Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32E6606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXjGVWKY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF5CD10E8E1;
	Tue, 15 Dec 2026 13:33:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EEB010FEF2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:11 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1roE469295
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=; b=ef0l1v4GDq1Ieta/
 CVmMl96kAV4gsjcN9wCT/gIdA8C10Cxr4FZ35IYzOM6W8osBnlNb7gffsQeupINI
 uDPg9ZfxGrVen2F5UnFKqgzMuN0Xw93rW00DYCgRTF0yFRB3EBPocdv5tqclGMWh
 SPIbPsLFew9rNdwCYt2xblbAjSOgg3q2Jb8XzeGNn7ULsbwe2Uj+s71DVXlq8NWj
 /ejSMhcyklRMG8rkf3IpDElxNJZ/3l0fsQcXlbIIC3Or/nl4j5AYO95P+++rml3E
 w7WCJ+DFnJNllxrl+IMXK1YeOzkyukvnsBkFhaBtE5VG3E59CLAXLZGIVG9yVJuv
 oyRlvw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgskq4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e0f756c8d0so674774b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341589; x=1797946389;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
 b=FXjGVWKYoZevYde7S4M188fU23eZ7bhUGs1uY62VBYmsV33zRIdP1uRuguYUuczRyv
 sgRs2nLCYOdKUilawEvzf/rlxVUO5c5Rk0zE6otz2mmldQLPlBKI0hAv2+wLww4NUDyF
 3FfgXYqqYgyYoKAhXYH4urS0by5y3z/MN1KFk+qf5cROIygqQdEaXzdDL7N2Y0F7+5Oj
 /W7gRyzKoRN7ZjcQBcYdDCksgHPray47OZQDYcL5zujfhZWXo61shX6FC/u/+5UnDG3u
 Lvls03VK77KlSeG52d5BkSPyZJG18YpE7p0pc88Tt9A3RaalUg4seXnAFkAjL1LHpjCD
 6XFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341589; x=1797946389;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
 b=k5JsmE2Vt7EGvqQpls4wmm3JIE30CcGPYUmI9d4V6ywrfstkH5iTmbM4rR+kQaEhDy
 EhcmRhx2FwiesOVkLJE4JDvDXleR9XBCJErOXbPArtricalhBryy1C2vznI18KHLvz5h
 hqtMgjKgn9SAEGKfyMS3NrbMHOiwWvx7JwWq1sW1o5p33OswILpfmUn7ZFBD//SJ2X6G
 B/hBxzfXl2ZiuiY4HUPdn+88DmLviO2db7klP6O6k7uTklvsa+mBi1SKZWcBlwk4X9oH
 QEGS4vfgkGMYwHqNw8jeRr6DGiAKQXcdBVbXPhIqGMyTIkLO5SspaOUyl7JYUS1v42v0
 UbOw==
X-Forwarded-Encrypted: i=1;
 AL+hErESJY0kFGII0qWdNrX6ft3cGrTdhB1ILKeJ2hE8Th8gS1Wi/mUe4HrYyB7NMoprrGGoTkCKtYVkzKU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGuTFy8i26U+sNW9JrdXdobQFFV5lDbqTrWOoh449kHpM9tH/vo
 aqYjQKwBGjMJ6Rn2VjMtJoK/3T0FZsc5glW6dzTbPGxdkMem1TDxea3ibXa82TNJDbbw2+67aCy
 dV4pKnLt0UN+XPCCyezA4+7gK4lKuexuuV7aox0W0Xkfxf4hxEGT56F8aHja+xLrPu5wm12c=
X-Gm-Gg: AZFdTZcHXQxXBoOpW/QvCQWGEXd6ScGvgHpinVSq6VZ7Yy/5ujBwRtesfilwSs+aMF1
 HeDrfkbgqtkNebkzcIrvODlCjBmy4X2AoxB0HkiUAW4RVHn2ONyjkJYJ36g6za9PZ0cAc7NtC3c
 qIS3QlGvOMcVDKd01ku4saT29R6uZxptSNyF7oYLfFXLjcV/7pkIfiIrLt7vMf+Uyea46Pv7+Pj
 hPFAnBAdes974II65WTOYL/Uwp3nDc1FByrHiHwZwYxCiWiezBB39y2afaWLnY5YWHUvIMt2t0t
 7LvwtvUmviaZlu/SUFe8hEQKaux5hmPwrTOuY0ejzX9oOEUvqJ+soJtD+4MI4uq0pz/4l0rYF7Q
 mZYex8eMdzXiWtnCXpI7z7bi3Rdvt0uRq74wLpCprv8Z7UNbsY+C0EIcSs+vmt3hQ3/9ZGg7Fgg
 ==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id
 d2e1a72fcca58-8ef3c885c04mr1431021b3a.14.1797341589140; 
 Tue, 15 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id
 d2e1a72fcca58-8ef3c885c04mr1430990b3a.14.1797341588577; 
 Tue, 15 Dec 2026 05:33:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:29 +0530
Subject: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1132;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JqXdjts41U3Uy+o8n1gMWUnuurat7xiBwqAmR+nhGNI=;
 b=AM1OJsKvkCPVnw5WPhXowl1arFDlDW8N3GdmQ8hWnpp/lej1OWUrg5sMa987SR4fSEXnNhACe
 SHSzzp/eESmCAnkOtRjIEIq1GQ0QWy7qAd5/Wh4SfIhluD5TAInHr2n
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: SAbHpLy64AnnsBS1EqOCGVseNW0Dhj20
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwx8fbbk99aXk
 Dx7CQ6Lcx/PJWdvWqufNXMWtOdAuAPw+B03MR1MCIjagzbDY3OVl1WKC7BljiK1Fjl/Jov2QoTk
 Q4cNVl+PxlQNFzESQV9nIiaTC/dpgyY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b214196 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=yqKxnA4B9vU82hv16OoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzzezNjBQFzgA
 17x5pHbPdzmm+JDGRt1HY8WARrMR4Ps5TEWFx9c9k+o8XNWEUSdEsmzfkcout8o+kWqEUErkezM
 SPdz6nZ8ujb0hGK+CUwW/Czg2yFTjk6vtnpXEusOGhQF7mZ0meW0oWNfm4SKbWaXRt/YDUt8hyg
 BN95bP9qNMTj4UCP2Dpsd7kDmg3MKN4kbfl4ro2Hik/b6t7/XbYri5TN10DthaR1vazrcQwt7UV
 r5RlcAZdf8bjL0fQobmiY922PoIFePlxgPsH1ozROfZIa/rDBMbKVqT7n6OwjRpFoYnTpmgPDX2
 zjdYuwSdHrJ/B5Se7Lk3KQ3UeSL/p7X0VmDN457xgUpBWmARNkR4gherG78v3hLo9ULjU4wjT3U
 loxw5l0ThJcAtki+1mwnU/n/rr+ogWpfrH3TCKTsUqVFK/Rse6GNFO7RcGBHbeAmc9HgEBlWfu1
 nj0dCMj087AZFmSHLiw==
X-Proofpoint-ORIG-GUID: SAbHpLy64AnnsBS1EqOCGVseNW0Dhj20
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

An error reading gbx.lvl currently disables BX voting silently which can
lead to hard to root cause issues. So, skip BX voting only in case of
-ENODEV. Log and propagate all other errors.

Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..868026558112 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * are needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
-	if (IS_ERR(gbx)) {
+	if (gbx == ERR_PTR(-ENODEV)) {
 		gbx = NULL;
+	} else if (IS_ERR(gbx)) {
+		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
+		return PTR_ERR(gbx);
 	} else {
 		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
 		if (IS_ERR(gx))

-- 
2.55.0

