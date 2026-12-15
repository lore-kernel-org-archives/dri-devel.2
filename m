Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD05606A6B5
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=ADnfvorD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6043D10FDA4;
	Tue, 15 Dec 2026 13:33:08 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5242F10FDA4;
 Tue, 15 Dec 2026 13:33:02 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6YBLf003296; Tue, 15 Dec 2026 13:32:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=M
 kz4lpZ6Bi2OhitvAZ4MM/ey65weZWbIH6t1pMPnGLM=; b=ADnfvorDyhkZ1dw7p
 uKVSWbrYHvOO9aEq4sc6CyEJYOkKmXpbtCp9kYrG8MUj/gLFC6J05ksH/0UJOVpr
 3zlxS+dzMCg+k+YxZVtfxxZ0Cq1oSETnhjlfReCjPUXKrWk5OYEv4s7W/OVTlduP
 5xz9MUpH+JWgBKY3O8BHfruYo1OcXTD8XSu+QsnAQHYlqglRPWDpu1nTu17wafzC
 mrBmPwzVBrMBo1Dl7cYIf4IBYAQg+QzsFtrEvBjt7b0nEBFgQsPOfV/pa1oMuycI
 2U3DQivYPXTSCHz7fPxuQqz3AVhjD45xEK1F3k4STWPyD5sZUH4YoWv8CrOKHxvE
 i+iPw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwje1g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 13:32:53 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 13:32:50 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:02:33 +0530
Subject: [PATCH v3 1/3] drm/imagination: Relax zero-padding requirements
 for DEV_QUERY IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v3-1-c9d5bc973ce5@imgtec.com>
References: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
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
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUF9W9pbhCApB9bS1hZUIrNZZOWcTMBLfqwaC
 uJwb05BTKKJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFBfQAKCRDQJndZfgLx
 cPZxEADKcF9/hDVGlFiYr+DOgELJtkc99AvDx0Y7Wl33TE9GZlhNJASyF20zrn7M24i250r03wc
 JiDaXs5PePN37f2i8utw22fF4ROh5ep6J+QFffRz+3u+hdsg+HxGFvOqCWNbtf7GDWBi3bj0wlO
 kYv69J/+rFHkyMlBcGfu/SQUZ6cR5M9tU8Z6di1T/NEqG9stE1AMv1IXTBpYaliLuDeEpQVt8yv
 T1zw6Ko6kjt41SXvaIZVo9bB0d1Cw8QRBF2BoCtEWqVzILbnaUDvnbvieyIfFFnZyLy+/BpyO+N
 RV0KRMG4Y03wSFhHFvRXyfrN12MDyAOXTKsskqmXb5P5t7pdsy5iNvCrZLLt4ketNs6NCl2ud3O
 0kyEr/dwhxEkE4D9MAxeNxnJ8aFrSugIs6lBIDYmfxWPByvnbpJ7AB3oA6oWWlTQCMRSr2JZf4K
 0fzKeK8sbnPlqSC0QxsVvRxBx3rACEXFqaciAXFXY3H/K5CUVUt6BsOEyZJhPpey+yqMyX+NLHh
 s90ms/uuafakTy8WZuHTBp5roT7ho6WBWrjWV5z+07uR79iu0gdwRVK5rVNI3+GMHkwKE+jAlvQ
 gwTngBmy+SxKajRjInHGvBiyS21k3MAlIuV7pfuTm5StSmB8GsAsgl7ezGFqEAbvBRo1lXN0Zhs
 HBxRPliChDyg8kg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b214185 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=iqZK_EJEZBiHy-BOLsAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: ZC7jFJRJg-f6xwe7KHcBsVQZzw7ubRUf
X-Proofpoint-GUID: ZC7jFJRJg-f6xwe7KHcBsVQZzw7ubRUf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6La28URWgvLM
 akSpIf7L+5Txy0/EGZ6iczZInLDChJayyqO82gmnRMH3wG5VNXZXZrGnsA/KkkauIxqkErNm/Dz
 JDEEMrZ3J2IlA6QkPuSbQloM/DRuDJHbg1kMpdjltymOagtYoYJ3dh7xICRiHh6TOypVTRrdoaM
 4ojeLN78408u0OwkVyuu+y4RNWS3+drH26y5ACTA5iIf2WY5rybm0Bm927TByCJgB+LYIHPRCcL
 948fcsuTpHwPotMIFE1VKaYZo7ZSmynqI1qpELskPObMRerAsFJkS3Q7QP1h73OujFbC9DZJ9Yo
 aVASHmCY0R6ABP22dSAaeSYRkT/xh7ERdy7CStPKPrGYuXCNMl+q+ez0Lha/GKdDfQuwBv6bSc/
 NSbBeQAgBncH1ROgiX+nNVy8Xq2WnbbvtKIzY/rQ5Dy8RmnaHrpxm9YNYZdsHpUlySgiU4yXVRY
 l0lyPf3Tkpyx07rHlnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxmwX2W5XwIWH
 hhOBe4UR/YJKhrUv4S/eJvcilScMN9h6VOse3U7C0bIXa0ayvzkQHgW35/+2GSfOmSvofeYPUor
 3pJCI+co7yupHvbO9nm/45FiRckIRZk=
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

