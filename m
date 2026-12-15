Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A89D606A324
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Ac2St5Rq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B252210FEFA;
	Tue, 15 Dec 2026 13:33:19 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DD2E10E058;
 Tue, 15 Dec 2026 13:33:00 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF7j9fp266977; Tue, 15 Dec 2026 13:32:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=8V1uxiqQTKYYUBjz15jTT2z
 hVzb9YdXDrub1h2AZoM4=; b=Ac2St5RqV/FeMK4ka6IivHdZQ6YLhOyg3b5eMKw
 vVyA6qyf8lwyCPF/vJwnuKnWmtepq/ihJQwJwpjXBRC7JC9/Ma4ghpTqtKqxgXkS
 dlb55ha64SAPdYUA+zK3/DcfXV6G/voTsZ0AZ/+0OLW88qX5TgbXe51RXHxjKr2s
 ou1QtpaALDrNlDi5rlkqWr8ECRQrBqmPzvXyFvNdjNHK7XUKAMOu53zjvF9lbVMa
 whvzUidfBr/gl+43w8IivQPfVJNfL/fNOZWbFPa8fvcfugw4AshkgKo78snifFnJ
 ppawd1n6rtpeY3II1dQEOKEpbaY8PO3KQZ47V8VCM1RGX9w==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80apr4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 13:32:50 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 13:32:46 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v3 0/3] drm/imagination: Relax padding requirement for
 output only DEV_QUERY IOCTL
Date: Tue, 15 Dec 2026 19:02:32 +0530
Message-ID: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHBBIWsC/4XNQQ6DIBCF4asY1qUBWq101Xs0jZFhVBIVA0hqj
 HcvuuumXf4vmW9W4tEZ9OSercRhNN7YMcXllBHo6rFFanRqIpgouOA5tXOY5lDZsV8qYyH0FJS
 QNXBdlCon6W5y2Jj3YT5fqTvjg3XL8SLyff2lRU4Z1Q0oRKlVCfAwQxsQzmAHsnNR/CVEIiRTR
 S0ZXtVNfRHbtn0AH4u5IvYAAAA=
X-Change-ID: 20261215-output_only_ioctl-cb29ac1d68b5
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1767;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=rjY4Y+lwiTqcb/faS9Il/qQy7SOzAgAaDYDm4zeUbX0=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUF8kDJHSWgcdgL0fXd9uNbuRMAZcsTVoXhw2
 B6u7Wx4DI2JAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFBfAAKCRDQJndZfgLx
 cJ1eEADUK6OXrGyA03abEDOzCzvtrS/xeg64OSt9elgfVif+lBEhc/A0ik8pC+nAfW2i7AfqrPN
 FD4XTrGsFyIdp2OD9EU+6C+kNw6qcx/5+5oRwDUvf7B89RTNGnwydOHbM4j/gOHjfLpi8t/BFiV
 aNCg63m6jGdn+T18Nikpkk1C2SJF7fwn3dPeZXDMVZ8Y6I+AiakjyMCE6aWXQccuylhS/NBWLNT
 LSa6nZvZNws/6IH989GkRELiORp+4eOFy+L2To3EDm2+u35B3u07gdPPPLwY6T3iRDNeYnS3rPc
 KhKqxFDd8zp+gwfAOqr/qfxWmxWa/C9Gme4KDI115STK1htH2kqeOAN42XOv/LK2Q5O0Xm+0qBy
 ru1sYquLTewTCQOKRJjRNb39PBYSJMeG589lYWmggDEBbCIPjEHmrqGC6gpXYmebHq6UajV2iuc
 c8b6d/rnhOGt/UfcIXO8rKDhm6Oq8WU+1QBGKPbol20vm4uW0p9Mgsp7T9FsquohLmFljnZv6ms
 T/Riwlyncq6CnHNndbtl6udaqXQFqAGnE0GXF/UrlyKj2tERacF5gzMZUQa1bqSIjMd2iiP7uKe
 K8ohz19eEmdaIGu9M7UgwJSQCMbi8S6SfUYTPOXueTjp9Hpx77Bq2bH1uqWFLlPQDPvlKthfwa6
 Ct4acpfIYUChZaA==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b214182 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=bC-a23v3AAAA:8 a=CQj461ePjVDZif4WjUgA:9
 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 5TAm-ZFffh3bCoOZ4k1wQ3JKB4mbXLIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8+PTwSM/1PRZ
 3INXMn7wImmE+Jsgsh0TY6IHHhDaRKPjrI/MWsPfj2SLEA414s5iDBQ6OqgBZGTKdtghGaE1iSY
 bEmudyYb3PdHILgKur5ZlGJQn8P+EKYf5tRIHfZKmVcqtRLTwF7o/qUzt4lLOzbyQA7z2xUiNfE
 weqUC/lAv+DO1JqK66AoanvGhxrYZiF6W2vlUhiOU0PzCpuJfr2pCC19u3iPTQX3vFRDwOLjApo
 5Cxj2/b/a98uqULztgfcuoyU8n2UQD1T0YeWEA8hjA+aZw6O70fjpIEXFQKOdBe+HR9FRC/2uO6
 FaFqqXKrIGNvJtgWy9egjQigBG//XT7xa6vhJqASeW381tdPg+jDkB41SmwFUKoSBNLkCXvIDZS
 NV0ASS4jHMlV0tU28DI05t4uJHcByuqYBKLDz9tJxigHQSYR9+9IpUzVcTP5ApJ2UddyU/7vQG+
 IixXHXvHYieYw+4fN6g==
X-Proofpoint-ORIG-GUID: 5TAm-ZFffh3bCoOZ4k1wQ3JKB4mbXLIR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8nNnrenC5nyB
 WxY+pugnzHRva1GLBtWn3Y5PaaobD2U6PkJ/Zet6NcknvHG4lUPydXPr0K80T739TZJifeBLdUG
 Enfne8S45sNMnRDZznuLIkIpxWKahlg=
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

Update zero-initialized padding field requirement on input parameters
for output only DEV_QUERY IOCTLs.

FW info DEV_QUERY IOCTL is not included in any released kernel yet.

Reference to an earlier attempt to enfore zero padding field
requirement for all cases is in
https://lore.kernel.org/dri-devel/20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com/.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Changes in v3:
- Update fixes tag for GPU info DEV_QUERY as reported by Sashiko.
- Fix return type for FW info DEV_QUERY as reported by Sashiko.
- Link to v2: https://patch.msgid.link/20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com

Changes in v2:
- Restrict dropping zero-padding field validation requirement to output
  only DEV_QUERY IOCTL as reported by Sashiko.
- Update return value for FW info DEV_QUERY IOCTL after dropping zero
  padding field check as reported by Sashiko.
- Update expectation on query info DEV_QUERY IiOCTL params as reported
  by Sashiko.
- Link to v1: https://patch.msgid.link/20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com

---
Brajesh Gupta (3):
      drm/imagination: Relax zero-padding requirements for DEV_QUERY IOCTL
      drm/imagination: Relax padding field expectation for FW info query IOCTL
      drm/imagination: Relax padding field expectation for GPU info query IOCTL

 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c  | 9 +--------
 include/uapi/drm/pvr_drm.h            | 9 +++++----
 3 files changed, 7 insertions(+), 13 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261215-output_only_ioctl-cb29ac1d68b5

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

