Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8063F606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cn+HRK3k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 844A010E42B;
	Wed, 16 Dec 2026 23:19:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F3F110E384
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:11 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6v991411389
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=3ZNKHNk0cdKwtu/KUovopH
 GB9r4vnKOMh+1LxZbncHU=; b=RNLMPbMmwhbQtiDWhVdQzRMZZ1dELP/3lBB/tS
 RzEzoR0orAqvX3LJEo80k2WdO7YbxvyXhx0+U3mzxn7VmqOJlZT7mGYPJ6gwYp3g
 y85X8rH3ucc3n4ALL5FMomUKRX9aZ8u8n5H686ZrJmdGh52ILa57iIMWJJWQRWKA
 r9Uru7M3ilNP1yCq2ONH5ITMTDyz01xa81J8FDofuHZEiTAKm5oVoCAB/yUuUb/c
 P6hNIMnPZe5ActWf5XsT2AtoR/Xb4RKO3w7Nvp5qc/61nUtSjRL1R+aU/nGfyDcU
 Cb9QOiOtBSH1wb0GKfWhy5XTPTCtZZGdCkFqurx+n9sd+Haw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kaeg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e2baaf7599so142140b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463149; x=1798067949;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
 b=cn+HRK3kmwO4Aa7nRubdBSdO3w+nzl3wAwOYv2zqmOpxzpY63qBBXguk772U3YryZA
 6sjdqCIQbf0ncV+O22FqkBitfQ3guRHUYDeXGQcpkiNA5AITS+S2px73z4GXBEwea45J
 /74P6nG8/LDPPbljsR3Vj731Tq8woy0rHJN+2vi6dQWH7xJ0FEK8/x83r50eSEpAEGW7
 3b1ha+IJVwgjtD2F6snu5FZb/U2mWngoWpVbi6fjqm9ctQSgqAtE4O5LWveBVbYfhFkw
 A0lTbFQWZvIViGMAizCl0GUv6dSMdmZzAD0HBGj8RDZYoe2jdZ2+XEX+ZKjbHx8JOwwS
 wJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463149; x=1798067949;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
 b=d01oigWGC80lWGjL0FK8liKVg35yZA2eXe3OkXOKnBz0ZqiEcsP4dAI0o33/ImA6MW
 iq9DYHn4UCVjxte0rwT7xgDxFuDWvqlN+RueAD8Hvf+kW/+YC6cimYOoRVHOM6pHsAsV
 1kVhH4VEv7ZV3D/6kOApvnVgN25OgxrjtZdjkOe69y4SU53GTiBuKAbYzQb6e93FwwvW
 pgRTw3nJhlKKQnYAdDoZiGqZtvAUn5WDaBQ1rCfU0SLP7uQaGKO8bdzQkjifaX6zTaYF
 yB/gDDJGbfgRUhnM98yjKwf5wBAoIQdYUGv80PhQbcAxElnB3LhMQix8fQuFUSW9tqdU
 ld9A==
X-Gm-Message-State: AB4q+uEEnh4yXRgktFTNTakOGYrEIE5FOmsh1o/TJhvP55q4d7/6aY70
 KEQs9Rk8jcyt/0TNdsUEgs3UDP6QKoR8iyjiUa5GChoqE6vAlHUlY3MOe876+kASWprisOn86R1
 svJyWoFgAtHGRg8WqPP0TasPD+7zK2qam3CbXZ4PgDMV1aoH5+Id5nBJQgj05y41x1FwyW9YXR6
 37Px8=
X-Gm-Gg: AZFdTZcPWl1ZBhbcDn8ri87f7lGbYv3qdej78jaqQn8IIc64erRgG++dE3p+KxvxwgB
 Y6EGExhXaClgCLvowiN/BFNkSQ/YQz7+h6s66QRi+moqXv+WEmFNEsHqKSfF81vD6Khu6bnIxSY
 /xjJr9r0avgenkSGlmdAdOr7CbIxO9m2HJXUo6Bx6WfVKr1kV4AEBr6fDF3pDFsmN81LWT0oj+o
 +ifaqTwhHPzYbLFrfUAn6qUPOG4X066iepPNc5Pl/0j+8KPilC5MXAvmrzfVJzQZrXmOqtdRhKg
 sYw2MSICsipK31bhnmFnP2zXGRjlN4kJ4BtWMPRAGfy92/QiFL6tiywpNk7xn5i5F+tND0v828m
 u2mx55KmRbE5OLyzl0HGG8MsodJiKxnv/RT/poGwY7ne0tWJ+KFUME2QnhtBvXI1J2j/O/mWBev
 wzqADmpsAcA+7yR5oepW/Y8sfPKleM9kODBU7gdgGnx6aDRxNeXNbIdxbCqdPvlW5+oWdpbT18
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id
 98e67ed59e1d1-3b96981a37emr308131a91.31.1797463149366; 
 Wed, 16 Dec 2026 15:19:09 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id
 98e67ed59e1d1-3b96981a37emr308105a91.31.1797463148926; 
 Wed, 16 Dec 2026 15:19:08 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b96d777485sm7499a91.1.2026.12.16.15.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:08 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Marijn Suijten <marijn.suijten@somainline.org>,
 Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH v2 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Wed, 16 Dec 2026 15:18:45 -0800
Message-ID: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: BtyGksxhBSyrsFMN7NL020fZnj43PgWN
X-Proofpoint-GUID: BtyGksxhBSyrsFMN7NL020fZnj43PgWN
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c6e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I43Fi3qS6dOzkz3fjb4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5+glODtPyI4G
 IqigQ/rH6hCExIg+6THAI54fjoK7WE3gyxRfRBPIKcQ9E0pRwBOG2UXq56lgo+PWgH+4LfOYOhn
 khMyly3EdIdWSHtUn6Z49XNuynjbBHM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4cJ9TfIi5VJt
 xVnkto0NWKq1/AaVF7n727Z50og+pIGDfz6tphRDgyloWtEJ3n95uMGe6XjSYfkyO96GWy9tp9U
 4aoqx7SvL8oshHm7DOjY1ieUqhBDd5Ci4/4jv0w+K0+8HoQkP1kLU/W3gFclOuI54AiqYZ6b/6x
 XH/ikL3ijEf5PNpbRrc6xvLm7ecYo96EZk9TvzVgbM0s9AwV/vtz8MW005VgxvQztiD//5jj/WD
 ui73gUxqifTrx/Qx7RHRCjg/6pTFp5ltu3V7BE2VepZzYO0czLQdrBg+ROH2HcrypPOvA0MuLGx
 SItxTP8TNTum0/2jbceUjIraT2mrE9hKp8vcKlDzKu5VoZI8lraMYNLKixUfRzhGpakSV2oSbfd
 OSEyE3h72vxwrP1xlQTDbdk0t4UnnjuUyySOFvqtAT+UiwNQRWuMFwK0egv+xgRejvpEof3vmck
 mS7BndlcZ4Zb9NYBgig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

The first two patches are small additions to dma_fence/sync_file used
later in the series.

v2:
- Collect tags
- Use dma_fence_get_stub()
- Link to v1: https://lore.kernel.org/dri-devel/20261215223743.233144-1-robin.clark@oss.qualcomm.com

Jiwoo Kim (1):
  drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs

Rob Clark (6):
  dma-buf/dma-fence: Add cleanup helper
  dma-buf/sync-file: Allow split allocation/initialization
  drm/msm/gem: Split sync_file alloc/init
  drm/msm/gem: Fix leaked obj in error path cleanup
  drm/msm/gem: Move unusable status under the VM's lock
  drm/msm/gem: Add VMA map_fence

 drivers/dma-buf/sync_file.c       |  30 +++++-
 drivers/gpu/drm/msm/msm_gem.h     |  46 +++++++--
 drivers/gpu/drm/msm/msm_gem_vma.c | 154 ++++++++++++++++++++++++------
 include/linux/dma-fence.h         |   2 +
 include/linux/sync_file.h         |   2 +
 5 files changed, 195 insertions(+), 39 deletions(-)

-- 
2.56.1

