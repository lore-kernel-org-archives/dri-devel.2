Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5220E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=qZoA/34H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8BCB10EC6A;
	Tue, 15 Dec 2026 12:36:24 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8878110FE88;
 Tue, 15 Dec 2026 12:36:18 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF737C4057570; Tue, 15 Dec 2026 12:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=bBZHASIzJN3bS8HkAmF5PYu
 iQhW8N3j8cK42hBSBzO0=; b=qZoA/34HJXeJpBUyIuZ1rJtOeWwoOz/f5GecQET
 GAEpD2bfqsB+dzxaMp+ps4w71/JF0dZv+yiSK92LoXKa97J1rysjNtG5N9XDo3Ey
 iMWkh3UcqL0QxLK7pNoaahHpc5KuukKOSY5rlDqk7TumPp+oJrPi3Eo0y11EEKmR
 2OUMETGpTXG6zRwKtNboCNu2w9JGvDeCkRoGcjR+m3uxdIACTKS7AHnh51c3kC+5
 4GgoCHjLzDkHYnh6NlmdE5gb7ggOHJp59PmdYh4AEJSFWIQQl76jPkGh5Q5R3Mhn
 ZLqLVd1WMyvNlOTmUkddiNVYeM2BHk2bn9VJt1ZxKdoXRUA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjctq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 12:36:08 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 12:36:05 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v2 0/3] drm/imagination: Relax padding requirement for
 output only DEV_QUERY IOCTL
Date: Tue, 15 Dec 2026 18:05:34 +0530
Message-ID: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABc0IWsC/32NQQqDMBBFryKzbooJKNpV71FEzGTUATWSxKCId
 2/qAbp8D/77J3hyTB5e2QmOInu2SwL1yADHbhlIsEkMKlelVLIQdgvrFlq7TEfLFsMkUKu6Q2n
 KSheQdqujnve7+WkSj+yDdcd9EeXP/qtFKXJhetREtdEV4pvnIRA+0c7QXNf1BVhCghizAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1519;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=crThZ44RKoOxrrVTXcZxGr/R7boj0jhthyrNtGg+8yA=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrITQxa+GBl40r99LlnI8tp53RB/d18+MHUpw/i
 seDngE1fVOJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayE0MQAKCRDQJndZfgLx
 cLYgEACEZvYYopgNvLWPtz1fjwPDfbqw0u7EieYUPR4PmWL7LV47ns5N4iFoQYTI/1Krtpo04tb
 amtDASpL57FUGCmQOI3D+c7zxxxyfuXVBYuwWvm79rAY8q7skxr9tImUKc7uS08okMvcFYYyXk4
 MXKmT1LLPr7VBV2GiLuhUqXHqYQ7Bt1DNCoZiQQdwNo+sKEtwxBmaB54Q7cn7wRFT621mAcQr8H
 Fpy5NiTBNtRhL0Kw4lVo1vwb0JfnSv0SBDsrtL/jAn+QRheMpJKb7e+Qp/wSbduSRd3BbAAblbE
 1V/iExu8vxKsAHx3zCHWYFH2POcEsaH/fY6MYOdC4nFbGyEm4PBLlH2pAKh0azFSeFF6MFTksto
 PhPXzIHDNtym3pz/Ncujj+FOYoisQ+AedJwidRGfnmnDyempDUAqTai/s/TSfVYyJzvuv+zBMhK
 /MYGcYBNTKIxR8Kli9sdtqg+t77nQ5sWY6GxaZqQaO3iA2mIY0RB4aKykQ2hIdAE59EGRbeocTt
 surjjIw05uZ186SMhQrqCid+JyiuaGUJoEz1iA7PRtwOnXVEafxzNVr2r/CLoloWzvSeiRRQU+Q
 CHsXnuxbEextifbvetshS70e3f09rlvC6mE2ohHB4/QoksIn0yheik6t4/x6imxx8DaSp4VfWyA
 CV6lYqVhccy0m4A==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b213438 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=bC-a23v3AAAA:8 a=CQj461ePjVDZif4WjUgA:9
 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: GnuMvgl5kRULyscnP2BmSOpFYAqtnBz7
X-Proofpoint-GUID: GnuMvgl5kRULyscnP2BmSOpFYAqtnBz7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX8XYC6Ply7L3+
 l25V6LuE5e3wPJt+srEyKWL2qU0JUnBMBSmYduNC/3ZDkkQmLhOkWS3wQuq1VMx4/YzqxlJJ0xt
 oy9YV9nq50zcuWD59Qee69A4RrkwXQqFddFAt04trJcKudv9R9LlYJm4K+D7IRzDQlAjU3w7kGl
 f9nfJZW+Rlz8d5tD7b1wzLbOIDmdh6+sZvuzcokCxgYIM+sVw2YSHhkrmgoriGWtf0jApRVDNNf
 XHXjAXc+Ojxdok7+WQTF9HJlFn3bSqroip0Ox2TRiWkdFeFQQcer/8CgkhYoJDs3fNzPInTRrWe
 tO0im9DkwfMx8nhJ3esM9lGCf4ymCLvXdNl6mx+tEfQB5tRe6mEZYsPIo18HwPg4CsiX1NzHRYF
 43lnqblhDg81caPjGvNdY2ojILloCpwqgDmwL1SDKTefrE6mf0N7vtQ6VwS/icxl1NdDaG69Wpl
 0AdZse1PfVq6fOH6CKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX9nIzBhLpYSxQ
 okUJd8Ui2yPXUhBbaGZV3T8/ksVrpnS2fEYVOi4SfurAPvA1UyMpcBpdPGSOzeWVFVN7G7KK7gR
 i+p4nIi4ixqR4Apx6qvW70Vt+vgcAdk=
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
 drivers/gpu/drm/imagination/pvr_fw.c  | 7 -------
 include/uapi/drm/pvr_drm.h            | 9 +++++----
 3 files changed, 6 insertions(+), 12 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261215-output_only_ioctl-cb29ac1d68b5

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

