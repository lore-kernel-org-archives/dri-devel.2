Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1504A606A680
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LC40DV6c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATSCGeEC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5446810E895;
	Sun, 20 Dec 2026 13:38:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F3CF10E2B4
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:41 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BKBm7uC3486012
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=; b=LC40DV6cwkrQlHUC
 FOhYTcmsgKE+ajYw9fKFU4ghc2ZhQPIzP/fEnerggYBZMrrc2PYBtGgYUZoyXNN5
 TcwNygY0VbBIrbAYeW0QgI5MZkJ2on2FICgngJKdEIE1lDDgm1gGlQV2su2KJ2K9
 mpTGSWKPUOmqkTR8cze1tenr0vfLCrE75vVsdciSeXnkNI59udxz6PH1QxiZ7b8v
 cA8usDnUXXGD3PaQFWl9MmzDGu0MVBxffFpq8PATkxlgo/ZmhQDLbwGShzam2U4G
 xxXQB8neEO8BVjApSkHE1qN9gwUkBpQFoyq46GEAhEc/YHR04M5YFGBChnitTj9w
 3HrpCA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj5435dk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b959e3574aso2735997a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773920; x=1798378720;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
 b=ATSCGeECFe2djRCNlqBL2YkQ4GbB+HovP8XnF3AZRkl1OswyLiX9U8h/f9RCcLs6HF
 0gGNoyOpAMJhSZ/8WdJsSjkZwq2FLt4ZDfZ7rEx4QX3zWwpNw6eZSIyJSPhycx8lhuaN
 2Oxee5g59XVRyFVvKPGSBPZRwW4MxrJyGQGQvk9LCwrjhLKhgyVtEHIuaDDxZg0hhuiC
 ouWxlmPsywPKPD/vWKoA7vnY3ZQtrOJw78Z9JtIWYeBSV+nGHP8Qeruv5bPNKlvdPSQZ
 eWeftI5lWJcYyZJtCIsVnl4jL6EZ6MnqMVyGEqK/z1bB5WZMvwEdHlOy8Z3yU72wbr2e
 l/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773920; x=1798378720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
 b=x4/2q5BBC/tZEXGMjE2L0G19dLx6PVzRypq0zH53DTaDxjxdEpfq353iSWJmGA8ghX
 8dVQAE06GVVgxY3Ux32sZP2J0GzT6vIz3svyi7vx/O8VBxCTj4ulH4it5gJwVW//7U3l
 8udFfpifIpq3KTiWjTDFMFQtZMuL3Y6luROmtQAB+RvMZoV8I8GeZqYIbinu12126Yc9
 hXroGNixuy0aokFaNpkcFO7HF5QS0J08HRi1gljSnRYcUdf96vSCZIUtP6ihua+VQK2g
 D02zagCfj4T84YAb6+q4aZAI9lfc6e1QJl1w8uvPCbTp9jG47yZR29cK/8z76k/GNIYI
 NE0A==
X-Forwarded-Encrypted: i=1;
 AL+hErEGEQSkyPjRtL4Ula2vf5ompHIYrnGGCLEealqF7s1etEs7ZOz08TL6/9ncul3TFuSB9n2035HVyIg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHnrHpUvxFmO/SZOAd9T/GWPM71PCeLd1Lpu6+Si7w9TSaozNcc
 /NN2R4X64SkRJbBwHJIuF6Uqzw/CghfKggAhp695Ad0Sa0MPSOfslNYHw6lcwScSJLMM3jvNng7
 e685UnXshGUiIDJPHth3IDD3eM2zAxbJ/AMNjwEJIau6RjyRMX3h4Eacg3O7RgiANDsHpS0CpT+
 BIENo=
X-Gm-Gg: AZFdTZeeEeNDsx0MU1G7AJnLzjDl42f+5EwlEw1g4+E/XJTwT7cD3w+FwGXpzXicP1A
 3GSf58UJcZ8iFbhrepa1l4GczeXZGbU+3k96UksWTkvYVtzxVF1b+hqoNp8UPEa20zsIwKexefx
 NFd6hQLPo2Pku+zLNEqf8WovI9o43i5BgzANJpL0jYT7sausb7IV0V5kX9+yddTTRcw7WRWK/OE
 kR7J4y5ypb8vIXHmXDh4EnMBnPPL7yyANeUUSYSf0LfieIkkutkLl/fPWobuRIMSqzFRhTWRjvR
 obY1W0ZVsoW+YIqeW6Fi+MoOerMdhM0qVRR3mJkgX4aCRWSfM8Dfn5+NaCekGUizVMsf/2aLpn6
 amVXZFqNh4pO2BtkOuSbIdmUn2TufVYDPlX+0WGguoFJslpgoanS9fAOXUS/cZZdP+AtPn1yNG8
 CcwyaWOseLHEt35Dg/+Szo
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id
 98e67ed59e1d1-3b9b4213069mr3342826a91.49.1797773920453; 
 Sun, 20 Dec 2026 05:38:40 -0800 (PST)
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id
 98e67ed59e1d1-3b9b4213069mr3342808a91.49.1797773919988; 
 Sun, 20 Dec 2026 05:38:39 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:39 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:14 +0530
Subject: [PATCH v2 03/15] drm/msm/dp: cache the sink DSC capability block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-3-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1909;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=dUhHATHSwS/gb6IDmX+Gk+1+4RlT6cOOp3PdZBG+b8A=;
 b=N/jo0XJE9Y4jh6qfh8XjEyc9riXCp7TuPnzA+VWSkTCN7eGROwD2CXQA0WpA/Hnm+OxBgqxOX
 WgWslPpkDNeBm7jtuDcE+YQ2lp1JvEg2yEniGaVPU6dbyXlXyeurMgy
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX4u6EE3DiOnw/
 jiXZ5yAY7hCHEV8eSqSvm+Z66QuoJGj8uH/XRDaNZ5nC+OvUarnhzItWbxZTIeCpoFnCftf3Tyv
 ytxi/znzoMNwpL3gwm6aV+5uMdwzrbuhgdty37p4CvPGs9wV8E/zWJOC3lzBBvt/HBvCingoq4c
 qQrFHyJZDT9Xs/8HvH+z1YmNzjmQbB2vHXMYyMZwn8t/p9233i4dRhIoD75nutT4SBUNXFqgyO8
 cKZdVrGtY3tEj09wz4W9hV33yn8LXNF/KOYTV1WfNcZihLekBpm6gNy9yomA+6Esgq4eVwXn/6s
 MfwDQA3MuMQWTmHiF0/UbZx3yPTs0zMRYl7lmJqfSe/3qffPH2cKB6En/N0/hDzQYdH76KGyS/E
 oB1k/ABpmtqD0ZQnLbuOnzvwG4QMpACGy5erdPwAe+YiOswrdIT63otpa64oeQxOqbBffzzCCTR
 V1V4SCguFbXSPCWt0og==
X-Proofpoint-ORIG-GUID: 8igxPQKdrICqZiYOYO12uTgK1c8x5JQJ
X-Proofpoint-GUID: 8igxPQKdrICqZiYOYO12uTgK1c8x5JQJ
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b27da61 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX/bEOJ21t03r7
 zTlIDWiHmomMGLk5SG47WZij/VNvnCfII/a628V/MlbXYJVcln3tuF66ZlPBWiMxs7uzxAvmBHB
 rk+Ij8adEx3f+UmHSOAIMIwiWr829TQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

DSC mode validation needs the sink's DSC receiver capability block.

Read the sink's DSC capability DPCD and cache the raw block in the DP
panel state so later mode validation can use the standard DSC DPCD
layout directly.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 9205a5a59ee9..bc8f12f8fb09 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (drm_dp_dpcd_read(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+				     sizeof(dsc_dpcd)) == sizeof(dsc_dpcd))
+			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
+	}
 	msm_dp_panel->fec_capability = 0;
 	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
 		u8 fec_capability;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 365159feb3af..38b08a157565 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,6 +47,7 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 	u8 fec_capability;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

