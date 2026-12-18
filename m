Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8000606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmYebHyf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DDB610F280;
	Fri, 18 Dec 2026 23:06:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E420910F272
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:01 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQXs32144152
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=; b=Sf1dsWhhw2BKIMkU
 zXqyQqazkJiWyqq0YBkv29BvU/rB3rIX+HoarS5ilJQjF8uFZZohVOsOPb9WNi2X
 R8+HgP8ZnVIvzL1qQLAC9Koaq6ygqZ99RhCr/6EhcO03laU2jA/Jqmx0uqugs04V
 agL1xtzkPspLLGoeEg1CH6sJH/NVdbhI1VmnJ/iv5fvMeq/SDssMPwosEJpw1kSa
 o2/s4sMQDwdB5x2L+YbFkF0OX3+AqSWEu44HAdWluA3xDfH5ltyPExLRD1E/kECC
 9j4fLJJjY5R8H7jAPeV/hm4nesLJW/LHDsW62bmJ0wDO4l8/laPUQlxVejoYNiGF
 hyUA8g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1ekv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:00 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e0ee0db35so2028387241.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635160; x=1798239960;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
 b=DmYebHyfvDQswX+dvDPo3Pkev04An4duQekeHz9UKjaa4V36ZTZZsEy2JfTaf4zswQ
 d1No8FLeaOygS8d4ojzSL39cKPB2UnRcFx+qTRqgtySTv7nwPFv8fIMiWTbULFHwqUhy
 r00LbDUuXnnwA7FuB99KFWh5WWclM07OZ+kGnvoHKjQz4KBMBudImr9pTf/T+oLTzkuv
 gM2J/gKQF/C55Qzz7XkEZjyyT3tjf0k1H5mC30Ej0DQGu/NDWlQCgIBrvSjuKkEfz4no
 UCiz+0sTWQdYMDjxxNjr2cdtyA0pYElBPYMKEuHpGxl/DDwgme/9yjbJOGJyCueAjSZJ
 /XEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635160; x=1798239960;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
 b=ylK1wFlXssecsNUDLRAxwP2uAHtyUteB391SmVZ4b2Ph4YmN5uRGfC13xF/kTJinU7
 5huxpqgHhQ5yUy2BbbnXmeiQI9O7p/+SHmZ66jpD8AVuB8TJHPf+H5PSCpHAoBRfWn2A
 faB38hhoK1l7O8t4FG2FWvBq0iVFwHmpzqyu0UAmydlebmEO5g0FpoWrKNwDQsF76vQX
 QkphjygGFH/wVYUk/4ihlPLFrMUvrmzgp4XTgr9Hixk1/D5Gn75a47Uirh/V0352+m0G
 vgpe6fMUoFRziS2sSAjF/bRZz8pYcJnbICexFvIcDHW4Jeu00tc6pVQlNa9NVKmJnA4j
 zqRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFluUNlYHJvssbQy+mSlAJA+JtctpskXGavxM/wBCFusAU+zaZ6zP11b7GJc2JvWH143UcSXtVagAc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEOD1h+PgC8POqFq3BjKrLabtcNqQItc/8Chvpz9amlmAEwpB4/
 VP1RTeCpLwAOlgsRDfz7KmrSOOMjue+mJDAIKyWPYQdt1Iy6GCV9u+lI2V5MbbSoDwgEMAfmbGV
 LzqCaz0M1gARN2EUOvTWUcbJcHKX1Lyy1h/RXqrHNp+f7Zsiws8zRtHwx/ns+3+CndhzXQ4E=
X-Gm-Gg: AZFdTZdOiNDDP+ZFGeXF/LDADQfcqxr9Q+VrFp4/m5YyCrKGHcly/lsKfrBOcrorzay
 WXqvFycmmjMAEOgARS1qD2LuWiOXTjX8npC3bQUUewQt/xT1wx/c2H1yc5QkikmNzIjPFx2o9N2
 HPa/NOOkOka4j69gbWQNelob2hH8P0J3W1rSIJy/RYCvz7xDL49k+ciyj5iwsa13ro6xfQPkOo9
 ElObygY9XRf8RLdfHnjfghODWf3MtKXncZDoaRGaDUW9bB4cgqKL1lSipvj1PAw8OK0NLl1XvIv
 TZzVxwMwVxlRJ/DFAWgOYI04i2z9fpaUUOQ/Un3LzFIICPFtJdwzLH/dmIBhrocdmiw+YxcClRC
 ymSPLvZ8XbMkzPL545J5tooe1JCxBcEiCTxMbwXKHLhcuWVnd66JOxAALq0S/tXqUwt1B/hJFJW
 vxmAWWI7KOyNjg+LMeIiZX1hocHh28eKsGOGGJNfhdSf08eCvwFs9Il3KynJHwdUfLO/PhpVO1
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dd908e7529mr58871137.22.1797635160220; 
 Fri, 18 Dec 2026 15:06:00 -0800 (PST)
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dd908e7529mr58848137.22.1797635159780; 
 Fri, 18 Dec 2026 15:05:59 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:50 +0200
Subject: [PATCH v16 06/70] regulator: core: don't fail the last step of a
 stepped voltage change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-6-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jXAeor2QIzhk0/cmusOznvjipP/25X4SuVgP1wltsew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwggVpgSpDNEbUU7erDhqFUGMMt0yK0ZQMkD
 5KxeBysjWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IAAKCRCLPIo+Aiko
 1VfqB/9EC8Ai24WWnBzymBEZ1DKr//gAHF200cifd+OqotXZWPly6wCxALV9LBul25TXuXY1CsI
 dnc43+95S+OsK14miaXMa0Ucz8YqezLHGTRhMVFCeAYBFv1I8GO29jhrQziVqDt4yA3Mtnw24Up
 Nv1U8MoPCnCahBwLSGmhlbzp4o9mAnFe/rO1dWHc/ntJWZHcFjUJc8cjhjEffT2TuF9KGOJ9qZ5
 zEF1/wU0BFM89ft7NDcr+S9Jj8kxu/QQAljQ129PY3trzIL9/BNbL7cYCyqIU64PKFA/mI+/9CC
 4gQ7/gG7c21ARk5PsWFSKkF3TbtXImoTA3XIO7LLYDxSU67A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc58 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=9sDjWJQSyPGzc3SM-MkA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: cCu5jOCPzgrcbY-jEH6qmTivXpdgaGTQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0aONmP2k7Ult
 GUySOoOx4oc006cbiuxODQz83QhzSLljxtzOPV2JDyENs+V8/F3XVh1x9Vo6ZT7fdmm/5n1bkxP
 r7+sewOglXs8ArRw9g+bFocvGKXm9xA/IizkZgHqjqb2chjjxbV8WAGZRTWlzbtNVLZbiLEWBKx
 iVt32bzEine/mCKpHU0/ecIUzXi06STPYtPF4eMpoa/HX1NdnOCn3zQHwjautk33R9EWhErLGPa
 xhVSVEJRCe9toa2InCuB5pfQlqy358p9hquPunDBjMZn/Wog/jzLAhDbna4rqELYNTcpoCyy89R
 1wXAFySvfEckLrjuRhUQOgikpozjR/s3ZWUlDsmvUqbJcziECcYp+qXZ+rN/0T33ert8/bMTLFI
 Ns8JcuCUgCq2Qpol+0SCplnxQBG3r0pDTooiSgjj7Lld5UhPPls5RmIh251OiJ05AALuZ2nT9xc
 XU1/xgVRPW9CCSNAztQ==
X-Proofpoint-ORIG-GUID: cCu5jOCPzgrcbY-jEH6qmTivXpdgaGTQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXy3sLv5rafqGK
 /aZVDvSz6liM9uqtYOzPGe27FtO9Zfk/ZDZGFDrTCat/NZsg016MLMyDneY068U2hSCgQQZ+Qet
 chYBIfsR5We3wgrW04DJ4/dIU6IA3A0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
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

A voltage change on a regulator with a max_uV_step constraint is done in
steps, and every step after the first has to bring the voltage closer to
min_uV by at least max_uV_step. The last step usually covers what
remains, which is less than max_uV_step, so the check fails right after
the regulator has reached the requested voltage and
regulator_set_voltage() returns -EWOULDBLOCK. On MSM8996 VDD_APCC is
limited to 150 mV steps, and every CPU frequency change that moves the
rail by more than that fails after the voltage has changed, leaving the
consumer with a wrong idea of the rail.

The same happens when the regulator settles above min_uV, because its
selectors cannot hit min_uV or because another consumer holds it
higher: the step towards min_uV falls short and the change fails,
although the voltage is within the requested range.

Keep stepping as long as a step brings the voltage closer to min_uV,
also by less than max_uV_step. Once a step brings no progress, the
regulator has settled: succeed if the voltage is within [min_uV,
max_uV] and return -EWOULDBLOCK otherwise. A decrease to a wide range,
such as (min_uV, INT_MAX), still walks all the way down to min_uV.

Fixes: 10dfd36f0784 ("regulator: core: correct convergence check in regulator_set_voltage()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index d65b75c48006..4b030aa127d5 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct regulator *regulator,
 
 			new_delta = ret;
 
-			/* check that voltage is converging quickly enough */
-			if (delta - new_delta < rdev->constraints->max_uV_step) {
-				ret = -EWOULDBLOCK;
+			/*
+			 * A step that brings no progress means the regulator
+			 * has settled, possibly above min_uV, held there by its
+			 * selectors or by another consumer.
+			 */
+			if (new_delta >= delta) {
+				ret = regulator_get_voltage_rdev(rdev);
+				if (ret >= 0)
+					ret = ret >= min_uV && ret <= max_uV ?
+					      0 : -EWOULDBLOCK;
 				goto out;
 			}
 

-- 
2.47.3

