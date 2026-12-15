Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5AD606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=GF7J7XC8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CB4810FF75;
	Tue, 15 Dec 2026 14:11:20 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B68110FF68;
 Tue, 15 Dec 2026 14:11:10 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6YBN5003296; Tue, 15 Dec 2026 14:11:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=M
 kz4lpZ6Bi2OhitvAZ4MM/ey65weZWbIH6t1pMPnGLM=; b=GF7J7XC8iT4Wcyw85
 I99ICVxRgGTkj7gW9D9xfigj6ZlqO53G0iZpgUUoy77ONzdCsWrCpwnAlWwhFrOk
 9TjFeTkxNZ5D4djysk7IjuYuqlexLrLaqxaYaMf39bwqBDy05Nrj8AyehUxDHUVc
 vY0BNM6pqVHN8q8JHq/mWaUQZ9YWNuYIGW3Tdrtdluo9gT1RIuv6d1CeZX7gXVHj
 9jcKXJeCqXUNYsZSOODYayCD3RWoo094wKGmKXQ7DMrgu5ycpP6+C92u25t6LPKA
 zC6qMnZhBB8MfeZxnE+kLySaacSBgT9hHTlht3rBvLwPApTTmzKpzUN+QYx1iVih
 5mwwg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjf4t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 14:11:03 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 14:10:58 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:40:36 +0530
Subject: [PATCH v4 1/3] drm/imagination: Relax zero-padding requirements
 for DEV_QUERY IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v4-1-e66fa74df5d0@imgtec.com>
References: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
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
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUpudpIP6oYWa8/CeuvIHeJyoxfrD9DwRMGtB
 fJ+RNVl5mSJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFKbgAKCRDQJndZfgLx
 cMsrD/9HkHvnlJ2cBhC5kZBiGWfJU9imzBnEFgnBrE9kNdRDuI9wCz+ZFrFEab+Lq9+FWwoI1qL
 GLZu2tFujTXYF3DuZxelhRPYjVhftRNTq6L7lHAVCp8V0ddc4kKUo6t43UGz4aev67ep4GEMZFH
 kfs8eVaWH4B1pZ7G2e9+A3KL+PcdT5dVR9DlKvRZeNRYsv+byO375P60NqHO+U3bE0tEWRSYQ62
 pbwKXNtyw/SjvS8wIpGN6FNUq/m64e4eEjnN54wenS1vymtZGP/cLZ6FWBi1cNeRUHD0mtlxend
 WFezCdfBxC+Ewp0JUENL783Ah24byLdKCvtpZ4g6gPEZIf6QU2po2DWRKgtknqhY7uswc0ostj2
 mAtkL+uhrKhmGVYXdlUULm19R9vsNtzN+7SLNLJSWUbRZCD2O9QIgcX2MtWBiz3aWFwbrPP9GFQ
 ns+Qie0ZHIarysJSgwGPVTBfpnoaLzi/qwn0HIuiqjfkGZDWDVMIWrO2gCn5n4DEhCMTUxSFa1q
 QODqX+rCN0Z4SFxLQOqd0fMXBXP41MRS/pESiCMPagmvq4aPJQrjNm/BbOT3rPpzbUzWSsjoePu
 lF/lNW9ZUj16F7jnDszDaYwh90VB7W1mHhi+v8ohuVMuQmVgS6+JLHhGMYmnc5gMJjTBbEPcRBF
 CrOx1ueFWKKkwyw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b214a77 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=iqZK_EJEZBiHy-BOLsAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: ZAKHXGQp9JoYXJgr6o0Mz0t1gyY6msIB
X-Proofpoint-GUID: ZAKHXGQp9JoYXJgr6o0Mz0t1gyY6msIB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXwXa/xA5g2Z6g
 IwsczeRZWC4BP4cTviDgVmWp6nElxgdwscnr3Du9F5oGXPpmAZHQ1sEzgNKUhht/6GjAuGmT/NR
 BLy6ECCAWK6POHdpSLpf+2jgHq4dmnI0tIrDzdNhWEa/lxAPoc5T9k/X0NC61tf3eGx+buWXrzs
 zIyqHoQhyuplQ9yDlypAAmr1/GmlnfIAB95i9D1QjwwcbKsu+KUkV0cYBIhK0XsPfFfeJ675/AL
 XNUJ0ni7i2Gwb8OHwzYTu1616Uj+aeS8X2Ujj5zHyde9RRqjMAC8qTvnC16R8INu9nmjJzz2UF1
 PIFVJAfH8xTjU4u0Sl4oIBAAP6EWJHMQLzYnmZYq80bW6hsIbFdP19LoBZYOJRfFsNzrZ/A9jdg
 BL6DysfdRA/+ClbV/NrKsgO6pynvjj46Rri/8nc2/KUpwAjtyv2hOWxMr9pSaijpRSRwrjPZr6H
 EXN0dH30ynraxN82Y2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX83wUnk6bfyaG
 kfukf1I4lJGQa0Jbe6ZZhj7cHGvdKUcdYZgXZYVAosBZPrSrbS+IlOunfrPR7K47fRMtrp0xusY
 Htq9MaLv3QbLViPuLxGQbJ8WjIlRrL0=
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

