Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E726606A338
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n95pmofd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jKlvTvbV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A36A810E85F;
	Sun, 20 Dec 2026 13:38:51 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D219E10E181
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:36 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9p7W61303974
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=n95pmofdIlRovNM0
 1zrTujODJsQPW0Ab7zVY1SvIZp4+u+By9ep8X7Bv8mLh67N7dgAHGyzngfBlBm6a
 ef9eCQjGKZbyo6kOy1187JY0oKBiQeZXd2KCalpwev94enER4fkVBVKqin4cvtaE
 3ncMtUrvjWSTFcMcHU4+5yz0Kd+nfDaqyASmpjcr/TEpyz4D/qkLWhCMNZyYJL9m
 7/zYhu5OXuMGTdPBEvZ0UJCnITK6787P7Yk+tgy6itTqCV9FJVz2/DO8gYvZjtoN
 3vYfZo3w/VvdfkwKL8Yglj69oWkbdNvyuVwkzxuH7LIEOnxf4QsZfSaoThTv2lDc
 4UwQKw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nuh3v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f596583959so8172105ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773915; x=1798378715;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
 b=jKlvTvbVHOPbooVkz5Z2POstzjgqGLOE361muDBwRlXdgv9mAmBQuXU8qvFFKUZ3mC
 4gJgHX2vJYSQv/RICwBvA09kqGXc8roiemQKuGFJuY9YFwhUxYNGaYx2Taq++NC5OMD0
 tgDgIdg0J4YEPZ0ZQ6FSbAyc7awnQfv0bawge+i5AEZJEbxwlhxx31xtJm6P6Dbt0EAy
 WpGCsLDSEOC9YdiUYV+ZslbBjCo4BN6+PZDFfjAlsGNMaG8STJ2ZXbcHAQeKp8rMVYyq
 NA/UPI2hjdK7x33GxiYWiss0tqpW9BF+pNLEGUtiQM/K1CuRHFewAFIhSmUUl2qdPuWK
 RDHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773915; x=1798378715;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
 b=rsrEMfyasY4sa7XWk96PghMBFaT8i4RCbGbDiXkhJRi8lDxbOft31pWTT9dqmJ3Znk
 Aq+mZXyAvFUSBtupHLXRi0kYD0yTlWGuEO/V3nZuVNIHc/hq7HYXs+fMvuYfM6It3R8e
 xtfm5sGiQh8ajmnyXXPtlvdBUUT+RiAF8XMf9qpizN0MDexnTpfdpTmlpDfEwjeY96qR
 LCjhfmsv9/dfFJZOk0XezF3h8ZfsiTsoWMnP9+UIXccfM+WUbV54CrGCS7W2CGv+9sLl
 bMibuUFmRFcufGipPPRIDZ5FL6yWgdtNDIsOxuiWYb2o/XozHck73rkStqPsi7kS5ddh
 gj9w==
X-Forwarded-Encrypted: i=1;
 AL+hErHSojN3r5u2KurQoUyIgPZZ8KS/yt3/wrZmWg7wqZQa6nb3879FG0tu12C+ToSuOmudVqKp9D1Med0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGPwbs38zmuORz4y8Xk2P4BRtDt0XMBZlqoeAapCASTV8ydrLLl
 1epv1numQm4kCCoje3g5DCBuC/1rXrJr6YDblCLx/2S40tGROsqBt09HnLDpNHFSiugWKsKIr2Y
 ZjYRbC/CBKV0mH2T5nnzXcCWSa0dRZbeFqRU/dM6lx0AeJ0mWnAHOYs0bWP4iTfrDOpiIjk3Ul8
 DG/II=
X-Gm-Gg: AZFdTZft6dsiBtB9Syn3+8+LrLkuUcJeSOwLEDh3Ib9OZ9ujXVFiqHcgYfIDvQOfTBd
 /okUhAcif9+LsrzRVxtgWPjS8pnwW5a/bPMz3X+eQNO6z/QCwu11KETBuTTSQe42qJGgim+YuH6
 Yc4fbJAqG/oEfGJDx8QF6iB8S02YcKN8/S0vw1/Pu/UcgMwOapbsF9klek0Dqg8YfW9M35W4pG0
 /f9NKbuiwWOmDNV1woPHe1a+7fp2ak+i+5iCn6cTpkeLDNnjCh3yXN5PnQIvZA1g32q0NQH/FDV
 E+AL3sznnIcUWAasNj+2rhEoL4AwWdg7dEJ1BjcEu/EBzV9gwglc9o8BSPHIi9yPT7wCV3qXQwt
 NFyGstKPfcS6NYhWguWQbcbnHF5gs/PKgUSSRgpC1M5ho54iMqHoikOCLIytLCl6hvfx3l8fkS5
 Vb/eHOIzGR1NC91bm04ewW
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id
 98e67ed59e1d1-3bb74162eb0mr1236393a91.19.1797773914835; 
 Sun, 20 Dec 2026 05:38:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id
 98e67ed59e1d1-3bb74162eb0mr1236380a91.19.1797773914365; 
 Sun, 20 Dec 2026 05:38:34 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:13 +0530
Subject: [PATCH v2 02/15] drm/msm/dp: read the sink FEC capability
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-2-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=hnMQhFs9EcNKhcdeU2Ukj/EXIcTmlZeQ5oN5cfQUt2L9YZeFSgWGI3VBUXUQ2Z/pgGZMEc6Me
 qtSvBGib+PfDgo3pImhPGKNNfgHO7RqwwmUruHMph0DMFtskMJhBiz9
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b27da5b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: pUbIGd3k53Hpcr_NG103BuEa2pifVS9h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXwLL9fQ0BjJcn
 Wiqqix8Ipd09+iNygQR0itAsleFzUpLRKXfJw2w6YaokxrvVoxH1xg637wbjLt/x46VkKxdbrDn
 NVAEQNx5DYUdx3nO/rNxNxmo+QYtbqZ//D7G0kNpt/1lx+g/Gg/kNXrRuQgB+LQ0q7V1uZZHW5Q
 Xev2YxHT+meJQEEAOpcoP8s38BXfxBWbMJahV4caeVvArBz8rU8ZnqplKbP1NfBeKP6VTACY1Ty
 YRPbFyeXtqL52eq2eorL7pYZs7QYMiZGYVmmXdyIa/FPv24+BGI0q4sgxf7KPC5nH8E/PIoEOx5
 GOv688Kvu5dxFqxfyT4j5VvFcGdHSVRvRQjVg/+iB2iHMM17tBTMI6WRE5ldNGQ0PDwPHHWR1Nf
 XFgutRWzyQa2USwHDxFtyjFFjt1t7GRUPhLulbOxehvr7Y+aDc8mdTPksH2ih6t+e0HVSsz6EuQ
 R2GAhhEE4NlJ5O0wTrw==
X-Proofpoint-ORIG-GUID: pUbIGd3k53Hpcr_NG103BuEa2pifVS9h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXw9ASAchU66Gu
 Oa/eKLBjp3vv69IwM7jJh1CWTf6fev6QZynF16KgvpamxUdCyQPUq/nK93QGcluQ5VuvRzNdi32
 OMaZ4E0/ym9lPeCEkhaBhE2SK7moXSs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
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

FEC is pre-requirement of DSC. Therefore FEC has to be enabled
before DSC enabled.

Read the sink's FEC capability DPCD and cache it in the DP panel
state so later DSC/FEC sequencing can check whether the sink supports
FEC.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 260deb56a3ea..9205a5a59ee9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	msm_dp_panel->fec_capability = 0;
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 fec_capability;
+
+		if (!drm_dp_dpcd_read_byte(panel->aux, DP_FEC_CAPABILITY,
+					   &fec_capability))
+			msm_dp_panel->fec_capability = fec_capability;
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read FEC capability\n");
+	}
 	link_info = &link->link_caps;
 	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 7cb9eaeb34c7..365159feb3af 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -46,6 +46,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	u8 fec_capability;
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

