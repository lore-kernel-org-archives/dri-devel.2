Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DFD606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KiRJq734;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+saUGpi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C685310F95C;
	Tue,  8 Dec 2026 11:06:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8386810F93C
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:05 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88R9XX2100598
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=; b=KiRJq734tJPJzYzA
 ERV29vgZXxFFnv4rgazIWf3awexyFE6DrWF1iOK2iI0qH7p8FccVW0lEO/vI/iie
 WtUznULlM46obHZn9/HM3I2LW+KB2ZDT3nF7DCQONO0prCYfYi+UGMjYagak4scV
 /PxeGcNKb7Zwg8Xs3DH40ZW9RFAWgxgFfWZ9lw3G1ykbmwgAkFqZGbn2t8N3Q8WM
 Ii5yvNTL9wP4choxd5kLCNaPLDYpMcSF7DrPI0FdTgoLRuIPY4wzpkWzlll1elql
 c/3HS2M/+Xikc9rAILAe3Rm7e3ojBDGYWTE7IAKufTDUxy/QEA9ZvpG/NVjg7Cc0
 PTeSEA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4ghvn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9308eafb465so1014347185a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727964; x=1797332764;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
 b=j+saUGpiIzqDw+oVJYgdyrgHzFYkBqI2UGM2RMP/e9qVqRBzyVI1lsKeHo+1D3FX3h
 N3cSe7W8txGULsTpn5TjdhIpKzzR1EVdOTzfsRsXWkSA3XHHKSYoNayvccg2s5NeX+rz
 NTe+nx7bwik7WAMoA2lITvau+4BxlkIKpwgrr1KHmCuB7ZpASNcNhp3/pl60dNw+9d6l
 xy/CNcFPU89/M6SPlCRSDCUl36Y89e6d6ApXXc0SSG5hLyYcjF0kVVcM/zwIcYJKw3Em
 G+X9o8x6aeuwbiqCFtt9F+PuBHJs3D/daEC0KYAfrA2m1kN54IgrVPodidDhkBuFBR08
 SnYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727964; x=1797332764;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
 b=YITAyy2x8sOy7wOAWeiZ7ElZZ5a937IMwt/8S7pLCrWzB1nKm9zslavi/DeKmx7U8D
 kedYgX1LrS86ATWic5PDMi0GPdN/m5dj7bUidRC8NWOhU81V/S5LJjhf7+tAs4ArusHi
 JIIQFbAehTe/K39y6VJvjGtdPGosHCHMHelEIjZIgZ/cSA6NyDNnyZkKUyg75BoQqZ38
 +GFqPpwjijFaJ1cxfdkuT9E8Pm2P+GTpiI8pgmhFbPjXPTNnf+Gq/coZGI9HIHvLmlm5
 lqK5dbiuVF+6cxfaN6sb6T9lAa/yoYUMVr+GbuJNtB8mSROK+WrfLTaav7Rae2wkDL3Y
 EoBw==
X-Forwarded-Encrypted: i=1;
 AL+hErG03pgCu0fzOvi2ETAMSRatR2iTkbRmY8Km9LyHaIGubsNLFHzK4XjLseEOCsYbFN6DxlzQoqMn2eQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+120xJkEp10cCiq5fBZePjPF4yMYkLha+uBqN0UQcrlVNY2hLz
 PngWHulJ1K28G2h2PrJ0vwHkKxVJAKpt0l6s+kHuQAfiPVXKzYaIyKU7rlRgkUD3symet9fdB5X
 xlSrYErKYVhh1OszaWvlD8teiVR85GGAp8+UbvhCgQCkqyHGGqu4F5yhO1x9X7yH6bDTyXec=
X-Gm-Gg: AZFdTZcjXXO3ImtIAEQo2Z9XQ74MeD1JAsUm5yHtIPAVZdOhj9i1CJeLG9f11YPG9wX
 JGP24NUOFYv4bvVlQ2t24Q8WEoSSrfCK9T44Gadknhwvy1dB7v0PTaZTT0z5ZImouPqD8z0PiA+
 F+Es7sKLSdzPMIletRGdAJp/eGuHBXVIkDfu6v+m+bche65y3r6QSwm+ty97luQgK19BBLQX+T4
 HSXgFURs9552kWygpHUAiOWPc4RhCWQis8X+pPaaBY6AGrrb8A3hpV26w8nIhtT/yhaOxYyWXw5
 cjhR72Ib4oUx4zmPWp6ZR4A3UEoA9pcUmQcID0TUX3bZixBqts/W+zKG2EunUL8o4SJWm1VRbhn
 Lmxp4E+EmSKoz5KVzspS1i7J6rH8UYKRQm5/AZwp/U1w++Iu163TwDTaY8fkD2DOUtxvDfcBRV7
 OE6I9U7C/uH0Jz+K91FbwqUNB4KC8lTpKVKU1s
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id
 af79cd13be357-94a827b94a8mr1808254185a.24.1796727963629; 
 Tue, 08 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id
 af79cd13be357-94a827b94a8mr1808248585a.24.1796727962990; 
 Tue, 08 Dec 2026 03:06:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:28 +0800
Subject: [PATCH v10 04/31] drm/msm/dp: no need to update tu calculation for mst
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-4-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=zeYqraYz1Mqiupm5jgKbh3++i3O+2GWKkid5Y8MuO6s=;
 b=QUUM6mpHu2eESKXvaLhIxC1MRbZrd0KVhhB9oU+Mf7mfJNY9qRd7t42cDO/xXRpIcOhR5oSH3
 ISbk+VevH5PBslDepUSVhyc3q2l5MdJmjy+eVXGQi5MXgxUjkwc56rx
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwod1HjJt5ERn
 n7zLUah6movrvY+iYNiMRS2HFMR0bXWWOpfrhchW7Tpzvkb0oCRYIAA3z2X5EZsqo0Y0Nrv+OwJ
 daKyaaVNelzMhxmsWQWrorJ4jtP3ZKc=
X-Proofpoint-ORIG-GUID: 2FFjyO7HnIGUEZp8HRkDtHC6fjQ3_42B
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e49d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Hn_uEZNTG89lqFF_qI8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 2FFjyO7HnIGUEZp8HRkDtHC6fjQ3_42B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXx//Y0WvWBRPi
 S7+WlyJSMikvTJs3fC9CZctwTFsrcaKXmdYfxwwTndnFSstNIGrb2czq0qdqNv6aGkkRHzmBCNq
 yiIZUuAyIzj+toXcJln+ZIlcoDfyoK+6rubVxuLWfqGSv6NPEr250PimOc6Sl2JVTrvtkZ+liY1
 fOvnK0zkhyPfrBAxdPyyD7tBipEEMmAHndTBxLbgEHNTYWFgafMOoc6pIL1VyEW/wpuZzOzGNVx
 ojrFpzl7UCEL+L8lFta4dSvuglYaApXj76swVWxku92QMvETuHQavNClUoHj4/v9XPgYijpTz0k
 rxlpRJTyOXZRVqFOHRnJeuXRYI+WYvwtjK2He2U0gJIvaS59Z5yTyFlUs9Pl9weAsLoF0q9K+0+
 gUnBxwqfLivGnfClXnWdg7Kl3tFPQG1+Z3Ln8ORVnRwJxrUzZ183M2AkLIgyM/pnQsQCSkEoJlX
 MSkKwxrTWwuTapake3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

DP stream is transmitted in transfer units only for SST
case, there is no need to calculate and program TU parameters
for MST case. Skip the TU programming for MST cases.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9b8332c16f3f..9946d48b0ddf 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2712,7 +2712,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_panel_clear_dsc_dto(panel);
 
-	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
+	if (!ctrl->mst_mode)
+		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 

-- 
2.43.0

