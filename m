Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A47606A687
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE8sQjhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frsg8tWL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E1C610F986;
	Tue,  8 Dec 2026 11:08:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD53810F986
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:54 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87owhW2448779
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=; b=eE8sQjhBWmUTmphl
 SZUCrlvkMLi+b46oCYtuLtOICdg1Dylw1HQjVXnB7lMrS/TitUx4n7GsSr3tazOy
 IIxu4a7CTtr8Npe2BPhquNJkJv7uNOPU2XiqR0E95dc3HobHai2VDCRt+mZjnXVg
 MZI9/YUYp5j6KX2UlwGOHAaYpTuh2Vi5xrASoFXC5hSQEh3Z2ScDXXvZH3BB3tMV
 xX8Y+q1UTgIz+rjRrGrHwXvavrk+gRa64vxPS9h4blk4CwnPA4V8LVovOLsYS86D
 1FHPOxTOdlIp8jFwtOQnTpBzFauZhTFxRwLH9QBaXV01ACIuv78Go8ar4ounFj7q
 a5OynQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68q36-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so1252604785a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728073; x=1797332873;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
 b=frsg8tWL9e/T6fbvQ70qLf00gbf12LuK/yoBUyyj4SuGJUnEQcPCjyuoYXaQbh5wpA
 gu31wDSHNxi3KHECwF9gISIIoCEsAH9u/D6V9Co1WQDNLDWU8ke+Ql6xpeIocNSGwTiB
 bWk4auXwWtaxvIH9LnYE+kbHnd2rhriU0sR6Fe3o0fkyI0gM7O3x8lkdDpaPpm+rOAYq
 DzILu85LKl6NfL1axx5IyHNVglxeB0h9HNok2vCE1mjC4gkoePycDSK4IeLJD5onaDYm
 dpyZw48iOWSawN77bUFXZPX4U+QwlY5PDgiHBJSYUf+NnFo9RBUX5UqEWh8zq1KBlII3
 8iZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728073; x=1797332873;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
 b=yQOtmrXqv13HvKbDjYcmtJsl9vieuV5NxpPMPdmswjH6+ItV85hxmYrtyKQIhdNzwo
 VZOWJROQojxRnNqOx5b8uttjqJjFW0M7Su60EHhkkIHH8KNDwt29kKjMFjzj1IylEdSg
 veD+TTDP/zV3Kj57ENPYXCWBrJWfTmLQCXhk55cpuYyOaRCPr69RaQQzH+tShfOCftXL
 Y5AlPp2YOFFFM+Crto7vwdcWlj4tbz//29kLcN/z4DCvrPl713XPFkoql2/slLsR7d3O
 iMuvG2oNLu/93mF2yiHOJ/rbJTDXJbuSybyhPGl1By381c93MrulZvwbQJAtqShLQ2Wi
 FadQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHcYn49r5kLyOd69xbf7ycToAR9wi7tQhquG6lB4fepKr38GepcyUMmzRDrBnc9P428WSDC2SRO+UI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8eR2mM7/2U57MnTmQaSaK8G4RAHFde8ZuX2DLasKwFaXvc4VME
 QMPtMmhZ091HKoHB8qkvL/7iO2c1JsJI4xIoHzekwoovLanLXxRXEPCclnV6A9gbyo51ibHu8+W
 ydmv2J7MaBrj/K4IapC2FvuVYOI6oPH7pEySUaFWEJLaDn/mlssPBHzY+n+v793ewTqA2R8A=
X-Gm-Gg: AZFdTZc9I1BEm3dqUma+yXVUaUVw+NeJ9slQ0GSgE7f9WmVKaT9+NhO53+BG7fT14ah
 bembJyxvVG/4JZVmAPlma4EkCXIFM0CsPviR8j6CSM1w0gg6dLh3qDDqeB4uJLKdUuTDHilXmdf
 0z4gvzvDCS5SDULZElQCXkTCfltk24YZ3uv77qNlGIxAxfdOdCU7IxOUyAkscF/csGPqmvdd79h
 toVYEPfO5IBjN+Cg2oElwCzWRGWkdU+n1iP1UCX5R9SuSy336bNTonNVTXgAxFhdoIatEfgNvW9
 5JAQ2E8SXJhIIBcux0rzwRJO+S20BAqxfTqegXHDBhAjB1ZVPgnZLld7Eob1yv+Z5piiAGnuGu2
 EXmx8IQG9bE5/ssimdakaPsSbEm8Apx0ZH9n9d4UfGX02CvEaEuPHGKCdgXpw24K8xnCjoW9/zK
 INToDNFJzHzdrTpldbX4xqmFnSi0UkNIMe+BEU
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id
 af79cd13be357-94a82dfefd2mr2124357585a.59.1796728073275; 
 Tue, 08 Dec 2026 03:07:53 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id
 af79cd13be357-94a82dfefd2mr2124353285a.59.1796728072672; 
 Tue, 08 Dec 2026 03:07:52 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:52 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:49 +0800
Subject: [PATCH v10 25/31] drm/msm/dp: mark the SST bridge disconnected
 when an MST-capable sink is present
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-25-22c4606f51ac@oss.qualcomm.com>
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
 Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1399;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=gK7Nl7DTdekgV7r3qEgDv7BdfFsKIAK9jlanEGb296U=;
 b=jQ5ivO/zCR0lwDPiDjS1QL5Of3FZl33zwoVKEVgAqJq6fB2ZXYncPzzANB7s6Rvu0UyQeeJTL
 +stQQ+Hj9XVA5gdjnW1QvZtJeRMwgQVn/bSKD05KIs+E5VvbUo/Du2a
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: ECr0bxJl_rCNS8_b2aAiHGd_IU4aL8mS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2pDkiO8dIDox
 AuEj13yLHcqnNUCx7YfkEjwfyhOCbbrC4Ow4NFp04iv6hGGRNe49PwdhUTNAgHrXjjpnHOq5MyE
 Cy+VKiO1LWEPmNeA1Znx7JtvGPbqOOk=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e50a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=vdiRzivskHop3RB8oiEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/4ePNzC1Q2OT
 hh3ZBrQ8tC4F4FodFWCOFDjFfkSZ2W7pFgGYU0wnAWC9rQ5Z9vrYNLO7n7x3w5G3I9Bs1lFtTHV
 ifxmNJN+M1g9Ip6D0zh4+S3yvhb5AJXWC0uphYKWSFWQcsWRRp8hAIVfWaggRixPd9a+a4yPWcP
 3lOkNVdR5mUCWpF3k05eoIzCKHkhqqMctvaF3iJ+8pRFwgwYfQwa3BYipR7x4ODqZmd7AMQds2B
 EpHHXA++LSl5CfE6qKfP+ShRJH8+yyAPOUpXIcTq8HRyi9Yb04k5mFNXu8xwAeilhRmGp6yQNrH
 qNyvLY32RnTvRz/T7c2Pchu6AtV0QS2G13Yk0QyJJgEa96FVgY6xC4ULAesTV6saSFYdoA9qgGr
 FbOoAFTwCxuzPs+aJyc90JKIRwhxCELQqav27oz55vhDQKZn9coj9yPdayHK7o0T+Jos4QNG5W9
 Mep2L/dOcNpJv3w3tew==
X-Proofpoint-GUID: ECr0bxJl_rCNS8_b2aAiHGd_IU4aL8mS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037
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

When a DP cable is already attached at boot, msm_dp_bridge_detect()
runs from the connector notify path before MST has been activated on
the sink. The DPCD capability read at that point already indicates
that the sink supports MST.

Return connector_status_disconnected from the SST bridge whenever the
MST manager of the controller has more than one stream and the sink
reports MST capability, so that connector detection is handled by MST
connectors instead of the SST bridge.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e99d18ceff44..cb37ad968435 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1067,6 +1067,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 			status = connector_status_disconnected;
 	}
 
+	/* Mark SST connector as disconnected in DP boot-up case */
+	if (msm_dp_mst_get_max_streams(&priv->msm_dp_display) > 1 &&
+	    drm_dp_read_mst_cap(priv->aux, dpcd) == DRM_DP_MST)
+		status = connector_status_disconnected;
+
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't

-- 
2.43.0

