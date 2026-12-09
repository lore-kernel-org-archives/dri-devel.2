Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A574606A331
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bvtcXrYl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 943581125D1;
	Wed,  9 Dec 2026 19:25:22 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 076801125D1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:25:11 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9IfCOs008777
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:25:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y
 35nbdR78=; b=Ff0JHgYsB1ptGU0n0IGPTttIt2R64k8hpsPHLOBsSoJkAmWV+qs
 iEfbse1jwri2Lpq8Pqg7I38/OaEPTEiex07IJGXqTnIh9WHvOFDY/TXIJlHLWm8a
 g9QAD5iEtz0xBFqCA3fxLUitDeEwXG/b288G+m2IFBVnpfmKQMYv61GQpphhhd1F
 BqWMBbHQXSMFYXoUM0YZXFCqlb6omZpeTGBn+WqGIn6VcCD1Zlk3IAIaHbmySdC1
 NPX3xE/P6cb2T0o4Ekjx6aL9hhA/QRs7EzXO5bWBfeiWjOujvrUb8swRj8l+WjnX
 AKpkM+YVodfcTMS/0CMJRRU9+aQtOCqkiag==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005eh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:25:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e4825e0729so1455037b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844309; x=1797449109;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
 b=bvtcXrYlbKZv1ZGSNPS/QkdQdNSWvD+c7ugjdiqgKlI98RfCFfYSfqTWJjbownWp19
 IxZd42Oy4K32ZFqt9MvsM5WSTxZVZwL8XCJfpWNlYdVnDHUve5U6ueLvnAyw5aJo3pol
 RrNb5WnE8YMSnq3I3t2BCVhIgUThYNoA1RLlE8kmWBporKxJpCtFfp6jZ36hiRCTJH29
 7t4JhJwfBLametcXKRGMMdZyX7mGtXyA3hV4jCX1ZJchQ0KoeuFDq5JPohlkxv4sXIBe
 bZiTzlmT2JWzjC3BHWIlUv5oEoD0XxHcFR3HggIzuLM3WaicIVF/FXVHaXMOydIyZmoE
 pO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844309; x=1797449109;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
 b=He7JPZu4OVjw8ZVI2KHF5GUkv/Os/nUmMvHFP1fhLaPQyC7niGgb/c0NKYj6RfDcr7
 ohMTg+f5/OJJXtY1bkuPXlmgQSU/j/0JgyzUzJ3/RB4YZ/6xervJwN7mOiwx+/uq4R/Y
 7Q11pJ+jAO3ppgTA+YuzdvDbwntFOT43LnBC/ZRLz8g/A82imIaSA37dGjbiaHK2RxEh
 pKQQT3QsVIG1SniYnwpqNZUpfFZPyzsRIgoxZp1y1C4d8UHRoQ4te+v+/sVCfNxn6K9V
 QXQekZEDFaUV/VRT1NCoupWulqcySwXKU0mrY0V99xfhT5U9AwJeovzIjkJrxSzffGFy
 YbAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEdJdtNBgKXdUBLOYG+x3VjSco+JMCMobfaQuCSoe1cgO6nb2oKVFSzWpzTsRtDkI/YKY4EuHKueNg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHULVWXgaL9/CEKIqDnUiKPTGTUCY0iVuPlipxasH+14AVTduoN
 tVZfeZSyaRCmsrcGcoSffDlTMYm8/6gKPO9UrQDtynyvcOmYL28pOFlpqMKnSSz6ckrRyIVAWUa
 t3BLTqarJ0uqbOmDkHBpEYR3km716KyF/SYVIxUHQ+rqsn7LbNyWVEyJSBt5ZpKld4zZVUac=
X-Gm-Gg: AZFdTZfPZ6NS6CwW3Urq7Wxrsjq+qfAQCU5IntVE3U4kAc7N4Ke+YUk8vZCwa52EVG3
 udtOVW/VT4fsM6bN1jxCcG8sT9B+EQTSqQGm9SW13cPkZ0KaJdhnD6gGAvrrb3oYVvw/x19EOMT
 X9JZohqCYDkHIEWszGdHPtu6HDOKMHrGk0bnEUxBj6Vqh45NNhY5kz8xGWyFKpaDbhDCNBMTyL/
 potIbGEkQzfOictZ2X4qrNyx1VAVVXP7tseqIMezJ1oppCU7r59aOe8RTYOsCg0aU4baxeYSThq
 Es9H55k1DL0AwpyY72SACODkYSmrc8ZlNsKS/SDQxX3fB657bN5GytRxvIYQxWVify4vN6tZvdR
 cggaxph6RYCBRkBcuS7hF72a/jx+d7/XMqLEML78FYHk/hbVup3MVKLlbT2SY6OaVAx0HZhJhAg
 Ad
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id
 98e67ed59e1d1-3b86f504d87mr3925193a91.25.1796844309427; 
 Wed, 09 Dec 2026 11:25:09 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id
 98e67ed59e1d1-3b86f504d87mr3925165a91.25.1796844308823; 
 Wed, 09 Dec 2026 11:25:08 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.24.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:25:08 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:42 +0530
Message-ID: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: EULTI8FuXr6HTZfaeCZeRvVMdID5Vzu_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXwHbTc/rOKKI8
 wqW7rAy8qsw3ej+AkYr1MJ69MWV8aZGzHRb0QrzKmcbw0muocIfX18VpC0+nKBDXp6h4J40Qk+R
 RQcSihxUCG+/mFpnw7kMSwb4uJ60GP2YcBGW1kAYGK8M3xWCLPZojCK2/5UYJlrrrv43Z/as/Tc
 TTcticYO4NZbIvgE2LtozBjHgy8TKKpLE5TZB87OMhMfsSZ0/+dR6mcothEs4OEdmbszT3hnBR7
 vributI0iKsvqBJ5a0KphwALBpQ2N/o5BYWYtLAKxBAFLKuwPruglKLuFQ5aQ7bG2CojwpTNu6B
 YXrzVWKiSIK1v00XfAcOSfBjHF9bYsjn72p2DPnCw9WuUeB0fO6LI+HBk/B/0O5SIEROjlOZbnT
 bg1O2V+ju1bqKDp4Bo2Jz51Asozq37vwd3/K/J9U13dD9mSU76iB7Rlg6zExsqx9UbnimmgzS2r
 CFfarzypw0V6DHmZnGQ==
X-Proofpoint-ORIG-GUID: EULTI8FuXr6HTZfaeCZeRvVMdID5Vzu_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX5JVrBty1LqSL
 Q6suMB8kbD/L3/j7UmhhWaaVeFViGClGxtXWjq9qlqgE1hkhRcE/w6sFoehfjjwpYB0EoVdCb9A
 zd5HghCDcB3d/2dYcQoaRF/tcIpPsfc=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab16 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HLFs0uR_R7ZgEvxmAyIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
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

In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
public function, migrate every user to the new PAS context-aware API
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

This series migrates every remaining caller of the deprecated APIs
(qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.

Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Changes in v4:
 - Addressed Sasiko comments and added new R-b tags.
 -  Link to v3: https://lore.kernel.org/lkml/20261116162148.2864501-1-mukesh.ojha@oss.qualcomm.com/

Changes in v3:
 - Added Acked by tag.
 - Fixed build warning.
 - Link to v2: https://lore.kernel.org/lkml/20261113185009.157893-1-mukesh.ojha@oss.qualcomm.com/

Changes in v2:
 - Addressed Sasiko comments.
 - Addressed Alex comment and added 1/9 as new patch in this
   series and use the  API to other patches.
 - Commit description change.
 - Link to v1: https://lore.kernel.org/lkml/20260925155737.4161358-1-mukesh.ojha@oss.qualcomm.com/

Mukesh Ojha (9):
  firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated
    context
  remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: iris: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: venus: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  net: ipa: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  soc: qcom: mdt_loader: remove qcom_mdt_load()
  firmware: qcom: pas: remove qcom_pas_auth_and_reset()

 drivers/firmware/qcom/qcom_pas.c              | 42 +++++++------
 drivers/firmware/qcom/qcom_pas.h              |  3 -
 drivers/firmware/qcom/qcom_pas_tee.c          |  6 --
 drivers/firmware/qcom/qcom_scm.c              |  7 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.c       | 22 ++-----
 drivers/media/platform/qcom/iris/iris_core.h  |  3 +
 .../media/platform/qcom/iris/iris_firmware.c  |  9 +--
 drivers/media/platform/qcom/venus/core.h      |  2 +
 drivers/media/platform/qcom/venus/firmware.c  | 29 ++++-----
 drivers/net/ipa/ipa_main.c                    | 23 +++----
 drivers/net/wireless/ath/ath12k/ahb.c         | 23 ++++---
 drivers/remoteproc/qcom_wcnss.c               | 12 ++--
 drivers/soc/qcom/mdt_loader.c                 | 63 +++++++------------
 include/linux/firmware/qcom/qcom_pas.h        |  3 +-
 include/linux/soc/qcom/mdt_loader.h           | 12 ----
 15 files changed, 109 insertions(+), 150 deletions(-)

-- 
2.56.1

