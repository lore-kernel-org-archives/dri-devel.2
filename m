Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32064606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKjNmt9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpARRRaE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 868E510EC25;
	Thu, 31 Dec 2026 04:57:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9679B10E6B4
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:09 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26O4X2347238
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=; b=lKjNmt9nIBeM5CmO
 cz76Cr/jZBAQ4f+05YBHpbGDx/fKf9OQ8/DMoC4HWy8+m1qOogKOFZ/IquwauACZ
 j/OPxQvlQsy8AkJYFtY7ZWK4sk6aLLBgp10G6GBJk/zYI0W/VmU6hGW2Qooru3TJ
 iryX2znQXsWUN4X4TKzxa/mXXQ0Ovz56Nt4VNrHIxb1qYAC/I/sHRLpk8KFB1Acd
 DAFyxM9oN/5869Fpkx0P/Yyyf0ZEbf2w4hn3yi7973bi3gYxbjySKGSENAt1z1fd
 2V1vhs2+VvWkhe5ExNzddoq1o6jp4dVFTKFow498H0qI7c0LTlPGd0GkJYHnWkQW
 +1Rc0Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmffm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bcaa0b4972so2217683a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693028; x=1799297828;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
 b=EpARRRaER0dYvUhXXA4Mm8EWjES7eMxblu/QVpYaxdEgRHgA2usuzNpeYytyGZPhHT
 VOhSOU/0i0bw2fyJzWWJlGiQD6ytJJrzDwgQOR/gSvY9lweZYKXuPZK/FPHiBz1XqcSQ
 bXnHNIdWCsx8QUqAjvZlsgjXypTYfqd6/2tQu4BC9IlaxAKxMqwY+j84rXZXBl7eFJEm
 3utWdPU/jvIGWjB8QNCciok+Ono1Pfb0nuXOsWZ35Z34co/ICUYiJWpXFvNXTR4cb6vX
 queiCkY7DbfwaMkeX6y+kUn/hl7qJ3VIfX3TLsmijzTAUNhm3CWx8Al1icktrnZ1EDsR
 t3iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693028; x=1799297828;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
 b=YKstCFg33ryP8UUQMagqHyiDBn3s0uybrd5/UAnufRU86WmEA1pjxsJj9L87zgyYEF
 8mIndffagGQJVMPjv0nxA4dUDaj+SHpMNDbnpoIOPcMUsaGDugIM447GWGDBqzn/Dipm
 /b9VPVGjCOYDAlnyn68ZB6HZYfgWa8G3VDsC2F1LeOhLnpZkssQbJSQncXsBJCFVPd9v
 aNtBYfhlaNRl7rA4toKhGzNS98G4C8yHyE54+cdyM31yNF7MXBUo7EPdiveMT+bxSt1h
 PBcNtM2BhYgEndz+Kdb24+JOTE7oJKgQtSm42GVtuNCBbZIQuPVkWad6HYqm+Z3YISfl
 fADQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGCl4jL44jnLuQdU/s5XZ6FWUHp59ONsPEina2DtIKSimO+WMG6B3tD7BVWeNZAEINU1KHawICc0e8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoy/WQcvlrBdWsKFFaoNpY0dCgKNlnCHx1WUE807+rgLZHJQNq
 AsmR4v6nWNz+kIymc+IGo7nhDZoPcn1CUoTxdGXlqevT/rVCHAxjzwOdPWWP7+0p8YRW2GWonQS
 6Fw2nwPmnu9ENqtMNBZpCleP5xtBVThL93Ws0toD5O+p5456iFQhD2gYegt5BUAxCafN7hz4=
X-Gm-Gg: AZFdTZePoqs7p+IofQOTwYUmr75b9xx7hp5hUp3Yc3AvjrEqn1nPRxCf3CohSSjbcKX
 Ky/l3P4dOAMafthlmc0j3DRjBvgw81/+v7N7aGf1LRBMrU7+WhaLYm+Sdq1yrbpOASBdPOSE6WS
 By4PQgarQEI6NENZKAvRhQdcjUlzaota5zeXZEkK+qUuV+0UTjoCTjYnQ5uFHOIgHhnxjuwUKCI
 AEH9pP38L2pFt4ZHuxj5sIKih8pRlGrlvK0H+BmhAMH1YsETxugmR507poIV4sY2H8eC8fR/N+v
 xooU8sN9q3LkhDdNB/wDA9BQ7XXLYXumK5YJZeoNp+HITZqgNdkpLsEzOgRs6kyk6eN6IO9eb0e
 qbsrfNQBCId9f1IPTf/+/UvRlxfCXWsZnltnUrDEq/csi0rpBUXpUxPVZ50wra3RGnvaZS9gOmg
 ZgFiq0q35M
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id
 98e67ed59e1d1-3bbf479e3camr18482140a91.4.1798693027475; 
 Wed, 30 Dec 2026 20:57:07 -0800 (PST)
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id
 98e67ed59e1d1-3bbf479e3camr18482110a91.4.1798693026905; 
 Wed, 30 Dec 2026 20:57:06 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:06 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:26 +0530
Subject: [PATCH 04/10] drm/msm/adreno: Use a separate Gx rail for the
 secondary GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-4-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2934;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=SXtPoAYjug3TpaGfqbZqAbYhalHh3rCgLDga0nvDCdM=;
 b=4mSJ1b/o3zSonW38XcezwxGObsb2lXR/bmik93hv6vAfe+1TLKF1xxeRnJYG2YBxdpUsjTwKa
 jNJakINXiRoAQnSii9BRq6dWMllI6F4MeF3bBKHzhgdgWmEnRW6ktrl
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 0cThUHz6W9iNuWXXPbSCnNDHyCg31ZgA
X-Proofpoint-ORIG-GUID: 0cThUHz6W9iNuWXXPbSCnNDHyCg31ZgA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+hnELj3UOCwN
 yEMD1aPA2GDARaqIWzKpHVih9uZIm6YV0z3x9leM9hjTI+B0Urek3LEZlXl0AdmbOOK6GA9EGbr
 4ZbghE1eg4+RSLTD0h2rxyUvXIClNmI=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35e0a4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LXkXdlcFWqOJCbLdE9YA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX6EectJqagYOu
 reXxHD+RFyQkozuABOhnx/pXgpC3NNrW5OuIg2K17DHnTgpk+fZZUJbdoWT9Iqwz5XVfE951qbA
 8719bAH1qohKHXqqiKnrkYlPXQe4Q/1lfQ1RAW7jbpKntnOYMmXbWZGMFPGEGWfMubdau4gOyF/
 QDHKNhXCWFHCnVl8hASxizeBQ/Rx2xTqGzNaxWdFcsTctNS8lRSLZ5Jvoo1h8+wpqZrKJI9resF
 nFqykpq7s6s6MCW9ZbS5uR5wWhAlNwU+PkvSuAQgJSEbrdiRiKnU/VH1+V49nMDDnUY4GrQVzCz
 agFaEn+AhdMIqtrUb8XTNF4ND8ewCTBCdXqCYMapySSWT8Hy8p41TOZkMStFxuuh4sGJV9IVS4Q
 65SdlayH3M2W0BpxBMjn1wk/qaGAq38lbKVSv2ChgZVF3Ic5+QZIKmXBDDPERIIf8Row0pXIayS
 nNfmxqjpie77SDxfmZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The GMU votes are always built from the "gfx.lvl" Gx rail in cmd-db. On
a SoC with 2 GPUs, the secondary GPU can have its own Gx rail, so pick
it based on ADRENO_QUIRK_SECONDARY_GPU.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..d62f900d61a1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1829,7 +1829,7 @@ static int a6xx_gmu_rpmh_arc_votes_init(struct device *dev, u32 *votes,
 #define GMU_BX_MASK	GENMASK(25, 20)
 
 static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
-		unsigned long *freqs, int freqs_count)
+		unsigned long *freqs, int freqs_count, const char *gx_id)
 {
 	const u16 *mx, *gx = NULL, *gbx;
 	size_t count, gx_count = 0, gbx_count = 0;
@@ -1842,14 +1842,14 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * Targets with a third memory rail (BX), in addition to GX and MX,
 	 * expect a per-corner BX vote packed into the dependency vote. Detect
 	 * such targets by the presence of the "gbx.lvl" RPMh resource. The BX
-	 * corner is matched against the Gx rail level, so the "gfx.lvl" corners
-	 * are needed as well.
+	 * corner is matched against the Gx rail level, so the Gx corners are
+	 * needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
 	if (IS_ERR(gbx)) {
 		gbx = NULL;
 	} else {
-		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
+		gx = a6xx_gmu_rpmh_read_arc(gx_id, &gx_count);
 		if (IS_ERR(gx))
 			return PTR_ERR(gx);
 	}
@@ -1905,6 +1905,7 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	size_t gmxc_lvl_count;
+	const char *gx_id;
 	const char *sec_id;
 	const u16 *gmxc;
 	int ret;
@@ -1916,12 +1917,16 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	/* If GMxC has levels, prefer it as the secondary rail for GX votes */
 	sec_id = IS_ERR_OR_NULL(gmxc) ? "mx.lvl" : "gmxc.lvl";
 
+	gx_id = (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU) ?
+		"gfx1.lvl" : "gfx.lvl";
+
 	/* Build the GX votes */
 	ret = a6xx_gmu_rpmh_arc_votes_init(&gpu->pdev->dev, gmu->gx_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs, "gfx.lvl", sec_id);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs,
+		gx_id, sec_id);
 
 	ret |= a6xx_gmu_rpmh_dep_votes_init(&gpu->pdev->dev, gmu->dep_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs, gx_id);
 
 	/* Build the CX votes */
 	ret |= a6xx_gmu_rpmh_arc_votes_init(gmu->dev, gmu->cx_arc_votes,

-- 
2.55.0

