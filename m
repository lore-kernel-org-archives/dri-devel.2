Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47419606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=FYOSgfh5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC71810FE77;
	Tue, 15 Dec 2026 12:36:29 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADFEC10E67B;
 Tue, 15 Dec 2026 12:36:20 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF8TABA348499; Tue, 15 Dec 2026 12:36:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=M
 kz4lpZ6Bi2OhitvAZ4MM/ey65weZWbIH6t1pMPnGLM=; b=FYOSgfh5k76p/jq4x
 CKqAyHGk2rDBfdBmPb58qxClaldxuMMqDEx7qFiIc4Dq66OBwxhqGXZeB8O2pWvp
 kTKwVKc3d3vEdg6YLk7xIWBYEy3fg2iqsSrSGScAnbCkjqcgaJYWJ7vyykDVdbxS
 cimQ2CRlFvlstsBMI8ec8fgLmuoZ5lvFYCEWUk1LVsJgx8dVYLW82CKmpDq9L4px
 bJOkgxkoCS/c8fRnEoQl2QJxeESvt0DAayXFNJ0COuuouknJt5On86nQMAyZaZFX
 0G5DppTbO3nWTatGMYLQqjivwZbwfHYQYbSDPaHJInO87NQB4npGzHK+3F/WTwE/
 4X7YQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80anhy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 12:36:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 12:36:08 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 18:05:35 +0530
Subject: [PATCH v2 1/3] drm/imagination: Relax zero-padding requirements
 for DEV_QUERY IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v2-1-90b6a90e4b7b@imgtec.com>
References: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=999;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=HAcx+OIS7Yoy5grc9EHzX+AYu4gfUtmNO2OL8Adaa6Y=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrITQy7VqPu8qTIwYimwxHj9cVypGJ6G9ohCMPG
 Vgs+6WYRDqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayE0MgAKCRDQJndZfgLx
 cJHJD/44PdrFqUhIDh7x/QGWFOFBbxBwIVdt7jSaSjpQTfOW1J7zIrtDucSY7Hu4wG88o7/3Iwo
 XXnm6pcJXFpb8DgZm6kRy/j8dw/f6P6ekixGrJQmDrMXjW2naDSKg/4vHmlB+A5jwro6MdeTiFA
 RXAqjBmD8SoIkVBR262IjOZWx1HTkzWq4Ygsu8ircf9b9iKVvCpxPp0IVrku/wgX5YHMglGr7FD
 uljFN4jLQ93SFvdY56qLG5SZh/xQgOLagMsLblXXgHOhVv5IRhjjszQUt2ajDASEgX7VigM01PQ
 TUc5kwmpMtZt+hT4O75qG7rL4eeA6+iEF7TMHRSXFUvuq1ze2OfQZUasOlrBQbYKMF0zQWfkTNy
 G0YzNLQ1x3b9e8lhArNlTi6Gb4XLgv+qxNl6WOnLA75cqtqP6bMVJ57pE9P1Q1ia01mUe5rlZ4F
 CTif0qt8VWD6EO9+NApJ53eDR/xJiWuZ5EAeXhE/WkmaOXilE9ygCz4A8Iyqd5do9V/+tT19kiq
 HT8ChEb9vDBS5cy4KYig1oF3HXYx26KnJe0dpWSzNiVdi9n5+2H3YWaWYTxssumY/oTsL09v+6s
 c9dmQkpcJ4x3csSSQofR+X5aeJTDVUKepTI6piBU580kE2e5yZTZsqOPopkVCeEmM4c5SR4oUWl
 uAlKtyYT5nlafJQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b21343b cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iqZK_EJEZBiHy-BOLsAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: a8YIhpqeq4AR2k91QnHWYAYyAk3eVsbp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfXxXkQxQlEakVk
 F0wXxKKe9t3/OP6FIKsGNoFb+wap2bTfIAF7lE621gCHqJqAJ3cZ6ES4d37/2gigNqaWppRFLYB
 +XAb+y3z/5tFaHXV6ujEqOss4r8xDxyDJiRzSmU3yXthRyJ5ZtSYPP7gB7WUoTpX4CMlN8a2xTz
 h/dwzPmC2kzQt0mwJ6x5KZF/bmWIdRsGw6p/Ox2wQULEcnebUjYaT+SFPftCx2j/T2cUxOERFoV
 8bsqZLkmufqWZIs01K2lS9wTTkZ2BqjFKJPuuZGigb3MHtLIGK+5Cq2wTUt9I4SltUdaQkHtAIf
 qdxW2wecmgNjaPvNSk8Uk2UohsMQP8O4B0zLpnxzlS0YLS0f708uM2j1mm399PPCM38W6cgkN9x
 46dD2GPDhqzDvF6jXsp1I8hxn6WWJ0/6or8Hhx1mJdqR8YTQ6jh2oTU4lOMk2jZHLkjc850bEfe
 RqU5PcYOQvKJrGY1+BA==
X-Proofpoint-ORIG-GUID: a8YIhpqeq4AR2k91QnHWYAYyAk3eVsbp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX5eNpdFhb3hdd
 jCEx4pNu2aK33eldzD2WPVykOZVfG+/vGNwWyOQSpKso5Yj5PUJz0mpemL1nXrCCaFQN7je5PEl
 rVPWMYOSQWWu3HbU9GmdHZPkojyyAYM=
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

Remove the requirement to enforce zero-initialized padding fields on
input parameters for output-only DEV_QUERY IOCTLs.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 include/uapi/drm/pvr_drm.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index d8e9c457c0e7..75541e7d6c21 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -33,8 +33,9 @@ extern "C" {
  *
  * In addition to the IOCTL argument structs, the PowerVR UAPI makes use of
  * DEV_QUERY argument structs. These are used to fetch information about the
- * device and runtime. These structs are subject to the same rules set out
- * above.
+ * device and runtime. DEV_QUERY IOCTL argument structures are subject to the
+ * same rules outlined above, except that zero-padding field validation is
+ * performed only when the structure is used to pass input parameters.
  */
 
 /**

-- 
2.43.0

