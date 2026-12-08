Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B67606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmpmIMeG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWl7X+su
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB0C910F96A;
	Tue,  8 Dec 2026 11:07:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A34F10F97C
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:03 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85w5rX1775829
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=; b=TmpmIMeGQj+ZBHpv
 as7iLaKF+dV3bmFA2d8flC77XEBsbunBM3xUonNGjsFbgwle2dbdAdKH4oiLxUq5
 FJZmR48XVz4q5WMLYLbZmnPIDDITRfSDzzEHgapoixXi3d7mUocGsEeruwbqrSkf
 A4PQIdZA+zoEB3I5csS/6a/KsAE16JPnhT9R0Qy93T7dFUQGR5zY5fOc0TYVnIuQ
 JPrA+rN0gNpnSbjsq81/pWpeKBE3fCvjojIcrOWQOz+LonBTRODG5XENwfcSkInf
 0O9DEvnUiSOdWvxaj0bIIfpY8mG7OlKeEO+/mY3mGfXiccvc4EWSMUBVCdpX1FyJ
 jxuB3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmasxf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-934963b2bc0so792151785a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728022; x=1797332822;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
 b=KWl7X+suIChIVDzzqXOfjvjlUdjBKo5sW2ltlExwQQS87ZCSPoHl9/yA0+nB93m0/+
 OtuGw5jfaUAlPr5Q2DjX+suK9T1I9Rj5DAOnAr+ieMbobJh8hy9t6lMb6Ro51Ua1loFk
 tTt9fRV0CyJHeDHjOAYK6iTL/HKp4yekglaY8TKGh4wTGAsytp2mGzAEyZQgcrM9loT8
 /GQnimZk3ZX7L7WEElyVF/8q50RvAv7kOeTP3x5cdlfX1r6rFrICDF5lNnOIAOhj5aCc
 kypTJrl/AQoBjbU+Xx9Gkb+X4rUHDMP0U8/ViKLvXOwqM138CRtR99S3ZgOMg4ExPfyM
 4k3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728022; x=1797332822;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
 b=ec5wHx+5YrHHOhiR+Eu92NdWbFSIQeqUoi5ZObF1MvCqEKgqmd5tZh35D/KK4UX7OS
 zigF1G5GNqrC7UGGqIzGkECjaZQ698tfBbWKWRXDZX/7UJTXZoCRYQ6VeuIDRNGOWba0
 Rd/7rcy5kqXOczTTKSt/roumiGi5i/u1vgQV2c2P3C65W0Xhp8VpHRwLq90F/c4fR6w/
 Uxe8lkvpC2YsqiWkZbHe6OdfTgHWcPPDGq5MVOlULO4ZNWrGu3xsumok6zP+0DcNtrg8
 bnkCjKy8Jz9Gg1Nugh33/iUDsqJhHPKOspbZBvXuNmnEgSMSddAJFMEndMpfCtXlcWer
 V5zA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6bSwPX/6GG9jjBGEpx2PyS0/lmdm7SmSf0QyZxfBYwoEfvvSVYlhlZv99d7vg8TFxAobrUKGPiKg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/6XobTcI8f2t44/AC1Hv7AXMb/XyjLCY8VSuGWTxvpb66MjmSy
 uRRn5nPXyeB7a2cqpPSdtaAhQxqIP/49sBtJfGWEAYu14opiDx/gUzVAkyw1XB/BOhn9SqUbZwD
 x676M+b6t20aUjm/TZTsBbFcBV9/MdOrCep+6g9tN5YwJVOkjP2AZ1qbAxAvW14IQAGGotdo=
X-Gm-Gg: AZFdTZfjkURX65gc6Ggy1qLUQlaSaN9c5w/maMxW5nH4b9aMCHyXw8AUZ1PpGH1CETH
 Wik5VQzH7KptzHJlp750r6W7ZM6vTJbPMdpsBwMcPJw/KI2c81TTMv/Zex4XlOVlXns+UKoer0D
 /d5+cLuGx9P4sFHYIiBQXHLUH9eoS/Qo9bNNl80p1mQbe1h+YtLOwIVDkGlvUv9QCYvw1CvUxqP
 xIgeJ5b2Por6GuDTFyObsdjkyoMdEXPzFd4CGXc3lIf4wgROrahOQP2XQGVKOCZ2aM/IsV+dGBc
 z0OHWLdE68JOpifNCLuNjLoUtxwDnQ+IhhIlQ32U8WBmyJSlmdWOPtkUYigGTmyfimbnGuuP9te
 PUnHizCBPsyyg+x4hy+qqtfvq1VYyiaHkliu4e8t76JQNqpg04av6DxUCZW0pebB3J/Ti9UrVIn
 5n8L43U8ootWBg99SvngqdnLabKiG/g/b2oBRW
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id
 af79cd13be357-94a82f56ebamr1958037585a.81.1796728021581; 
 Tue, 08 Dec 2026 03:07:01 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id
 af79cd13be357-94a82f56ebamr1958034185a.81.1796728021063; 
 Tue, 08 Dec 2026 03:07:01 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:00 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:39 +0800
Subject: [PATCH v10 15/31] drm/msm/dpu: use stream_id to select MST interfaces
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-15-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2620;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Y43hR8p32aTVge681JEbVOXrZXVDHDQymb1faoffrnM=;
 b=TDxc1etHbJuoRAvh827LECtZsOMbD2QZHZ27/IyK5lFUXH2aMQikSSMp4dRcCfGs3BkIY2iC1
 HX34+ZajIwmADDCxCLYSC5R3QLhCvGFRqvM7Ve4lKO+KSkD8ZOfLAPd
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e4d6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=m4XVQ0OAQ8bppu2UB-MA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+FFExZ41PuJz
 /cz9SeuDv+N7YUOG77BQtGO+H918R/P+xTVGbywWBFwO46HSHyH4saVd7DnZKYEvqF2pbbIqUgD
 B/KpzgqXZnK4Ui/zMZhdT7OsT67RDmc=
X-Proofpoint-GUID: rsPjC8rl-M6l3QAAna5Br4ML7Fu7ZG1K
X-Proofpoint-ORIG-GUID: rsPjC8rl-M6l3QAAna5Br4ML7Fu7ZG1K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4JuFxX+3yj0i
 PLMWLEXgyEecdeOYCfBfQvA7VeDoPfMZ3t5l/K2eC9fB0ArrvpdHV2+Ugs1hOLpUtMUhxYh5dik
 vJG+8lFSPzcdglzRBU1/p4ftSCvwX4fYo40r+GdhArbtaGhW4bcgmSxoTxl5XfQd/pspvpeWSah
 JijZoqMGS78cETPiLfQE/AwgRxVWehOe3k4k0M2wxIBrkzB+SZnOEubYqGPg51pgnvMWdUINoL4
 0uvXHEszbiYjIBgDzm4+Ndr9V7+3CU/uMDTAV57c/j0I5OJn3UZ1W1UyBFrjv3JVCWk9MeHEj2G
 3zfX2WN8a1zLjh0tN/YlK+R0wZxDyvQ+E7kjFvOVbUsvyJODGF8j60PzQEPOCS+Lv4/zOp+QbAD
 DfgczQXGHoZ+mX+VqGcsZxm0ypmjORJQK9k1nWFcx4TF/tUMWWsNMTn1L8BxzvRUvYeX7TGxOdt
 Z1QIJaP2BMcRFLHfFVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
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

For MST, multiple streams can share the same DP controller, making
(controller_id, intf_type) insufficient to uniquely identify a DPU
interface.

Add stream_id to msm_display_info and use it to select the matching
interface for a stream.

For DSI, eDP and SST configurations, stream_id remains zero and
behavior is unchanged.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 7 ++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 5e1c98371181d..a8dcc8c684eb2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1437,17 +1437,18 @@ static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catal
 		struct dpu_rm *dpu_rm,
 		struct msm_display_info *disp_info, int index)
 {
-	int i = 0;
+	int i = 0, cnt = 0;
 	u32 controller_id = disp_info->h_tile_instance[index];
+	int stream_id = disp_info->stream_id;
 
 	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
 		if (catalog->intf[i].type == disp_info->intf_type
-		    && catalog->intf[i].controller_id == controller_id) {
+		    && catalog->intf[i].controller_id == controller_id
+		    && cnt++ == stream_id)
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
-		}
 	}
 
 	return NULL;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e76137..d277c162c1618 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -27,7 +27,8 @@
  * @num_of_h_tiles:     Number of horizontal tiles in case of split interface
  * @h_tile_instance:    Controller instance used per tile. Number of elements is
  *                      based on num_of_h_tiles
- * @is_cmd_mode		Boolean to indicate if the CMD mode is requested
+ * @is_cmd_mode:	Boolean to indicate if the CMD mode is requested
+ * @stream_id:		stream id for which the interface needs to be acquired
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPLAY];
 	bool is_cmd_mode;
+	int stream_id;
 	enum dpu_vsync_source vsync_source;
 };
 

-- 
2.43.0

