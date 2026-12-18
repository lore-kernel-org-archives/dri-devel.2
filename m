Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4F760A2604
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPEgHgnW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33D9C10F298;
	Fri, 18 Dec 2026 23:07:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F0D410E0A4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:04 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJa9di1558368
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=; b=jLLu3OrdzOBfN9Z2
 mcE9c8iHAvdjXH+oiMHaRrFtXt7jw4URxIffzK2to+TOEodk9Vmyvtw8zVliOO9g
 Fz51mg2caIFPKpAF6Y9BIS9q6bSqlAconP9bRJdwsTwe1W7bBBMhUGEgj+CvEYJp
 yk/zTs+deIYQz/1QLWxadTg6bHDu/GIqn96aROlzCtjnX1MsZI+htsvH9e1OT0WI
 sGQlGuwLamh8SLa/9wlAtdWOdKP4PQd4aJH2pqcxO3ipxvfTIgYID7zsoZ71mo3y
 iMZAQXD0pZwBkbpDzouWUNCs8DZ8ACiPEe3FaHbyaHwKNi6DBSFaNMmdnhvq55xi
 FUOTeA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kq5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94e82c0d587so438923085a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635223; x=1798240023;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
 b=XPEgHgnW1u3Wwaa2lkfiC7xIq3nZqvcehU8bGbA+0CAZ8n9qO4vD8pdNKe77Xrb1Z2
 i/G/KoxeGwoRPMep7KXrmpn/KDrHNyma41pZp5+v9MLI01HGbUQHIEXt7kmd21SlIYDx
 HdH2KDLICp2jfzNY/k23m0L95T2HcYNp59KV/1q70fOrXMQaDpmSL+5RWg8L53us6Rf2
 okWlnppfyd4mB2oDLNv4VJfSaWPm6iM5pHzQk0ta2jkgks0dQvNpSzvgaGSOHXvEJt1L
 ScVGRktnf0NLOvmWRgPlnTa46o6XhfVedOSZDvF/tP2Zziehje3XPp2XBLvuSWaBiCbU
 eysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635223; x=1798240023;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
 b=vpO0/uHWO1dg25aXR6nITzh/GSLPjVxxEwbdrWjqHnGiWOC+1XFga7b/zh/7d539qZ
 hVLKlcFocq3NyLRkT2UdnlbViWhdbJo2W47+6trdkCWUSmkI25YEkx1vpdz0jUX55orv
 1k5x6L1zo8HZrjFD05GWk7shXvnTUMy9yon5y52JM/ByJF6JRBUY0XdPrsOf7xe9VzOz
 b4YeMP6qgS298slgrWEiBYplry2ae4WsoUJRBYeSV8WmkArtideEQTrJLmyKheqh0nTL
 KxoxvmckRANPT1JtFJMcOUsuUP5VBMj36K7nEZDu2hvokSHSzLJABR/jdY32W2pVkXqT
 aj4g==
X-Forwarded-Encrypted: i=1;
 AL+hErGz5a1OtLN9aBhkmaY9pVXN+u0oO+PO9NkR/17DsHDa4wKDgudaQqTi5VK/pDTvKgncNjXalFmDFQU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHewDYrTbb4BBSzq90yqzFMfxjxNfME+n2HROF0Ykk4Yt4EnxtF
 arRtg6seZoskzktauAzfJpwlqwMf9kqoSwFHy19jgLF4klhGDXqZJiqweAnuUyCsFI4EzRF7ek0
 B7KjLtbp4vaAGHm//iwkscXbkqpH1hbg0Ynpi/tM3I8kbOQ9AVM1nD0MPWh0opbdsUSJqTQA=
X-Gm-Gg: AZFdTZfPAdPa72hGffEwiywOWFdjZS5FlcaRFOXXz8Zn47r2Zam3FMOZ/i1n5Vg3Bvj
 yXo6EdlZjeWmRM3A4XG0dGaW3oV7mDmg+/cvtFVy0sZ8x5yT48K+I22+Lo0mNDv+M8R69NU5Pgm
 9BKuZdLzuQEjTgmhaOVxAVhi2URocMeKKfWNnLoVhmcFyOkHonUiqINg5X/dneNU/MaE35HBIor
 pZp7FSiMm7sbNauMwoQ9pA+H5CsucAE8ffoNgPF/skQOq8blRGncIv/uBCfjs+0mddZGGITKkKd
 SZ4K2KpUClAQGOqv2chKB33k6Gd9re8OYQJfvh8a5DNUGd/Ple2NpJB8NtwaQG+yFRmCJZvMFlL
 4iaUztwHNT/nz7Wc6g6Ie+5pxjiSsET0Bo1Rzo4En/+n+Ux2jCWKQmbwbSUCgtxYBZanAYEJiqm
 fkIzf6PKcUZKSQS0XocveSE+wEypw4F7DrX8UgeqZ5YN8eEQZ8FhRxHHm4dV+thB2K0qDwt7p5
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id
 af79cd13be357-951ddf94b57mr6739885a.69.1797635223252; 
 Fri, 18 Dec 2026 15:07:03 -0800 (PST)
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id
 af79cd13be357-951ddf94b57mr6730885a.69.1797635222718; 
 Fri, 18 Dec 2026 15:07:02 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:07 +0200
Subject: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-23-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Tjk4bgRhm1fEU1XqZtkHhEiBKhgTbEk4i3DxqdrF6c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqv/InYi8Zfu3vk12M9moGmPQf7fdMAoeQp
 cdNF1lGZaGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1YkzB/9ZZgDBqDXYRJGMdY48N10cDNJ4msyIF9nqDhWAYH/vjp1Kb0Wde6KFMKGz3hhsWkBqiJN
 H8uDeKzC9jHNcKAngkgUjnwu1NESbxt/ASNCx7UkMIlNXktJRdN5U/CvrSq5lj/Fem8zWkg9/Aj
 SI5thUPzHXMnyk2zmj/jABgmuAylyN919vWe6Py4HAjE+56KaQJQQiaLvWcU3rnVcRNqPyjX5EH
 9zzPll8SGDWpocfPw6VdpQF2Fxcct0XV+IlTMnUDVCb7asqkCwwiOMpXDYgr10K+eo/9Dnit7mF
 vUWG1hNPHBbRRvPYNUAzYZ2D/kpTUFuHnQyGzjfslPi6XN+c
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXx/TQ/SfkPB6t
 g/UfKgPmDdwy3RkFih188FNds6eQdjz+uJeZLgf6H9C5x08RRpmacVlUjJnasLY530ixR5qgWbF
 UAg+kFxmRB94AUfQAh87BssdUGci9mQ=
X-Proofpoint-GUID: p_8nS1f56u9ZhZOQ2EpR4CwaD_yoKcaZ
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc98 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=1dpQuRqhQTZw_i8E5dYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0BVfEtcnUwS9
 DWrK3GvE3Jvwbvx7Ern/szC5t6XI2rcS3i6pqN2TUPRTnNcsNUow2+FfcZgyTrPBRrlE1iVZGjF
 zmxhUdGV53Ni8nqInR0GxxPryZGYLIPU9yQU2rpDD5hVHRQR9PJIu1n0Cb3Clpleula/3vaYoma
 9RFJJ7OH/wJ/jumjxGYNvggLiKbGkyS4dtEO+3RBPtEx0OTH0E9PcBJuQ04Ei1mjliHW2n+hGlZ
 FoDzBTd25a8wbGJUSWZtynMgEheUX+MI0HWFEhhnJgfBNZlCS2nfnNi64K/dusM+OcKCtiwjgVR
 99Kn/FyfRCmS+B+JJ9pNPbqWJK0u5MCvMk5DDr+2MYBFyW1FmC9hmO/cFz7sD48AWxY2ECodTTF
 /f6EzENZWAXMmFWPhb+dyEjcHwojZVyi1vO5XFYr8Kuw/g36oEYhFKxy7Glgd9afQgQwaXo4Fdq
 nmymCy3OQRLUe+pb8Fg==
X-Proofpoint-ORIG-GUID: p_8nS1f56u9ZhZOQ2EpR4CwaD_yoKcaZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
fuses its open-loop voltages. Skip reading the quotient when the caller
gives no cell name for it, so such rails can use
cpr_populate_fuse_common() without declaring nonexistent nvmem cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 658c4ab38c51..35724815147f 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -147,13 +147,16 @@ int cpr_populate_fuse_common(struct device *dev,
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
-	ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_corner->quot);
-	if (ret)
-		return ret;
+	if (cpr_fuse->quotient) {
+		ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient,
+						      &fuse_corner->quot);
+		if (ret)
+			return ret;
 
-	fuse_corner->quot *= fdata->quot_scale;
-	fuse_corner->quot += fdata->quot_offset;
-	fuse_corner->quot += fdata->quot_adjust;
+		fuse_corner->quot *= fdata->quot_scale;
+		fuse_corner->quot += fdata->quot_offset;
+		fuse_corner->quot += fdata->quot_adjust;
+	}
 
 	return 0;
 }

-- 
2.47.3

