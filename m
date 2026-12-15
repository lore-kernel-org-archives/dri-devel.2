Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F235606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYMeSfce;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZ80NwqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABBD110E23F;
	Tue, 15 Dec 2026 07:18:22 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3140110FA10
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:18:11 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GKh73215680
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=qljhdCTfnm28pS89IJdtbz
 PwzheCBbwfujV9lsYLEo8=; b=ZYMeSfce1/W+NnqNr+1fHKYh+p9XHIuDQJ3GmQ
 Cot60Ac2YbBxU9OiHgtGe9/RWwgHp6+V+nKeOvl4YQXsbwvh3HxMHVuDQDoo2iIC
 K6lv84n89TkXqZ1sFZlzBQ5N8EIGqT0kZ13MlOQV/TuskLJsrqOzdbn29RRfIwMb
 e/GPQXd/r9jsRCXB85p3S6xQvKJxLxTuaXn/9ALHymbgHvgfaPS5RjgzD2zhi8sj
 EQiFsb6yAlsTBszEx5s2GJg1TcTT83jPKNZK6EtsGiWJjbfyGz0jFNIA7KnpPio6
 akCYL6Mo1/XdZaylIiJakkreGcUBpB/A/O5lh8gRmSuxCmqw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsvk4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:18:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8eab13d75efso286047b3a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797319090; x=1797923890;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
 b=DZ80NwqBUsD18KeL8i4bSRTucRcP4eUHmENnKBAvVouaE8FRENOSe0AFYEiN8yzsKD
 +jYAGWfFzPlzkTZVcv6bM0OIZaDESJ+V4froE9j7spoVuCtm9/5USWVLqOotAlaWa16R
 TtWt1mzVyu2qJjMyuoeHPSgCyAVM0s7PWrAPFGkRL5HrMlUo+yS0YH28cqeESkVLWJMh
 L7jMWQWqsUOVb86fU7LU/yBy3myg8Iap8z+MJNXRbHb+t0tdrml5mWkDQ9RvNNfeXDGJ
 uUZG3mSjAfPI4O0oxtemOCZxaTFOX5p0YpM3SmtFdp7WbEkL/8XDMJs523cs+3kurLVk
 iN0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319090; x=1797923890;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
 b=VTic4auAnnebWSMjdFlPjVyvBr9ze7Pje8Cj4tKQarv3dtkLI3MKdursPC0DpAoA3t
 ts/b+f39O73XlIpLoYZbvC1iQDJvmKYhEAvhN8ydAS9RtZsI4h/4wyWsA2yVphAsZ38x
 FxIS1Z5moB6C8pot+DpCDC/M4WKq81cilpk3hnyK5wBhPKC3JxGwyWndQqb6gpIWtzwE
 OVXqrgZw3S5E4zVyHU1/uKooU0bZwWwf4wKP0R0pM+1E5qhi/Lgty2R+BVOmWuyb9HLt
 PPTLUT7bUYLXCSqpoDnjans7UbsQOIAXTKWXnJsPallD+DzdlJzFleEgDnNXubaGmGFT
 JIKw==
X-Forwarded-Encrypted: i=1;
 AL+hErGpxoM553PQNMSgKLGd38uwOjEo/FTNE3qatxrr3buycAGMRTLOCJQePs4KIp4F93y7p8O5iET/XPE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhNPG+tFJSKPEAnusC8R/gacB93XuOVbk5JmN47/iruguSNFZG
 OyB0oUs7ZUN1uJWmrZ9S3QPX2d4D7qXwmAwJljbermcuV571hIprYSvOGmA137dU6HzNobqek0R
 uh9frAXmog8Zll5M67j7vuF2TuSuqsJAjdRmea8LqAKnAa9w3/Wl2gXoQH1RatoHibnETPj0=
X-Gm-Gg: AZFdTZefJghyUOWsutDAkIatk+se6j6PxN4MLg1jyShyup61sEkH0/T+JjID1LWQgd4
 QlXEGmNDNMAXgTYV9FesZwiWL7mJgx0LzIvcgznSwrriS+ANP4wSSprqqX5MaPEmQIcEeGqVLjW
 eKNBiWsYTTSO7J/tumxU+soedwa0dT6pwNaN0d8LfPeA8oR4YjJuGcxobjX1GUxbkBA8m45OoYE
 pnh8lvzJ8LBPHrc2tU0vbayI32ZoEjgT85iw0NiXQkDFbBzjV3x3fVWuu5wehd3dpMVum8a9JN/
 YXzOU8ztf3NiBI0pePEfceJviFlndFlSHvlCN1DyRR5JaYZ1EX7zO0WsLPax7OOHm4XlvjwWCGf
 GQvVJDyM/gm25VE79ZS/Bcvy8R8Ed3uH/IL9qG2cHTKZ8yxW8MDMqhtfuPeZof4mq/NUN5NrAAA
 4VhFdXL4RtYw==
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id
 d2e1a72fcca58-8e9ea1de553mr6313748b3a.21.1797319089979; 
 Mon, 14 Dec 2026 23:18:09 -0800 (PST)
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id
 d2e1a72fcca58-8e9ea1de553mr6313729b3a.21.1797319089449; 
 Mon, 14 Dec 2026 23:18:09 -0800 (PST)
Received: from hu-vnama-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f81a4sm1010765b3a.25.2026.12.14.23.18.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:18:09 -0800 (PST)
From: naidu nama <naidu.nama@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch
Cc: naidu nama <naidu.nama@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, quic_riteshk@quicinc.com,
 quic_vproddut@quicinc.com, quic_mkuntuma@quicinc.com,
 mahadevan.p@oss.qualcomm.com, saurabh.anand@oss.qualcomm.com,
 yongxing.mou@oss.qualcomm.com
Subject: [PATCH v2] drm/msm/dp: Skip external DP detection when PHY is off
Date: Tue, 15 Dec 2026 12:47:52 +0530
Message-ID: <20261215071759.2700657-1-naidu.nama@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX7NM7d+/xf6VK
 RVz6GWoXgORPvhD8pOU42Bxp+vkfhsBLANauHfgzdRgMnahhmlZEB5TthJo5wg8DPvBcAGi16V1
 WvQqReeJ63V8zcw7oW+K2k+35+vV3Ko=
X-Proofpoint-ORIG-GUID: z7nZL5kpoMFNHVClUIj45nYi6LVyaROh
X-Proofpoint-GUID: z7nZL5kpoMFNHVClUIj45nYi6LVyaROh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX0s5EFir2GzX+
 AJdevkLpY3aiU4gMoMIc78x2hAdwgKGZRyMizRPF6xsWnIIJi4g2d3j508GbK2/58wc3TEWwTrj
 cK6J18AmVedaK5B6iVLFZhqJcmXfKf8tkw3xL4EZlRKNYcGIUpBCjyApYUHTnBsN/VVFynbGe0x
 akflTr4tVO4P1VQ+voF31bLy4X3xh/DGUgyHDHJ4JuM2PdepzfREjYiFwxqXntNHu8fzBlsec2i
 KHPDEXgHmMF1MYZ/lbTsa4sD7JtOCy6GvwLwwpnUOyqpFV/OE12vTS96fdPFZf+X+t1sbenO3te
 nbI8KXJG6+IGI/CyAAgDv5qAjWSMBE6xV0SeEtWCEUeyPUWt/AS3IpbHkuS77YEn3u6KOc9nWQQ
 MIRqqSZ6dtUQ35JFMF6durKO3vWeMiXkc9PQZyRmZdN7OktgfqqhAGgwifqOdkmCKEkaKngG2MN
 kkMBYmzG7ZZdzinXwEQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20e9b2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3dK6nm-C9oRDsrl9up8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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

A connected external DP sink can assert IRQ_HPD while the host DP PHY is
powered down, including during a resolution switch, suspend/resume, or
Type-C alt-mode transition. DRM may invoke the bridge detect callback
while the link is being reconfigured.

The normal detect path runtime-resumes the DP controller and probes the
sink over AUX. If the DP PHY and its AUX path are not initialized, the
controller may wait for an AUX completion that never arrives. Each
transaction is retried, potentially taking around 16 seconds to time
out. Because HPD processing performs this AUX work synchronously, the
timeout holds up display recovery and can delay the eDP panel from
lighting up.

For external DP, check the PHY state before entering the runtime-PM and
AUX probe path. When the PHY is off, return the cached plugged status
instead. This avoids AUX access before the PHY is ready; normal link
preparation can initialize the PHY before communicating with the sink.

Signed-off-by: naidu nama <naidu.nama@oss.qualcomm.com>
---
Changes in v2:
- Updated the commit message
- Addressed the sashiko review comments
- If the external DP PHY is not initialized, detection returns the cached plugged status immediately.
- It therefore avoids runtime-resuming the controller or attempting AUX/DPCD reads while the PHY’s AUX path may be unavailable.
- Link to v1: https://lore.kernel.org/all/1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com/

 drivers/gpu/drm/msm/dp/dp_display.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..736691ed64e3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -515,6 +515,14 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	/* IRQ_HPD handling accesses the sink over AUX; require an active PHY. */
+	if (!dp->phy_initialized) {
+		drm_dbg_dp(dp->drm_dev,
+			"skip IRQ_HPD: plugged=%d phy_initialized=%d\n",
+			dp->plugged, dp->phy_initialized);
+		return 0;
+	}
+
 	/* check for any test request issued by sink */
 	rc = msm_dp_link_process_request(dp->link);
 	if (!rc) {
@@ -912,6 +920,16 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	priv = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
 	guard(mutex)(&priv->plugged_lock);
+
+	if (!dp->is_edp && !priv->phy_initialized) {
+		status = priv->plugged ? connector_status_connected :
+					connector_status_disconnected;
+		drm_dbg_dp(dp->drm_dev,
+			"detect skipped: external DP PHY is off, plugged=%d\n",
+			priv->plugged);
+		return status;
+	}
+
 	ret = pm_runtime_resume_and_get(&dp->pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
-- 
2.43.0

