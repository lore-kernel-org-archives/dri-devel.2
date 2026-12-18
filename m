Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE4E60A260A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyyyR0i7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A606113652;
	Fri, 18 Dec 2026 12:37:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD3E411365B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:59 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfqon2454430
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=CN2LCegwaC3u09UK
 I0Xk/VlA8MRx1HJvmW7nVN50tg6Db6yxIwuCBDunIqXhvHDPWANujNGqeSdsKEaG
 UIIdmQ1hb0CI8oCLOnBE+YPyUvGt9b8qDrcpaa67sPdibz5PmuxjZlpMcMztXaoC
 d4OQ4EaCJct3bJ4EWAPEuXGQVs2dduzrKK35JQJVYuVdjF83qA7ZKVg6l9L7ZTHv
 ZeRqwHNzFHyF6E4kOFKX/uudd1ANOvLEemDw0uSeIowi1rFE4MjDlGN9m7fxwMQr
 d6GPBeyF9j7WC1hTHCqEsU5beLz6MwdsHJ6JSdYC5Ksdc3RvsPlOlbaI+vP2Gh48
 Z6FLlg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1gw4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b626b43b1dso710947a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597418; x=1798202218;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
 b=gyyyR0i7/XlsWhKGXE9KuQ9ijM4tg8DD33DF16QVa8QI4Mb3gYXvDrPV1syq7W1LGy
 fqeTzKxUE1atHXY9DkoeTL8PD2J3h5aiDjjz7xJf/0tZ8A6n8jAKwSCT5lvhcInOD9/n
 OISfclP2dkj7am10SZ5BQuyUnkA6JPId2Jjfwfe0+PlZzi3sfTk3lnITe6WYEmMb6xYw
 sVhfDLHDTmrAXVMDNJzj0pR/GdpbUSdNjALVlsYnKxWleq3/fsFLIjkBuFdJ0ctjn6gE
 AN7oWC2WeXTWFV0yfm5a1xqOPJmiDeKbRrINIoc7pZQ44XZoHYjL8BMMiQdMgHUhv0Sf
 lArw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597418; x=1798202218;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
 b=vO26DroYMH2z6sDU8pkgo/zpfCyYsBFnpobcJREGnVPJoGHJNBXT26qRGS/hPOPQCj
 IJeQPfB7jbptYPo+D/Gh261Idqdi4BvRPOoEgPLeRSD7zucqagAJtTBr6GZ70r1Veq12
 6d7aesYdpa7uCAJqy1Vzawp6uP+nhc7na0SmsAcQUPOfE8WOSnHn7wqTF7GeUyloJvgs
 LwBg/42lPhmLNvQKCpsTb/F70l2RBSg5WPwnZOuh4OOaGYw/v8loCOsJuiCOAlLimhaX
 fFPP7DA0yHQdejOaaVxaMCa+x3zam6dHx0Bh6EnRteMPXQvufHjRqhME4o7G/oHovYJF
 e/Qg==
X-Forwarded-Encrypted: i=1;
 AL+hErHf0PMppfD49sbB9qZTntYMggDzOd8A+LGcW0/XqMlxqRuVIKMwcppDPriWXZqo1vLJfyLhvwElI74=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFBE79G1KMKq9FiDfI2WBM8n03oS/5MHj4p0jdVQdsyYq5ipLpg
 S9kCRvLOmCkwjnz0HAIh515B87EI7OAH0sQD1D/XFp2ZWPYMHrMn62BFYh0hGX2nJqwOOxP3U7a
 SZz3rg3tuk/EeOrlOLsTbn2O1yHWTPEUlzs6HN4QSpIIvUvfpudlJ/IMnK/xRHkLie5OVvt4=
X-Gm-Gg: AZFdTZfob91NEuphcynmizYs/7qvpcv7wQeTNylZC4qR3VGdbY7nCuE4zvjbaWnQan6
 NC+KuG15T9Pn8VAtLVE/AhL5x7E49olAir0VPhq/0ZYF+91pF4xSfN9iukvkaR1qM3L0Mbi4nKV
 RG67h94M9rUKoMmqAk+rdb3Pb6JA0kXpJo4I/Cy2w1uNo7R2yKu38MD3vQ7edJksEWzSWrzpnxo
 UEEZgpzs9zdsNuCmJ8MDmIH7cR9jXkYjp8kcu7SlLBmsFFdIeEkqrjil03oV5TA/6RNcg1hxE33
 i9z8CxivhmS0gpeeSvcrBZpAbAQg/QE1+Ppu5akVtlw5jq9/WNSasEPdEgaCgcF3QRP8755dwfd
 4e4BE0odQEr/NjlEFUT+OBQtebrwLk34b/AxNv8F36V3SVZwpGP2ObiRQhu6/jI857yIH62ig2Z
 /d/gHUjkd3+uY=
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id
 98e67ed59e1d1-3b97000836cmr3114476a91.10.1797597417819; 
 Fri, 18 Dec 2026 04:36:57 -0800 (PST)
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id
 98e67ed59e1d1-3b97000836cmr3114432a91.10.1797597417313; 
 Fri, 18 Dec 2026 04:36:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:36:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:43 +0530
Subject: [PATCH v6 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-8-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=fwuoHIGb5QMxKr4P7gMjSUrDENQILoc6oWMLEDwnJBXeHfZAGy+GOzZRiPoNWN54mSCtjffAj
 /FvcVE7nftVCP0F++UMYWoihJ8fT+6adKI2jRiBH2jLReRsBlCz1Gi2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: xIySaNKnPXya-IGIp9A2nDDe-FZzcf3g
X-Proofpoint-ORIG-GUID: xIySaNKnPXya-IGIp9A2nDDe-FZzcf3g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX25CRFFMJECrj
 PqW5ENWXKbfa+o0OU361mulaKla25hFPpGIrCGDRWCAfOeouwWpdDMfHMFufTEBECLp2crRlAjo
 FSJQwPGXzxCC0VIaO+Z4SScS6emtXO7XoGMVKteblZQte0DdowOlzkmdM3FIH0gNG0e4jkVDjR6
 4vRhJCp2SWGHULRsIR2yg5ipZ3bmR2TpHk07SqFaQoENXMq5ZmUpp48frdIh5SgE6MFwfkPhS+V
 ByAbRENba5XMFJxhrvlRuTP+4nqOEYadLuTVUEfLGaAt106sT8FRnndPWnkGLWpnjpuXoE/ik64
 ryz6v/cVAS1cVwPkHHVlKiichju/rXYLzTvFJKqyIo/ZaY/slVquynNxwMdtdEn4X//vRpJZbj8
 zQamrZwG8Fpu/5TUcZcOu6RPGTDyMFVMWPLevpW5EFnXkJlJ1qw8L+ozQpc+i5nebhgR27/oS0b
 Yky35doH7OT1px0x14A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXztl5VW2BXhVs
 Lgy+7K4zJfoHPPNgLm4PLV+rCwe7FK7wrgo3MlIagdjYfwHM/NTggBzZSAtTqs+nB7ae1HgK/uQ
 gToQ7o9cKUf2cq0OPf8A2cX7w+Qxon0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2528ea cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

