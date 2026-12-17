Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB43D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Y3jOT3hv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4668A10E350;
	Thu, 17 Dec 2026 13:56:22 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A8D210EFCB;
 Thu, 17 Dec 2026 13:56:16 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BHCcAQC1931346; Thu, 17 Dec 2026 13:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=QfUzmSTtP3uHouFNAgeef28
 DyZxGkXVULJQTgdhchLg=; b=Y3jOT3hvVi9Mvnyms6FIoja+b5/zYk3ekxjYgLv
 zwyf64dgr2ngreu4z1hAdx0E5vRZP3qEC4ev1ry7sbze83jwoa2Rb/tlh+i3ckTH
 KZD1bobNViM9V5J6hOB3MOOZ3FU6iswMP4XvJydbCm2FSQADNklMipaAzRRtNi2w
 tLTgVM4XxHjV+lG9iCViuVj/0peg4nERPdV+n5+Fm9WWEFKY0qP2i0GV0ZqkMEoW
 fqhrenaJKwv+HCp6IRGNgloTftHVKC1iYpc7q1j1eHArgQ/jSNTKG/GO06JAg78t
 vPcGtXaJJ1C31ZplJueZPSqsxjWUFxI2/4zfoC8UCV7t9cg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80cphx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 17 Dec 2026 13:56:00 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 13:55:56 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Thu, 17 Dec 2026 19:24:45 +0530
Subject: [PATCH v4] drm/imagination: Validate GPU info query padding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-dev_query_ioctl_fix-v4-1-95c7a9129c76@imgtec.com>
X-B4-Tracking: v=1; b=H4sIAKTpI2sC/43NTQ6CMBAF4KuYrq2hP0hx5T2MIWUYoEZAW2w0h
 Lvb6kajMW4meZOZ703EoTXoyGYxEYveODP0IcjlgkCr+wapqUImPOFrFgat0BfnC9pbYQYYj0V
 trjRRkPNcp2wtJQmfJ4th/VB3+2d2l/KAMEYqXrTGjYO9PWo9i3e/GzyjjKpUACRCZbLMtqZrR
 oQVDB2JFZ6/Iuo7wmlCM60yJbgApvIPRPyBiIDUuk4hrbWECt+QeZ7vNw2VtlMBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3278;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=co2oR21sIrQ+wkcVd4ZbdYUhkJNUTSOi97QMhfu8I+Q=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrI+nrdFW9xRUPiwj5z7LdFtsOGuWx0NOOjvgf3
 gHdNGGX1GOJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayPp6wAKCRDQJndZfgLx
 cAkiEACr/RnMhRYrgw8cmrAbVN0twBLDCpxVWhRQ4uGHEveOVjQWFrXLtsDQYVVeFQL4gVtwdHx
 0hcDh9riJJ3B4lcQeXidKuVBGI8HUeRTG9pWAThnEAVlmQvDKbXs7r4SMODxG9mh6OhGs8E5CA2
 jTYUV2tUiZG9qJZcMdB/O1BT031NEwCnXNk3NO3C9Ode/tni+QV4THBtjvsd/G0XAmL/SR3KW7S
 yK6cdU87AdSVzlEGy8I9iHfvRyQzDXsTwHNWbQuYcF/lgKYA085qRAbAko8ukMUOl/6BKCa6nNR
 itKEGul+yBLp1va7zC6fmSu/Qw73sxXunAvNByOSu3j6+YfLRwilec1mZdrRzYetKCQ3kXUc9nj
 I2VzNQneX3wi/6VL793ZDpRwRf5eDienF/QU0xXy0i+VgC6hM3QWGTI+0JJlyBz5RLHH6Q9yoCl
 44lBDIQpsDeAIs9i5QI29rW/ZQGgWPjN4L0Z/WX+6F2JgDaCfVJBoR3cxrOcOQtZVa2riPJlvnp
 dbTfzis+UgQ1bxhvAwSpnZkukJGmPN53AAHvQKJoC2Cqcdxm5s1MEHTgRyOHopEsnq/PgqrMsSh
 QoWdEB/UjRUzMj5X7FFXQNbADRQoDh85/Jj5PkwNA8k8pqUsHT7WM+IloTuRhOA4m2O14eWnKzz
 R6j9vwOj1OMdgxg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b23e9f1 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=hmXVNsKLgdk2ZzHVH-wA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: dCo_l8OP2qJExkcPoxIXSLusE_6tlP6k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX7PIgKr6Ki/ln
 HdDN1eqsrMnU9OHaDa5Grsn2akDcC59w6GAp2Y5Q0jAKk4OkN1WSO+DK3tESeb7tAc86j8Zf3hI
 VY1etwbOoaeVu/mBxapPFoxMfSMUwKq6ZafcHWZKRRxBDjqjEeUQ+wiPUwIIpdUfOkVSBOTLD1w
 gtO6QxaScQ9iXx106IhNatznntwutL7IZAk1vJgmNK6MgpZPi3fsmKL9+E1u6iw6QLRr0uHLD0f
 7x1Dpok9pwKpzjerhGt5euu1eMLcJcC7dhUCs4lrF92SL/N1mbd26/y10OLWSotUsmY/EaXoME9
 pmPoYBkzh92o/AudetmmB+X9yubcKjHd7nk/OoJKwPlbs9yuqJbqeoVW7k9TzULMte+9S5XPzTo
 JqWbzHnNJvDd40tC0fQZGMX1e39b9S1JEfxjypogovZ19afHZ8BhU6S88fHHUDwCZqCNyYRY/My
 pwllPxLSh8RChPOVsAQ==
X-Proofpoint-ORIG-GUID: dCo_l8OP2qJExkcPoxIXSLusE_6tlP6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX+LdVn9sxLruo
 3HFzDU+c+D0eRWVqWpy7WcUzj+OUyOOKOn2vFY2bvPNPl+d2N1ZHWDbjXTh9wcn7u+ZJMC1dhXt
 eWnW+JW2pAbJoluEwNSrszbu7fGEpeY=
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

Update pvr_dev_query_gpu_info_get() interface to read the full input
structure and reject non zero padding fields to enforce padding
restrictions.

Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Update GPU info type handling under dev_query IOCTL to enforce
zero padding field expectation.
---
Changes in v4:
- Update the return value description of pvr_dev_query_gpu_info_get().
- Squash commits to consolidate input size updates and validation.
- Link to v3: https://patch.msgid.link/20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com

Changes in v3:
- Fix wrong commit message for the commit added in v2.
- Link to v2: https://patch.msgid.link/20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com

Changes in v2:
- Resolved the issue raised by Sashiko related to GPU info input reading.
- Link to v1: https://patch.msgid.link/20261202-dev_query_ioctl_fix-v1-1-853cc03874b7@imgtec.com
---
 drivers/gpu/drm/imagination/pvr_drv.c | 8 ++++++++
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 2d522a8e46ad..b61a15809f34 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -349,6 +349,8 @@ rogue_get_cdm_max_local_mem_size_regs(struct pvr_device *pvr_dev)
  *
  * Returns:
  *  * 0 on success, or if size is requested using a NULL pointer, or
+ *  * -%EINVAL if args contained non-zero reserved fields or
+ *    if the input object is smaller than the minimum required, or
  *  * -%E2BIG if the indicated length of the allocation is less than is
  *    required to contain the copied data, or
  *  * -%EFAULT if local memory could not be copied to userspace.
@@ -365,6 +367,12 @@ pvr_dev_query_gpu_info_get(struct pvr_device *pvr_dev,
 		return 0;
 	}
 
+	err = PVR_UOBJ_GET(gpu_info, args->size, args->pointer);
+	if (err < 0)
+		return err;
+	if (gpu_info._padding_c)
+		return -EINVAL;
+
 	gpu_info.gpu_id =
 		pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id);
 	gpu_info.num_phantoms = rogue_get_num_phantoms(pvr_dev);
diff --git a/drivers/gpu/drm/imagination/pvr_drv.h b/drivers/gpu/drm/imagination/pvr_drv.h
index 4e058a6fdd5c..d28301bf8a9d 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.h
+++ b/drivers/gpu/drm/imagination/pvr_drv.h
@@ -61,7 +61,7 @@ int pvr_set_uobj_array(const struct drm_pvr_obj_array *out, u32 min_stride, u32
 #define PVR_UOBJ_MIN_SIZE(_obj_name) _Generic(_obj_name \
 	PVR_UOBJ_DECL(struct drm_pvr_job, hwrt) \
 	PVR_UOBJ_DECL(struct drm_pvr_sync_op, value) \
-	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, num_phantoms) \
+	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, _padding_c) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_runtime_info, cdm_max_local_mem_size_regs) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_quirks, _padding_c) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_enhancements, _padding_c) \

---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261202-dev_query_ioctl_fix-08c929a51644

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

