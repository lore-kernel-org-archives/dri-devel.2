Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD19606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEO4bkab
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AF1310F99B;
	Tue,  8 Dec 2026 11:08:11 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 159B210F994
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:08:00 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8B3LkP4098417
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=; b=mdRa1jxZKUf3F0wl
 raJ5707Sfbhg6pNcZOZoE7QA3LpKttBE1uy29ROQjVjTZ6tWNbuDGid8JK+pl+eQ
 tPEglyz+bfHKrDSgR2D4xyrRVW/wkyg8/sVeByEd/+CQscrhGTMB6CbM/M+QaiKL
 HXH0DsUTEMDjwtcgUNRXOoUzG88luwizGzaJZFsWen/5xDpGYqEpa2z460WiqxF/
 EWGA6dAoTmqyMDNptqV8wusDz2R/OU//2pSaHZ4XBBE7AyzVIB3KFhlYZt6Xhsi6
 VyM54VQ2DSosNugnuAENCmjD/mL4eeCm5SZk0SM3U6/eRqCb61zMtiUoc4lNOZLe
 jNgWHA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm9d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949dc497896so477466985a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728078; x=1797332878;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
 b=AEO4bkabVsaZdgxfxhM/+sh3nz7U6ir+xCN0ILiHAHLCa7OyoQOn3EAFiqC4Y9YYU6
 i2k6LZwPOp3FskxiD4hhEMKXqGt7znlzSP4XrA2aFPote1PdprW3hSNsKEMTIA/Vy3Yb
 LEzoK+mYgbR9zr12/GZ4GohtlIriqR+/XaNnVslcRUFj8JwRPi+czOdWKAbqJlEAqwnu
 KEJOVr7QoHHuVZa2+9e5DcFWQK8lxTwieemsd8OLy0cV2LmPBDQ7fos/ubYnpXEUtTid
 TGaYpnVpFKYFlZ4SFBT1dLaNcKUo5T3m2C6yRSJu41+3GktrzuXOphy5HPI+BU3tHEIr
 J0nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728078; x=1797332878;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
 b=iSF3fb0M+K9HS0gacmVAE3sY8CmNPnQvgHucOJO9Wo4eMK6vU49jqcMJWZDiV/2h96
 5epPhaSnnNglwL9/V6q8/hUhfngmDCBJhVYx5HkEGtVMYE5R/2+Urw10xraztvxX8hIO
 qegRFHRCTwo0zFt0nQnKyiYiZtsjE6Nh3pUJwHKlkiJzYAAXQFaIL/Lqi1zJq8U1CZrN
 G+GA8jR/VYr76yCqfAB62dI9evb+9ZTT6ZjEoHaFMHXzC4R38cNJZtKbbBQCO6IaXp3s
 apbE4BmGzu1aroorWXbQhMfWdRFnv+9P3EesJdQZmkPYuleMsnmIkKHy8yqDryelSZFG
 z/gg==
X-Forwarded-Encrypted: i=1;
 AL+hErEDrNbw3lNmaP+ckz9yD9Fb+imEP8KKm08K8Dg1SaeeMqoP9vsBvaGN0N5AM0dtfyQ+/BQfVn6o3SQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9P34a/vXmgmp983dEHvxTrOlitomJg23iRCFFw0lFAZf37ML4w
 sQG7cX+NEPd1Bo7W0/CY7rjO1s2MpHS6r1pR907u7d8Rzn5++wrGxEaU2bj38woUef4TNWJRvAg
 JBuP20cuXwPmXYCfKxkZbUVTE7thpHV+Ho3uya2wLYFSDq728wZgT8LTvYwiAWkAmjRtY3/Y=
X-Gm-Gg: AZFdTZemv5Lhbv0zso9Y7DJv2bpnMthz3Wn4Lh2jFs92iuncs8Fp4Tbj2KyHrqrIdgp
 EP9bvF+iL5/H7Jl5l6aNlCQ12pjjCjRtnnpBuy5oREeny7jLftjd4002/b0dNONG0wBZZCKa+aK
 Ihucl8g0afWZbuKICQmEWT+EiBuTN1mmEzXyWmErETOBF4CNmcPRHcv74keKhnYz+RItx/EzpkU
 tRzDeKLJqINNv2J+AXySa+WWn6/QbBDiXMTtlX6ju5yPvk9eSdterE6icPF+ISrWYh79enmIy0m
 QT5fPGE59CZleLN/yVV7nttn8fewOHxwmowfYP62G2k0axo1kaa3MKZzst9ikAO9FTDWqzTo1NE
 jD+zAF+zzLSFlUh8OUbXve+xICVaKlZJSk7lrkxJ0e4xm8fAoHG+ON+JsELDw3DtC8MHEGZ4CMC
 17IFjwp0lF5rLhLzJD+8WwBH+BadwflpiMEBtN
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id
 af79cd13be357-94a82dfe63fmr2121567385a.71.1796728078409; 
 Tue, 08 Dec 2026 03:07:58 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id
 af79cd13be357-94a82dfe63fmr2121560685a.71.1796728077724; 
 Tue, 08 Dec 2026 03:07:57 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:57 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:50 +0800
Subject: [PATCH v10 26/31] drm/msm/dp: wake threaded handler for HPD IRQs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-26-22c4606f51ac@oss.qualcomm.com>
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
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=sLCxGoYqZb34RUEawl6jSxw21azMQB54W5uuYkrgzk4=;
 b=sUhmBRDObFvEjACoFgajG52i9BiYFyWPUXfow7gkSQQn5x3pnJgUlXxIoAIfJeetyQF12aw3K
 b64el71YE4hAtbzefB2zusByeJ9wiy7wGplJ8CpyOjJS4kBmHy+oTq5
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: vbJk3iMxGD5tK6UwXhEpzBeYgOXmitL_
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e50f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rr3H4PImTD0NAioKu5AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0L7ySInuoPgI
 lY9KkK2Lwoyrf1+3SMGuORQoWjsRGW4QtZGHyQGZm/zF0bDjime7bMc9tX9f8Pj5z/K7ZGe2ucl
 6Jp3Uh15h1FruRiTDtGQy27iZuNvKEU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/gJtyhwciB+c
 9Jtd6WU/SONMw64ordzF8GoZHIdNvnEWZf7NN7TDee7MGM1uJcoLihFPBJ8MQekH+7lhqGQz7GY
 ToKVu9Asy9T6E9aEcyZZfvh7N0wCyidZAIj0j7GAHnAgQqoRJqpBBh743k5Mhdb9cC7n0ViwUu7
 0Gw5BfAKrEwT1U2numwLQ3X1G40Sm+Zcjv1dyMnylS1pWyC/GHWhusQebPCWzdlOD8VTVAC6OW4
 QHY+cbBxVYBSa5Oo+wfBR0aLq/ikgxXMSP+xLKeAvn6fsGFZEQXyFhjzCYFJkpYQzaXb62cKEAQ
 jK31S0tQBAeWth1IykauxaQOazhA2wAQooufo8HPglRn79yDuFXQ3CvHLJ3bvt8gX0Kzl66tjPj
 LD8yldhUvvlSmaKvixWfqQaXXlND437vArKxqd9VCqYgozhzEBaXUlvq+wzXDxTETw8j7ky/AA8
 zkIuiKSNWoYDZOee47w==
X-Proofpoint-ORIG-GUID: vbJk3iMxGD5tK6UwXhEpzBeYgOXmitL_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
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

The primary IRQ handler latches HPD status for the threaded handler
before servicing DP controller interrupts.

When an HPD interrupt was pending, the handler set its return value to
IRQ_WAKE_THREAD and then ORed it with msm_dp_ctrl_isr()'s return value.
If the controller ISR returned IRQ_HANDLED, the primary handler returned
IRQ_HANDLED | IRQ_WAKE_THREAD instead.

The IRQ core wakes an action's thread only when its primary handler
returns IRQ_WAKE_THREAD exactly. In that case, the HPD status was latched
for the threaded handler, but the handler itself was not woken.

Return IRQ_WAKE_THREAD directly whenever an unmasked HPD interrupt is
pending, after servicing controller interrupts in hardirq context, while
retaining the existing IRQ_HANDLED fallback for non-HPD interrupts.

Also report STATUS2 interrupts as handled. msm_dp_ctrl_get_interrupt()
acknowledges every pending STATUS2 source, including sources that need no
additional action, so they must not be reported as IRQ_NONE.

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.c | 7 ++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index e301e54e86c4..1989000592e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3021,6 +3021,9 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	isr = msm_dp_ctrl_get_interrupt(ctrl);
+	/* All status2 sources are ACKed by msm_dp_ctrl_get_interrupt(). */
+	if (isr & DP_INTERRUPT_STATUS2)
+		ret = IRQ_HANDLED;
 
 	if (isr & DP_CTRL_INTR_READY_FOR_VIDEO) {
 		drm_dbg_dp(ctrl->drm_dev, "dp_video_ready\n");
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index cb37ad968435..ab6f4ed239c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1095,23 +1095,24 @@ static irqreturn_t msm_dp_display_irq_handler(int irq, void *dev_id)
 	u32 hpd_isr_status;
 	unsigned long flags;
 	irqreturn_t ret = IRQ_HANDLED;
+	bool hpd_irq_pending;
 
 	hpd_isr_status = msm_dp_aux_get_hpd_intr_status(dp->aux);
+	hpd_irq_pending = hpd_isr_status & DP_DP_HPD_INT_MASK;
 
-	if (hpd_isr_status & 0x0F) {
+	if (hpd_irq_pending) {
 		drm_dbg_dp(dp->drm_dev, "type=%d isr=0x%x\n",
 			dp->msm_dp_display.connector_type, hpd_isr_status);
 
 		spin_lock_irqsave(&dp->irq_thread_lock, flags);
 		dp->hpd_isr_status |= hpd_isr_status;
-		ret = IRQ_WAKE_THREAD;
 		spin_unlock_irqrestore(&dp->irq_thread_lock, flags);
 	}
 
 	/* DP controller isr */
 	ret |= msm_dp_ctrl_isr(dp->ctrl, dp->panel);
 
-	return ret;
+	return hpd_irq_pending ? IRQ_WAKE_THREAD : ret;
 }
 
 static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)

-- 
2.43.0

