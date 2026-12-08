Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264E3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjBUlz7L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHDaOIJa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 703EC10F94E;
	Tue,  8 Dec 2026 11:06:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5337410F94E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:05:59 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8A7mHV1189735
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=; b=XjBUlz7LZVsDHAWY
 1+n7O+5pm/FtZIGbzPYbFHCvX3dh7VxnR6i7PZExE6ICYY79b3GTG/qvPdLujZ0E
 Pl3IpXpFlY6s597C4gztTLHnawiKRbzL4CLrfFrJQmkVkrPq9Ms8TSwWZytgR5eo
 O2n/1wVgHlGh+otZtKzIcdYLURnI+fiUbuUS/9TfahVPUrAujW/WaUiVUHUrrPht
 jjdhNXXu2z71cHcb0Nc9tp18tKPr1ef7AERQB1EqOVgA5kYHPfIctFVp8EM5kVFT
 j6lRHgOEcMr41Hl35ijm9wAYezR9Qp2n6oprTDjV+KUsr04lDKeTETNgmfd+X+5D
 uPSF1w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99ep-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:05:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2373e9b4so494755285a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727958; x=1797332758;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
 b=cHDaOIJaPeWSSMLIN9saPDG+nwbU2BqnRzVrONPWVW4Q5JJLe5GYTvA8LrFny75ehR
 852pI/u7aztyCb24G2x3Cr3AX4THRE1JjWQJMqT7AVu7ZuBYwwtda9UPAN1POiwPQGrF
 tkEFQqAcaGE6gIWmKWzPjTjLE78xxu4uYnkous3rlJ60OfxBPGbxHjkdmdR0eopKC/OS
 k8FhECawigiqQCQErqeqGEkqbDsSYesJFyaJyVHls0P9EfaIqLVTPAgGM/vAY6UTMB//
 FNtpruMmVXtFE4aSEja4d9ihhY7+Z0kIi7N46odKmwWtmoEFKS1U1/YXOiT4twGEA+AZ
 k0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727958; x=1797332758;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
 b=zOLorbSSbFUqmZ5S7Ka2oydfkTVolacgQc7oOZU6L9eNPa0xXBxh/fLoebIkB8eK4Z
 N8wjnujd7sWazhQwQf/h0kADynCb1VFsDD1iZbgiQLh3HLD/G5SVOOoHbOvyQev9RK+5
 c4qKA9VzvmPQtQkzl0IgDKgwSefJAiKNaLwp0bUhABC1tgN9z1D4qOGdoZz5Ld4GatA+
 Hc0jcwaxu1ZpSEA833C77gaZdXLNg1H39RS81IM++L939efeSROG10FNI6OE4zdL7Cq+
 3iRI8iyCsjKQ3UInP1ADGE5PV1ZVEex5IztJk+pXLbW39B8DPTIePXHF0za+e8q6v61P
 iqMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHuknQUFbq8XD9joVZdpCPTXArTFPYUb7JrJPsPCkw6H48e9CAO7du4SoO1kTfAHDs1SQHo8/d0BFE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8OnYyI1PXm0T8uEzdZdS2PSKGS9ArV4o/QP9mPuGss1pAkG2Ue
 7ZFnZ/mblrnug5v5kmyZ/8YAv3NiBcOuqryj7B/mi2e/Qjxlkc6QpEwSVVk9bqnoFKgNpzNEQOn
 977ygskqX/qBijbFgCWpEu42BApWuViPWlIViQjfProiSQFS4Haw+eotg5vLGV/hp68yOyCE=
X-Gm-Gg: AZFdTZdYiBRYqpDsEZLtnuPV5z6bb6F41RRfQChs9mJxHjvHAG0u+wvwYEfeg3GzCoZ
 tGTsLmMtmhA5ZETgVXEvB9vdf0A2MBhvqQxeh14MJHl+TPpOGHQH1RSDcdsxmBK7m5MKFlI57mD
 g6q5r3m6+CFFG9nWTKbLv8vMJ4r5z4XpTkFH8NsJL/jlN25FnHg4hLFeAwEswd6zAw91/hn56Zm
 4O8/3MFapJk03PilQ1kcveRKfMGdRxbn3pto+M3/IrOo9geWs4cN8tPBkM3IJRrhYd6hXWRhJp4
 3bo1/RDp2FATSwdyL8YmIV+kbF0YKkOUrOCq87ea/Y/UnyQjrA0CF23xMIr9RudvIWWizJwK0CW
 XO9vFS2v5ezVgCCPIauAZuH0ellZ7CrIaxan0tonPe0e4sNBCcPBzKfBWWtwLqlR6dWYNSfF112
 f7XUoRE90/vZtWTahMu352OVhs4MMi0xbVKH9c
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id
 af79cd13be357-94a827b79abmr2094822285a.30.1796727957504; 
 Tue, 08 Dec 2026 03:05:57 -0800 (PST)
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id
 af79cd13be357-94a827b79abmr2094815485a.30.1796727956754; 
 Tue, 08 Dec 2026 03:05:56 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:05:56 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:27 +0800
Subject: [PATCH v10 03/31] drm/msm/dp: add support to enable MST in
 mainlink control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-3-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2555;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=JS2YBuokegO8BUnehFgCt45WefDveU1tO2L3uDnYoY8=;
 b=AK20jYJpYuIwZmnutM8RxHyd+GQvbMTZKs9YXke0A2HyQowrhUWHeqCR9UjHCxFDRw7dOb8/Z
 LvSvXjfKCleBwFaCbNiFKEJhWgAsdAYSCvu8R5Q5U3WV83X/Py4Tng2
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX8uPU5A/ExSda
 2/10kQJTyBi+6n5SktBkK45tCgN9fCqf0qTZZoWqESb9oCjg3HikE9y6QdxDRUcRFD5FYh6bR3b
 Do22kwpSsgUCiknGOvzLC/8S/t0hFQbxHVefy4ctPLojycNXX3wQCZjHt/WEblBSg9ghchRVKR2
 DAIyoMFNx6dhnPruXuyh9BaM3r6X+XDXnr7SINUl+JYKJVd2ZsxC4WLEq6RrGcZUEdSK1WTbyzK
 UeYjoQ1D/RnqxHUWRajg/hGrU2+YX4qmJTjbRceivs1xFd51FiPw0PjHhk0xbayQsqu89DPSL4Z
 RTCmSByuxv6HCF+PrpsSlunLOhyL+zCqDh9mDHd/PRkmbS0E1vPr4BRfdRYmx1rJUxLbY/L+N82
 t8dHi4NA8+uXyAdhw3sM9/ERjN0OfkiaEGI/KKHVi1B6w5241bvH82VwHUKAPCQmJyb0qKron8k
 55CnWExqZ/b5LZOk/1w==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e496 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=GJT6Fafo9oTAj6z5dyEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXxh9T5ZtwaD8x
 wCDtSz106u4LxE56UT7MMmz1Ds65w3v5EV8U9AYXOWKpU9By0hXg1izvmIgmTNo55ROD4hOH/GK
 0DZgG0h9xy+XDNtqWLRoe6KWeCrSptY=
X-Proofpoint-ORIG-GUID: DKzmM5rk1lCYNZlmUUF8j6hIduWdxPaY
X-Proofpoint-GUID: DKzmM5rk1lCYNZlmUUF8j6hIduWdxPaY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036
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

Add support to program the MST enable bit in the mainlink control
register when an MST session is active or being disabled.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 16 ++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 86b6e79913e3..9b8332c16f3f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -276,6 +276,19 @@ int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 	return 0;
 }
 
+static void msm_dp_ctrl_mst_config(struct msm_dp_ctrl_private *ctrl, bool enable)
+{
+	u32 mainlink_ctrl;
+
+	mainlink_ctrl = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	if (enable)
+		mainlink_ctrl |= DP_MAINLINK_CTRL_MST_EN;
+	else
+		mainlink_ctrl &= ~DP_MAINLINK_CTRL_MST_EN;
+
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2689,6 +2702,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_lane_mapping(ctrl);
 	msm_dp_setup_peripheral_flush(ctrl);
+	if (ctrl->mst_mode)
+		msm_dp_ctrl_mst_config(ctrl, true);
 
 	msm_dp_ctrl_configure_source_params(ctrl, panel);
 
@@ -2743,6 +2758,7 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	phy = ctrl->phy;
 
 	msm_dp_ctrl_mainlink_disable(ctrl);
+	msm_dp_ctrl_mst_config(ctrl, false);
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 9263e61c794c..cc74b1ed628e 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -128,6 +128,10 @@
 #define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 1)
 #define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 3)
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
+#define DP_MAINLINK_CTRL_ECF_MODE		BIT(26)
+#define DP_MAINLINK_CTRL_MST_ACTIVE		BIT(8)
+#define DP_MAINLINK_CTRL_MST_EN			(DP_MAINLINK_CTRL_ECF_MODE | \
+						DP_MAINLINK_CTRL_MST_ACTIVE)
 
 #define REG_DP_STATE_CTRL			(0x00000004)
 #define DP_STATE_CTRL_LINK_TRAINING_PATTERN1	(0x00000001)

-- 
2.43.0

