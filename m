Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4183606AC58
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kWo/pPzO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03A3E10E701;
	Thu,  3 Dec 2026 15:04:09 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E648010E701;
 Thu,  3 Dec 2026 15:04:01 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B38fLKq2179675; Thu, 3 Dec 2026 15:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=m
 PV4jH6sOvyc4T1qYd7aMiCSbvDxAKiII1gJXCYu8J0=; b=kWo/pPzOzL3xCg6hM
 fgFpEPsrYzAXMG+d3vKielyp4NTy47tVRJ+3LmJmA1t8xTEm50AN/K2qWpNhhC4g
 208DlOhO73ruohUF/YrWJxpkAOXv2jgR6/J7DBGwiYY55ZN1ls4dlH0nL7KauDEV
 6BUYHo5tNoBAfTpUkt56MfjGoxe1uwnBaM+vA8Zxq4/IZ8Urti6NxW8y+XKQpeAC
 Rw056W3PVm04AvXA1ci7FZIkjBlpX8rWrEzNvIAupNafz+pHqC/7BxPBu4wgog2S
 9ejiRxIh6r0rHgE1hoFYlqTFUsJjMjmzcEsQ0/zT/UR3JrDZ+QkJEIhi5ttVQZLu
 joB4A==
Received: from hhmail02.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud3gn2g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 03 Dec 2026 15:03:46 +0000 (GMT)
Received: from NP-A-BELLE.kl.imgtec.org (172.25.4.142) by
 HHMAIL02.hh.imgtec.org (10.100.10.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:03:45 +0000
From: Alessio Belle <alessio.belle@imgtec.com>
To: <luigi.santivetti@imgtec.com>, Suyuan Wang <shyckless@gmail.com>
CC: <donald.robson@imgtec.com>, <mripard@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <maarten.lankhorst@linux.intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <tzimmermann@suse.de>,
 <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>
In-Reply-To: <20261121-pvr-hwrt-common-v2-0-9f53bdf954de@gmail.com>
References: <20261121-pvr-hwrt-common-v2-0-9f53bdf954de@gmail.com>
Subject: Re: [PATCH v2 0/2] drm/imagination: Fix leaks in HWRT data set
 handling
Message-ID: <179631022508.406113.14315266551864764781.b4-ty@b4>
Date: Thu, 3 Dec 2026 15:03:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX6vY5/T2vWJmt
 IS8y8tnMmGDdOY4TC/hJFzCA7uM63uUZ99tatTSzsJXVGTgGpsGhSH8ScZmO6gsdKG4fxQe8wXr
 dNahQlkIN835RpB+8o9bindgDwRdiTU=
X-Proofpoint-GUID: c1ypNZxxGz2PdTEAhMqQji4BLbq6GTXk
X-Proofpoint-ORIG-GUID: c1ypNZxxGz2PdTEAhMqQji4BLbq6GTXk
X-Authority-Analysis: v=2.4 cv=B8csQ+tM c=1 sm=1 tr=0 ts=6b1184d2 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=qUxLKcUkypEA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=UgmMHMaHOTmHacm015cA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX5fWa8eQ9bYGC
 xNgahEj8NArd4t7eyhzas5QO1BHBVyMUiMxTnJ9+mbwoAfNdQDQmu23+l6PWDc0qgH4Ych/NVQE
 6PA3BjPOLzM6z0Kk87y27BIqh2bdPBwXUQ79Kk/SRv5SaU/h8CiFq/IYN/+Oe62HVOWSqZDj+kT
 NRRgQkNVRDIVtLMDDGmS9JYkxSd5+/rBT8/ZULB5L2OGHxIZ6pfR3qBxgyDkR7NjAoca1MMABNN
 EsZxu6aVL/5LvHWzcIQMSMQnU9HVzf64HB0fj4NcyTcIEQ8qv5CvBtp9P8Z9XFgOk9mNAW8+uw8
 zseV/O/LfgZC7pTuYy3OzchkepBJPGmy+DfOfXkx7NMRCtPRzuvikJbEja3YDk27G5zc3BL+ErS
 b8wfbb/hYLfdQwJKGbzCX7ToEMLrWzRMJpedSDWm+EnutsIQwnWwKDCUcjvlFIHjV9ONeqI61KW
 mTBiyvJP16mpQnRKtkw==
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 21 Nov 2026 15:47:18 +0000, Suyuan Wang wrote:
> Patch 1 is v1 with the Fixes tag corrected: the error path that skips
> hwrt_fini_common_fw_structure() came with f1f55ed3ffe4, not with the
> commit that added the ioctl (thanks to the Sashiko review).
> 
> Patch 2 fixes the other leak that review pointed out: the 32-bit layer
> count is truncated into the 16-bit max_rts, so the SRTC and RAA objects
> allocated for layers > 1 can be skipped on destroy.
> 
> [...]

Applied to drm-misc-fixes, thanks!

[1/2] drm/imagination: Destroy the common FW object when HWRT data setup fails
      commit: 804817b9b4fba26c12fb8eb4edad4d4b99a2d848
[2/2] drm/imagination: Don't truncate the layer count in max_rts
      commit: 502ea48d0d8fa5dd0c31dc449efb3d82deef8efe

Best regards,
-- 
Alessio Belle <alessio.belle@imgtec.com>

