Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8A1606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFFg20tq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d24ENfOj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A25A10EC8F;
	Wed, 30 Dec 2026 18:34:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBDB110EBE5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:18 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQlhY2883505
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=; b=pFFg20tqaq1okzvV
 pDcsvEae1TnoibLbWUVPR/sqmxnWiP5zB86rlpA6x5fvtMJylHd7SYVafxxBt4Gx
 JOabSKYURxCi0BiXIpnJrjk3W3Qf9e85fDsx05/6k2Mav1b7LWQL0JT5qN+kBnDc
 wcH4D3yvBTq4UYV/dKZ9TgWHt1F8/QLYFCe3uxJn4XHOe3eZFgtff09W9XkHulVP
 pivf2TzBOOMXQtVhFSz76Q7Wv/tUmXiZ3zh2eCC+mn28stwKq4+zDuol3yY5Ct9X
 d6cvs5iqBXmvkuJlNR3Vkb6Fc8sXXEaBm++lJM3YNngjI+3DLCsvchpvjv3e1baA
 3A23HA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3q0a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:17 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f7779e3249so69466005ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655657; x=1799260457;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=;
 b=d24ENfOjULWgKRd5kFGFDOJZOTKZ7ZwzRXA4M4gsDYYt/u3GXDW2FDw4yc3m3STvDq
 6Zu2509AcqVejqiDVFFzmwfGmEJFKy5QHxNTXiiKeNq0obKCKZTUta8at8wHGY9q6js7
 dGWsggEIRn2xIGXoP589GgjD4eNi+X8r8Py/Igma0a8wFmF8LmpSIe8TJvzGhEM44DNj
 EBqsK8SwpCiJZeo2rd5LkcsEv3l3k99SUZUF7bRjUfSclxv0SB8dh+TEc5KQwVDmw7Dk
 GDrMfVrhNMayT0YLIaSRBVD3i3BPTAf+aV+myoIF/gXWzTse2gR9aStg8xKQvafOHNEM
 Sw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655657; x=1799260457;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=;
 b=ncDIWdTAHkeQrGBh0oJv67w7FdDBtzCR12pWU6ajIi6qVQouxv7NbYAA5AFIHTcmG3
 AtwMrYeqUAcI4lInxc4K8oIxwySjKnmFktqfAt8VwOG6kGtXrpOYRXmHbf6H/X3lZ5aZ
 VutCfIW46FE3wUO/8lc2fRjxuiJ6tuACyH3WwPNNdWGZpswg7f/sIN+YB562ljy2DxNm
 pcNzzK9MbYppCTCzNY8QmQrBwcP8NtK6ekgbPxFJ92pFEhbfT3F5gC8r19MlTrfjc31F
 aQA2qcHcK0GZDm+/EdheN37Je10nLrVtFsQR1mkS1qtitEI63DhwCrMKNKqXLtA+bSc5
 skgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErErifm7osiN7/Wiajnp375rPift6Rq50lr5kNfM/kmTzPwjv/BbOd0d+2pUx/sJzL9U3tVNIb6r2nc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEddTHnAngIn4F9tgkfuYnbRkkgu5pXauHZnK5bbzbSLg7WfmGl
 xTJg2AGIsNI4s7qQ5sGBS2qSNSgHSBkdL6E53evx8nGXfK3vccYGSUpDZ2cWV5bsOTd4sUg+uh3
 BCaDF2jbzSqCTfGkYRTtVRYKyL6gFCWOePabG1kpIj4VySW1YMvYaYpCvzdS2Bl6bIUbW9nQ=
X-Gm-Gg: AZFdTZcsCNSbDSnFnH3y4mgd9xyMzsoCN+Skoi1JsVDHXdfuM0CTw/xKTGGpwC9T2Y/
 dRaZPt1DMrNvdBOPOKq5CHbAn8teSlRO+IzrhueoBGIpmDFHE3azpoc+iqtwS9bsTZSAAUIBim+
 lXT1qcxcqbwrFDjrOZbiE1KgKjTCkVtuivBEmoMlicznH3qZRuYtm9ZgYOR09aO446UVrglaPf9
 CzuxXLt7yf1YF1C/t+oXpgaviHXPvdSHVHcNkuYbh/08dQ0jpPA4chgUnHmXkUlVwgHYzv2SG2m
 ejFIf2kWK9EmSDkUVX86z1Tqf8oxbTWz475HKjbbEqrU199ZeyA5a0MIuq08onm9AlgKkDq3e/P
 TfUweO2iErkVwVIbTTqeFExykFD3ILmZ03tCDgHl75uyO0NNohwb4eNqwzSnfIHW3sQDOARecRS
 zuJNojA+5dF87TsXPhUZn1
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id
 d9443c01a7336-2f772110a99mr168086475ad.4.1798655656571; 
 Wed, 30 Dec 2026 10:34:16 -0800 (PST)
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id
 d9443c01a7336-2f772110a99mr168086305ad.4.1798655656032; 
 Wed, 30 Dec 2026 10:34:16 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:15 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:42 +0530
Subject: [PATCH v3 06/15] drm/msm/dp: use DSC transport bytes in the TU
 calculation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-6-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=3414;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=wPIPRTndoeixPk73HOj5qDj/yY/it0DCjIJ3IRcbZOk=;
 b=1SJGNazJVoku32RptPhus1eSHn7fBM2NV14VigbGF5iPpEFla+ybOkN7wLAAbu2vGdKcmcgK3
 lTMyLyOqLKkDrxG5BHiuVBStC2kuXT24kqp7SFBZeKfmFnpkQGjFwWX
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXxPD2QmqydoLD
 CRh6Eba//TaPXHFHvW84LK2jg9kh0PdnW6aWWJa0oBFTY6v/Skj0GlzYa7XRcz/LSUi7QuSDvZ8
 rfrULVEAfoxOrjZz66YkmIqDbxwmcLM=
X-Proofpoint-ORIG-GUID: PH707LWsT62rZ8Z1H5Y2JKhfLyfxZx3M
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b354ea9 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=e4A-YHOuI4y2uksrtMAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: PH707LWsT62rZ8Z1H5Y2JKhfLyfxZx3M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX1N+kvXRW4MKR
 wWaoPeVlfyT2SACf39UPhDZUhKWCYNR/C6L0x6JBxngpDBC0k7aEIst/d9C5Fdnhtz4V3x3+zGm
 yn2Fd4M9xXsUA82MbuThaU5Igx48cUivGOyfGdPX1pBNzWKokVq5ME85WwF+bj9JvNFsK2KIFnD
 k1oGeKlitnlx/4ZcaMVmlp9OjK71on8smWaUuacHqHMrTDaKPi2o/YlvG4jHK62hduFVofbfrGH
 j4iew7RCnhb6RisecoqFyWToCElbqxArqOz7fGoKGnZiXfmKz/3zsk+XpvcC0cKmtUTvr8OWxrC
 vTCLFvz0VJLFffxC+1fSZWBuaALG8rulNtbGpYIDkejYMWE2wn1ELFvxUmIn1uOiy4o+m0o7rsn
 afoyWDoq2RUo5Wnej+cgtOibCBQVVvESZcDBs1/W/EOWHWUQzKBsoIxafSH7r0uBvMEsHJdjuUo
 6/nRYFA6+1OnkloNQ6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8a5fc035dec6..d69bb59fe6ae 100644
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
@@ -1189,6 +1203,14 @@ static void _dp_ctrl_calc_tu(struct msm_dp_ctrl_private *ctrl,
 	temp2_fp = drm_fixp_div(temp2_fp, temp1_fp);
 	tu->ratio_fp = drm_fixp_div(temp2_fp, tu->lclk_fp);
 
+	/*
+	 * FEC's lclk_fp derating can round ratio_fp fractionally above 1.0 for
+	 * DSC streams that just barely fit the link, which would otherwise
+	 * make valid_boundary_link exceed tu_size.
+	 */
+	if (tu->dsc_en && tu->ratio_fp > drm_fixp_from_fraction(1, 1))
+		tu->ratio_fp = drm_fixp_from_fraction(1, 1);
+
 	tu->original_ratio_fp = tu->ratio_fp;
 	tu->boundary_moderation_en = false;
 	tu->upper_boundary_count = 0;
@@ -1506,6 +1528,14 @@ static void msm_dp_ctrl_calc_tu_parameters(struct msm_dp_ctrl_private *ctrl,
 	in.fec_en = 0;
 	in.num_of_dsc_slices = 0;
 	in.compress_ratio = 100;
+	in.dsc_transport_bytes = 0;
+	if (panel->msm_dp_mode.dsc_enabled) {
+		in.dsc_en = 1;
+		in.fec_en = 1;
+		in.dsc_transport_bytes =
+			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes,
+					      ctrl->mst_mode);
+	}
 
 	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
 }

-- 
2.34.1

