Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4576C606A684
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDda4F1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXqfjeNV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7854F10E8C2;
	Sun, 20 Dec 2026 13:39:20 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5F5410E181
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:57 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9wQQS999862
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=; b=pDda4F1roXsTol/i
 SagbluHjdjFpcdAIHzXD1hceOM3Wn+fkH6LRq+IrVg7UnOWvgbHNeKJI9ezXYVKS
 QIbscshEHF1MRdhNfOKrvzelIVyCss/eOaC2Ip+uBFAu1TO/6DHJfAvJntADlFTY
 ClDsfjmyXyCP4Fq+Yn+zhNSyEpdlgs/q1y6CBT9Kwsd4jk1JkShqT4c1hjN8QSwR
 6BD3wgITzJhzBMCRDkFTqM8MAzkej1Cqx/MnNJdL4Ftvgqk5KXwurE9SHNG1DQW3
 gnkEls1SYeAoRTM6DX+w96LIto8d6xblIvt8ScBQVdoLcSYmIY4MnpW2+lZ2lkI1
 hAJihQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk581-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f2283d705fso1109411b3a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773936; x=1798378736;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
 b=PXqfjeNVWHP7Qzg5qGhIkSHSWJRczqRRqpRA0UUiQpq30luls6OgNBn6kI9s2b0YYl
 ijmUQk/n/jSV4ozpAFX/QJa6IyuiwRbW5x/374gl1hEvPDNw/UTI+tSjMIQP1zEY7gb5
 GRsna3zO/kR3FkGE0WHn877YytaTQ22qjqK55qYBqTmmZ9r4qlzaJHj/10TUqr0nMRWh
 wuZmbl2sW4BIbVY7iFBjNKwvIncYeBA52DB8kmJM4vyH59HNZyJHwqjy2dwWXu7KPrNa
 JZKVPYuUxNkCv9zWkjPQcAoFMIrIqr1vodbWRLUR47jFFy/hVlk+DnH81gfoLGtRXOjR
 UdcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773936; x=1798378736;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
 b=eBEmn5dhCxY5eyRPw3WfXMrilUPzJfDlgPLAGftfrp2RoRFWLz7UHvlTzxRPxAPr4H
 1uy+Z9AAYZygmKCYvogLo+4Mqsv3N1uXNFsZXfiILb8eC4OBClD8v8hDXKqxheilqjh4
 xsT+IiuULjRc8gtOQ/YvT1rkHTxNtB2W8LEfVuusULKIL5/Yrq7FePn9mK606M2+byLc
 RoLKMep5+yMHSLwlL52LulnKApXnemyrd/Ey5KhDeU0Rl80iz82f/p2q6IMy0npVJ80W
 iB2MWNCASt4WAiOSmveHO2UE6vHrc9u2FgQIbhYUuugA5WIx0TGYiVtWvMAi7R+lh2NE
 VYqA==
X-Forwarded-Encrypted: i=1;
 AL+hErHocKq2t+TyfXuYlVz1lG96zBWjeD8ld6mVC0lcpL1zpC9Hhb5IcAK1VKW1uoxxdAvuqhvYvhcjeMc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEoDA9jbe+6q9AYOXnjdvz6aBh44F7WRaRm5tZPWQ+hiaTV53Cy
 UDDhliD3AyfcdRrfz2jpPIWKVPHXREIS8DHnPZcuro0FqKOTDoqcP8TY5tcrRRDCNEFoQXzRHOY
 26c4idxfjyW6codXiyrMfAfGGpY+5jzKmKCfRnn124Qgu2THVYSicdPE3Y/L/POUVir5g3fyHuZ
 6U1nw=
X-Gm-Gg: AZFdTZftbUOMeXboWl2YVYnq0EVf8RahpkENDd2egpsc4V7o493YV1De7Y+bLDdRam7
 udjpbe0+4hnPYcJAJRXzuNd/4tTm8RxXetJrnH8ANuXXXFvT2N00sYe6UpJwAMOitemur4+FvYG
 VzBOcJnwkErWio3GUkS6+KU5vhOLdL0I0GdU8x1D3CeTqrL8vtjn0xogBfd2mYM8+M1pLy+zMEm
 1ZQS3rSu1Nz6zuDXEbJiIbfZHPRedwBjNxmPkcA1rPjd+3mxLciciCAp2FfdIePu3uuFqcpDOOm
 lvzP7sdmr3IG1mDFTPGWwvu7lXk39+YucG4d/VYnpNLsawPI2H7yDQl/FWyIgYRswYN5VP5L/Gl
 ux5iqq75GO0KhfMXnbd6vFiwbUh7UkEsnTBxWPxN0yLmeHLYdRliyGiV/R7NzLB/+RKHpcLXEWs
 3KrGuv0UnCviahiBj0+v3J
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id
 98e67ed59e1d1-3b9c51c6e8amr2460075a91.40.1797773935701; 
 Sun, 20 Dec 2026 05:38:55 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id
 98e67ed59e1d1-3b9c51c6e8amr2460062a91.40.1797773935223; 
 Sun, 20 Dec 2026 05:38:55 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:54 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:17 +0530
Subject: [PATCH v2 06/15] drm/msm/dp: use DSC transport bytes in the TU
 calculation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-6-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2746;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=pkhHVgk8WGWJs+lpPP1VS/NbaAllfFL7pMklT+acBsE=;
 b=6EkAVNSYSpsVN+VxVoi7k6mxK5RfIAa3jQuTiumJQXM05OQRTk5w3SJSv6EQMn3qp909yTW0N
 1mFkrFF6E3SDwS6/5FrCgbAYBTFa2IEi9XizHq4tk3HQUPt8gYSTEwp
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX0wsyXp1G9jL9
 tGu5kjQ6wkj2cD/qS9uMYEhcrU/GM4InCCC1vu/x6AsMW750PH6SeSFGIMuTbU3q7OBs5iKNNEO
 3tzk9yqhs2jed1f/I/cZQMI2jPaw3YS4fFHEMIFiwD4+bvk0K13aGl/2Z1weEzXSm+B8ixRto/y
 wtKo11fjhMMED0sSv849m5pEXJVgNWPo9wyUamz/mb200iZF212gGu5Vj0B1g3vUVSmirb6ILQ7
 eWQub4lHrmCtrsMrbRtdfAAdYZC7HvEH16zse3AyRWH5fgDM0e6jB4pXuETZ3LIKvPf+84tF3iG
 zfU2QGGBtMi6B81zVER56CLXSwNkiOTC0PeQhMPHAa3sXTY6XM/UuI52bXDDiqPxHxscheUIQmm
 4NgC9s4yady3Ho5+cfPuuvQIGF8Liv53R7tw0H4VR6bTpprnfWaEUMSkUIVWyLLKcL5e4oiJprP
 CGiXav4LdhZ4TKJeZ1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzf1SV4SR4pjo
 EnX+Q9q+MgHdhlblMWp5qFdx9Fu9hWkmcA6frqpns3TzS0UEMxLleM+8WjZXZ35HtSQfkWoClIw
 W1E8EMwsUwnReQZqOObBDxHdvu341wk=
X-Proofpoint-ORIG-GUID: LQzq2P1TvhEzxtHRQqBuBgjU9ji_z9Q5
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27da70 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=oMKn0NEuG-ROcJ3CQuAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: LQzq2P1TvhEzxtHRQqBuBgjU9ji_z9Q5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040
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

The TU calculation has to account for the actual compressed bytes sent on
the DP link when DSC is enabled. The transport length includes the slice
payload, end-of-chunk symbols and lane padding.

Feed the byte-accurate DSC transport length from the checked mode into
the existing TU algorithm. Represent every three compressed transport
bytes as one synthetic RGB888 unit, preserving the exact byte demand
while reusing the established fixed-point calculations. The uncompressed
TU path is unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8a6c600b1242..de0aabdda68b 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -23,6 +23,7 @@
 
 #include "dp_reg.h"
 #include "dp_ctrl.h"
+#include "dp_dsc.h"
 #include "dp_link.h"
 
 #define POLLING_SLEEP_US			1000
@@ -103,6 +104,7 @@ struct msm_dp_tu_calc_input {
 	int fec_en;     /* fec */
 	int compress_ratio; /* 2:1 = 200, 3:1 = 300, 3.75:1 = 375 */
 	int num_of_dsc_slices; /* number of slices per line */
+	u32 dsc_transport_bytes; /* Per line, including EOC and lane padding. */
 };
 
 struct msm_dp_vc_tu_mapping_table {
@@ -900,6 +902,17 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 	if (!in->dsc_en)
 		goto fec_check;
 
+	if (in->dsc_transport_bytes) {
+		/*
+		 * Treat every three compressed transport bytes as one synthetic
+		 * RGB888 pixel while reusing the established TU calculation.
+		 */
+		tu->bpp = 24;
+		tu->bpc = 8;
+		dwidth_dsc_fp = drm_fixp_from_fraction(in->dsc_transport_bytes, 3);
+		goto dsc_timing;
+	}
+
 	temp1_fp = drm_fixp_from_fraction(in->compress_ratio, 100);
 	temp2_fp = drm_fixp_from_fraction(in->bpp, 1);
 	temp3_fp = drm_fixp_div(temp2_fp, temp1_fp);
@@ -925,6 +938,7 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 
 	dwidth_dsc_fp = drm_fixp_from_fraction(dwidth_dsc_bytes, 3);
 
+dsc_timing:
 	temp2_fp = drm_fixp_mul(tu->pclk_fp, dwidth_dsc_fp);
 	temp1_fp = drm_fixp_div(temp2_fp, tu->lwidth_fp);
 	pclk_dsc_fp = temp1_fp;
@@ -1506,6 +1520,13 @@ static void msm_dp_ctrl_calc_tu_parameters(struct msm_dp_ctrl_private *ctrl,
 	in.fec_en = 0;
 	in.num_of_dsc_slices = 0;
 	in.compress_ratio = 100;
+	in.dsc_transport_bytes = 0;
+	if (panel->msm_dp_mode.dsc_enabled) {
+		in.dsc_en = 1;
+		in.fec_en = 1;
+		in.dsc_transport_bytes =
+			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes);
+	}
 
 	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
 }

-- 
2.34.1

