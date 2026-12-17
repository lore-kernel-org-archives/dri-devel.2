Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1C4606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDYEyUkv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 727A71132DD;
	Thu, 17 Dec 2026 18:00:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92B661132E0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:03 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8VV72713775
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=R6Hzbh47l403TriOuVCLdA
 4lWu8hso8eToruy7agJ5U=; b=iF+KeGNbTRIi/6z5kf6fdFGtt+f2oIAZE5QRKK
 ZYmcvWDRKRUd15s4HaFIlg27Ykdjw3tNc578YanS+gRmKh7+qLEaG7AGDDR0Husf
 InADtjt0ttb5Zu/qEwFBr9/MgJ5MbAlPV6XtNENjiCAHt6rz2UEwOnw6eCwVrbNs
 n3td1sKL6BzdhXyTbo3fUAy6/+K4YLSum5h0mykUwos8R4V1X/lH1tTChm3dDyDk
 lbArnQbVDyyW+63J6MA2duImEEI5MaXq0qBJtS+cZ5c198GF2We28MqoWCnurkER
 wepd2kTcDBKB5CLvxtSLAsxzoxcnqiLdjq8iG87Yw9wuI2ng==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtxwv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f02c63901aso10885915ad.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530401; x=1798135201;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
 b=NDYEyUkvFktYqqWAUiXjobbujSNQntc59orS4SRdh+9hrAo2Qgi4w6wRpPCAWoFsGM
 bVUWnLPjqxSzMCEZ3zIN8vM9GYIaa9M1zx8zVzo0YkMvVPXmU0ow3UzmH2FYAcdMaYCe
 lfIG7cLgHY/7avtSBF/hl9aqrDHm7j7YmDG4eK95dvlFlZviY8XIaSY0JANi66MkoN6P
 6wQoCsfs2JIZF6EgFf69SqYwE0jSg+uFvU9YxfjBp2IvHCuj4g3MCXnvgO02e0SsqLZr
 M95rPDf4MDl1Z2EpmKSIcCM6M5IoaJmfIrzoNvQAWXgNg5KA5klJNjPul2jbgTrUhUFV
 N0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530401; x=1798135201;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
 b=BaGtmVbwPXmevHHPRUEDNG/INLx07Eyot9zR8o9LXeAYc/m5clVKrSAhibNvaXHVCB
 PjkPl+mO401Jct9cecyeHDyL40NOM2WZd+a4cB3to4guANwZ87qqjS1RFXPA4/fOfiuJ
 aZVVzxdkJGcMAcdSLkljD7aPjKGOTOZfyx5tMN9ltnRjnPHgSjBNdELVqne046GuEcFB
 2SpLMUV7GcptC3NVG+bSk1wZYzroIvRJ0BUAqGIrxkQ4GGDm9RhhkCsta2Va8pekqmbI
 rruRDDkJ8Y70t2z5CoSj/1btCCcIFImcunuhtRy4byDFOLXudBpzs1vUVWLlqCueXWrl
 P67Q==
X-Gm-Message-State: AB4q+uEgZE15EC6Ii2DQmY3rL9fJ2lH0moWorCFegAb/22Xm6+KWB2ra
 3gq2vAvMj5PwSWKcMtWhjgZGobtSrt4lvSEOMnPwWng7UOydelJdCzerQEFFAbJi7lIP+V0GOZ0
 j3Og+iXextUhNHp5YlFEOv2XuEao7fngOnes73uk3ETSgcVdZm2o7lRL6YN5fcC/A3tN071DHuQ
 zq028=
X-Gm-Gg: AZFdTZczVvBDHPHgckwiXvi3SzlhjnRbQQzmrXLKkASEPG38ibY5uQfU0QF5TSP+K3U
 jhfbDIwJM/3GNP65YGqVQEStEwqi1nDkeA/3FP/nOMK2MaJ1u7xF2zvi4/dkRzev2o2+SuxlEkB
 DkHr/9UPM9IgG+emUK2TrvEDBragm4cRQIwtvTJBCK3xBClYoVRab9SD2X7fX1FKlfUxAePOb2A
 nrTlFIGSNExxhcJBd47DMEkH/n9mcF2anbs8G1mDxmY4wYIiY3xfX+zVRiIs5z2uwaKbB8mxT7t
 iOjKKEzZwgs5e+yVgqYSwvMf/zEkPXjs76Y4W5+VNykZxJWsmwZz958U3OJdy51Bd9kUFLDZ3z7
 JRl+rz6neOxRZXDrWnA6pTPZVsY8kN2ex5Uqhh9Pb4881tcHBXM74cZr9zhRSHUMMmN/cdkUIJi
 61WzCcHIv9vAFVqq61vZWxMW/Om9gddlCPBvz2bso41ffAnHkHKA/v6Re3CgjvJBqJz64AXEs=
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id
 d9443c01a7336-2f5490220e8mr24628205ad.41.1797530401320; 
 Thu, 17 Dec 2026 10:00:01 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id
 d9443c01a7336-2f5490220e8mr24627885ad.41.1797530400686; 
 Thu, 17 Dec 2026 10:00:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a28b20sm83750415ad.20.2026.12.17.10.00.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:00 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, David Airlie <airlied@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v6 0/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:46 -0800
Message-ID: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242322 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VK4QIWsOcLTfjITZmJwA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ZT4gdbnKxaX4FfXLGRP9m58lNfSuTqpu
X-Proofpoint-GUID: ZT4gdbnKxaX4FfXLGRP9m58lNfSuTqpu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXwGA6fyS1VA0J
 F12OBuhGty1ktAPhhdThYV/Iz6HTaDCeUkcfh9E13RKj8Hw6F45wcOff4MSA1EP+zjSXVFD2Rmw
 obaxUWzTP9P6W6DJ5NHYMnv5OsPp1Uuf5oiONNm+CU1nRSLOKbruhKQ/UYwarr0vtwHykuRljwY
 F0KbOuVW89VNmvuz1QjkcWG8T1yq4d9gEacvGA8Ya3QNh3ZDU/eAR6FJjFEJMShk085H+gEzo2d
 joAbG3NBid424C0WKidf9LDE9eio5HJnO/DnpKYOym+WKNDfFHH6eeSb8o1yg+Yz+PgsHAQtZNX
 L0ycZ5qSs7yr89kAp8fE+WiKMggU4/tIBys09izCZXnqBY3f1dmWJs6tysAZl/Ci9WFM5bYlKmg
 gE4DByXQulUC+nKpod2p+zXfqhlGVcmGdYF93YmgfG/RHvk1NY8GNxZw9aYXg7rE7uYjDHBq/vx
 oj9dDSSRQUkqfz7lUFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX90zZGTszC30l
 9pgkfrITrvbxaZ1+qJHlACgZ4seuVdF8yCPF0HxP+VLHJofJfodNjcgOlVApiDmHeUcvhYrA9gT
 3YTTw/t+VcvfnvcIaGRkqgLMkBTTckc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

(only change in v6 is commit msg on the last patch)

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

