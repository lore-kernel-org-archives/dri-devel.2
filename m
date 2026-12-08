Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC27E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=CJHvlA/F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1301410E4B0;
	Tue,  8 Dec 2026 07:13:07 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF8910E4B0;
 Tue,  8 Dec 2026 07:13:00 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B86CRcE2388559; Tue, 8 Dec 2026 07:12:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=Uw0GcxDhqkncizwJa4iiE3j
 vRJ9NxGCKvzba37jttfI=; b=CJHvlA/Ft3R9IPmgYgzqdks7HuShXe1Z6m3QhzD
 6xcsKvODxE5JPFgxKTKGO5TxwRRIjftJ++hO54sFp68WZs+kPYxltT/bNCA3fw9f
 8Dz3JJhatJsYGiN4CR0Wr9dIGez5MfAbxUKeRm8HB5huDbDQYeoPqyddGuDHqMg9
 uzTttIrw8X4mVapu7yhkEn9VxMoSXchgEswvoP5djhfzvt8c/LFdxwKRpc36HXW/
 pJ6zAAwPjYCl+dYeQ51PsAMcZ/afhVNX6cZiyesVXziRymjzHVmq0qXFno+3qbQL
 vXtHq1StNhAWgyBtM2hhVfGthP9PKhhLJKQ1YteR38IPa3A==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff0dxa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 08 Dec 2026 07:12:52 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:12:48 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v2 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Date: Tue, 8 Dec 2026 12:42:19 +0530
Message-ID: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANOtF2sC/32Nyw6CMBBFf4V0bQ0tb1f+hyENDCOMEaptaSSEf
 7fg3s1Nzs19rMyiIbTsEq3MoCdLegogTxGDoZl65NQFZjKWuQjCO/TqPaNZFGlwT3WnD49LqGT
 VZCJPUxaaL4PBPlZv9Y/t3D4Q3D61JwayTpvluPViz/1/8IILXmYJQJyURdoWVxp7h3AGPbJ62
 7YvueS9nMkAAAA=
X-Change-ID: 20261202-dev_query_ioctl_fix-08c929a51644
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Binns <frank.binns@imgtec.com>, "Matt
 Coster" <opensource@mtcoster.net>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=847;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=ig0iqaRTgmTi5p+RFq1lC1ysfvcu8r9NGQyAd8K2x+U=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF63uMuCzl7xekjNJ3F4D4xOf564TSxBZGDSSz
 vsaeUdHTUaJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxet7gAKCRDQJndZfgLx
 cPt+D/9WhrkeB6L3hCkVuInRkXOqXtfgVt45hxztWqdqfRG6XevM0w4G5kx8Sy4Ln1Iqn+3wAmx
 WIUrUefyDKbJodQ+RSxqYc11IipAAGTFcf/WY6okNh7V/gfYFBRD5HXtKsex1gWGPCH79NOjF/U
 H8IqA0eaXmh/rTGUdBq7JliPgc2a6P3/tJ6lnTNg7nCEsYkNDdSKt6KAvf6exPv+HYXUWtZXuNU
 Mntd7naxwvdmQBT6JMfDLv1Swl1YnmB9jzZj8L2/mctoQ75StFllqzOhDPMevlsKXy9/3FTL+tZ
 EYJktc4tsRe7p1xYq9sG1rprJt5Cu+03zKqGUtFrqR6S9bX3RZjFwWB7fGoi4gMi5xZpYqBR2B0
 xNWdh/fVaug4RnsQ5AmW3YFkQqP/qw/QLlcMlweC+1FNlBBfpT0EIc4LwSH1P1ZyZaM0aiJLpwA
 qi2V6flTtV8fAiRr1e5gbdsTS5/F6IQTxeDLQLL4NYjGa+ItbhQwEIRM+dwfmPgrWPVeazFpaIV
 eKxB5JMxsgfIQ9AgHKpcCtACBNBiIG9L8Cdd2fgiA3JcGY6kJV1TdvI9is1xMlGD2q6FvV75qXR
 rQWkMVYcMhlyqGyfHCoTZjTgYC93U8ZJFFeNMYOkDqhZqMc2fZCx3KrFAdXdVj8V+t1hJW6cyDj
 HPDyhbIL1UqPl6A==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b17adf4 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=zKCsWUtxrBWCoqWNUSMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX783aO09i+dgU
 1kMzGAybj74o1b8UR7PwgysnPhFAH0vttwMqNHjxLQZ2bfztxYd5UCaolY90nfIXGmb2ITMXfpb
 Gx38NRO6BALWmSng2hT+6scy3mpD26Kri1vCT9CJNswz0ZW5uZc+asLeZSugYWgYBxx5FLAVRtC
 32+kczJ+4jdUsoCWEvvGx/y5uXAGNjofFEbUoJSd7aBIVAlzsi49uCOB104fxJO6AObGmkMJWmW
 CNJg2aA2Fsm9Tb/g6MbvmoXrGqHm6fLSZup9z+7LKVWK0xrhyGHOYxuOScOwbkn7STjnoism/AN
 etzCXTuk44p0FjWQL4wodpURRsPCzbe/VqY8SweqgyWg3hvvBjt2lUs6PvjjdZyEUr9r7MJ0A9H
 zDHbO0Jl+rV0HbyVLUXsq4ugM5chk2kDtz8FKn9Tj5ZO7X7zLFzWm4YpLTJMIMT/zGyHhgiKDsk
 Dg6itv232D0Gn1CjF3A==
X-Proofpoint-GUID: 7IeArxeeZOEIjVbseS1tpOX4bDFPYBTA
X-Proofpoint-ORIG-GUID: 7IeArxeeZOEIjVbseS1tpOX4bDFPYBTA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX1Oov/+danYF+
 oLAtklFnQmMWWEAg/JRPQDa4m/BddvPUKFYXZAmPyed/aKgk7gIosf+DMfTFIK5Gp3AcRhXol5c
 +qnTvyL7LjQI7hMLY5O2+UyKVwQ3Et8=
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

Update GPU info type handling under dev_query IOCTL to enforce
zero padding field expectation.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v2:
- Resolved the issue raised by Sashiko related to GPU info input reading.
- Link to v1: https://patch.msgid.link/20261202-dev_query_ioctl_fix-v1-1-853cc03874b7@imgtec.com

---
Brajesh Gupta (2):
      drm/imagination: Read complete input struct for runtime info query
      drm/imagination: Add padding field check for GPU info query

 drivers/gpu/drm/imagination/pvr_drv.c | 6 ++++++
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261202-dev_query_ioctl_fix-08c929a51644

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

