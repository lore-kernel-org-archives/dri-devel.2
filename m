Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3491606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ek3xLUsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2569710F289;
	Fri, 18 Dec 2026 23:07:02 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 373AF10F278
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:39 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQXBB2144153
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=; b=orcjrAb1wZo86r+n
 MSwZrSP/d6thgd6mR/coavvm9mtJxGHM7553eX/f76eU+pAOddZYhSbwZLnMtmS+
 d+cv0b7mENzTWIEV/oIGSRN7uyVKaY+/ZMgUDuuijgdOHK5vdN6FiZbbbyXEPB2m
 YTYLGpcqwnW7vKZIv9AyiqVR+IdyCe3IIL/nk27vwmC0FEgQx/M07eNIziwIGuQ4
 X7OV+0ms6+P1hD1vMshrYluIuq7c8ihz9ah7yFXJ32wAZLhNMqN8ErCelx2HMlHw
 Zsl7FY0Oz0hAWP1C+MY6fVOv2UP+HajObJ1+09xpdqidpQi3WLaCvSf/iUDh2Ra0
 IW76DA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1eqg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94c92342b0dso350220885a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635197; x=1798239997;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
 b=Ek3xLUsnt8EnF1llZ/n+44m2UsgzdSolH6FZuMGXWjoAuRBooYSlB4oK0tSOmqZ/VF
 f39iCKOHcgSltuRZKBfNzeGkO2/h7YlZujcAckglifWFa0q2KZQbYBzLdfPkfNj3T65T
 XBAVRdcejZa0xtI1DeAJ5Rs0NOdzHFrCkpctKPCw22f2IJ5IHIooajcMmuK9D5vz42Wu
 ZNfGGuvSj152zBRoC2MFNesNMIqxwy80w48wnvggp0vmzWtf5bpFIoO/+y2lzZPoZBY7
 guM0hy+P1c3w1Kw0AeegRc9QD+oi7P9Jfl2KcQmKMcWKSmddLqMEpAp/q546ICi+0FRY
 W7Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635197; x=1798239997;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
 b=cSLH8U8oKcMPeeFHjrpz56EA8r2GgqcOSltdCMvj+HrCsc+ko3n4aubAg0MSVmOycL
 31i/crw3tfKsHe/r4S8HP6bLuveQ/fyryW8osVWiGfRcM0EQ4XzF3Y4KPP3/jlmKlcll
 LRjshJX6ysVw1W5KgiACGadVWtTYRqfrbJHeJovchyoL9J/McKznKaLmhgHz2959hWjm
 4X1A8R35zRW71lUBMR0nHtR3puVRInFsM8/bQBLNBWa8MZUMDpiqBmEJuO78X7+AjXop
 5oGxE+5DB9yieDyi+Mflw5+BZwrKWjCHpTddFrxirZbTXaQpYl7s3KHHjxpNcSuXNEHQ
 uByQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGG9rHas9Px8TMGDPONISGlM1nT2d9Ygxbq0hL56EDxm38QGSqlLi0CYi5AFP83kxbejQupIxgEHEg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUXMOE9jVm02JEVuGtGFwL0DWf8bZTEEJk+jpAKeKwGT9RE7jS
 0sFl/MiUc6V51qFD7HZgYGwZLI51xP7TlhH24Ms1jl8xqG0I4fSNcFYOX6+xnJf2bmW7TPLSMVT
 k1e4kshKNguefMKb/YT/bVu5byj2VbOjTlwKT864S+BfpJGhctT8EJtIe/2Q2W3410nrxGzM=
X-Gm-Gg: AZFdTZc3cdjpFzpqcQY6TGLREoY5EVJSGER6cm6rbBPA6jD/86y/k54EJJfkatN0Xj0
 UTWXPyScD8Kk099mX04MDJqpLfFkH4iMWs51MdmBKlg73p67tAtGxLykWd0/zfMfzMikr1Qzj0i
 1xPfhm1RpTvxrP1Wghl36qRbln4bd8pYfFQ/iHoXk60tMpwA0Md5z1UPpzLoE3ago7C1Tx2aqk7
 2jeolISLKuiPOiPT+hUVOYICNv/N/mvIefdSqNcgOkrvVf2Ur05Jab9THoI1btSJ915tCSmfV+2
 XzCqaXx/sIBSw8FDIyxi3N8iozv+VrFBE0VJvd/9C5yWya/pJguJHxryPlxgxNlwjtVcAoPaUDG
 OhpDW/V0smwkhtmhqIIV3ZgeX+EJ5tE/35LQpijYeLNbc5L2kDTRltIbgub1NeJBQ2HXHBG7yyv
 GS7eCEJS3pdHX977cawaWEaKHFk6HWGoYOaQRX+rFvyMVf2/i/RK2HCH1h/7Nw3vBH+OF8fmYM
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id
 af79cd13be357-951dd3c59ebmr10554285a.46.1797635196884; 
 Fri, 18 Dec 2026 15:06:36 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id
 af79cd13be357-951dd3c59ebmr10540585a.46.1797635196104; 
 Fri, 18 Dec 2026 15:06:36 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:58 +0200
Subject: [PATCH v16 14/70] pmdomain: core: don't translate a dropped vote
 to the parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-14-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xe8I6x62GaWhz5V5+Q8GYyqfzK5EJsiClfbsEHPov4k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwl00kDxRt0Q9c/S7nwXzG34IqzNdHJLGEMP
 dDSbySuD5uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1fifCACClmtBXtdySTJWkaWIF3uWcMGj1MSGM/zjwRcuov9YB7xPndhX7Doylb7cjWeQofgo+cE
 rLkD3j0Ya5K2UmyAIgFsA0zzLzAoVZS3//tiIzrIdfUd/bDJJgzDFP50q1Ycm2Y+iaBYtix0AP8
 kgI6YzhRM2SmbiR/xE+JXtXjtVLDsbgoKyyW//ah+azwNHadNLT62Gxny+m2ql+Xcsfrf2HXJJ4
 RS1zFEuC0Ip7H972p/rXLPdC0EKW3f6SPpdmqFo+7IejG5RnZViTTLghe+fVdtfd+ZCwci3WMpr
 YfnEEWLhf/Emso2VxFJ0RrS8Gk/rQhKFTQ5yys3FyZdgpnbZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc7d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=F9ctnXQPxG44Sn_I8uYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: R5A1Z3eS-I7iScAHgys-6gaf8CKgafnq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4MjuByflo98N
 k/1/M+uWkqsjtDZ/1Vgu8rkEbAdT2yhU0bpw8rMuIu3oMqwulId0nUP5Px9MjT7+4bBvN8SduQO
 6En6xAmni/lr9LpfiNZYnwhOf4j7d+Zb2ZXVgZXw/YhqS93QowrrNHgxpAbHUk8FgWO4WCPiU88
 fWqFhc4nEJJ+nEzYf7lkajnZ84sUB3SePnNjswosg+CRwzIjIO7Tw6Dndd9O8j6/VU2rmQMvHH4
 uSsumIQa2A3Ag3I/NQCAgxBfGSz3OTb2AEZTRBCcbFuAtdtZLjzjOa5VC1G8eivPMI508tHxmtv
 4GzkOTLyEEPDqkmbFqyKyIGconUKsc3DSIofO1vpOoG/RFQWHui4Q5PqeNp63qlFEQNsd3Q2HIQ
 GjJkFHMshCL0d0VsklXKcSUhrbn5sZBbsfoBioWF7MTWhp1BvNkrzeYFvZrPppzdYFiffJLwDiB
 vhNiId6syd2o0FIKsFg==
X-Proofpoint-ORIG-GUID: R5A1Z3eS-I7iScAHgys-6gaf8CKgafnq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwO3cfNChYeLG
 saq5on0dIkaGYsURSVXq1l/LjvzmKPNb0udfm0iEWZedKsN0yVeRu28yy8klhGge4ptkvZ3vPmU
 H4PSOrjV+DaKZg8JGSZaHlqkW1xWhY8=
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

When a subdomain whose OPP table has required-opps drops its vote,
genpd_xlate_performance_state() asks the OPP core to translate
performance state 0. Unless the subdomain has an OPP at level 0, there
is nothing to translate: the translation fails with -EINVAL and the
vote on the parent is never released.

State 0 then means no vote on the parent either, so return it directly.
Domains with a level 0 OPP keep translating it through its required-opps.

Fixes: a5663c9b1e31 ("opp: Allow opp-level to be set to 0")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 9c362b4faa43..0545d5c68e1d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct generic_pm_domain *genpd,
 	if (!parent->set_performance_state)
 		return pstate;
 
+	/* Without an OPP at level 0, state 0 is no vote on the parent either */
+	if (!pstate) {
+		struct dev_pm_opp *opp __free(put_opp) =
+			dev_pm_opp_find_level_exact(&genpd->dev, 0);
+
+		if (IS_ERR(opp))
+			return 0;
+	}
+
 	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
 						  parent->opp_table,
 						  pstate);

-- 
2.47.3

