Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1A5606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=H2EGlzDv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E1C310FF60;
	Tue, 15 Dec 2026 14:11:14 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C90E810FF60;
 Tue, 15 Dec 2026 14:11:07 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6YBN4003296; Tue, 15 Dec 2026 14:10:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=LjlKydom9pC3Us0wjPIaeOg
 KTZ4c809dlVeMNNvryE8=; b=H2EGlzDv80AS3kvSYSzbH73vaJhQiCIpEVmEEBX
 HU5g+VlnbdchW9uot9vG/5o01H39lQ84vG4kjZdD4vfS5PbXtHwaS9q2CJAqYoZj
 AmMruFsFUWrmM6pB06m3f1ycO43/IuXgI95efAP07S63YdgA/3m0ykAyuVE98Rsa
 TzSa07+1hfkbXogvKcCowtGkQsq9UxqW9BjfUhhOUURhGDkYOIZEFMzFDjOvnET7
 9+KsJWCj7Ue8UjvIytQrupHaJkAv2rPXWtx3/Oh8ALcgBpR7PMPU72upEfbPCYf7
 tfVs8PzPH0D4nyFf+mECycvoEVIUSB4KM1Odrz14Xkxfuag==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjf4r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 14:10:59 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 14:10:55 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH v4 0/3] drm/imagination: Relax padding requirement for
 output only DEV_QUERY IOCTL
Date: Tue, 15 Dec 2026 19:40:35 +0530
Message-ID: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFxKIWsC/4XNTQqDMBCG4atI1k0x8Tdd9R6liJmMGrBGTAwV8
 e6N7kqhLt8P5pmVWJw0WnKLVjKh11abIUR6iQh09dAi1So04THPGWcZNbMbZ1eZoV8qbcD1FCQ
 XNTCVlzIj4W6csNHvw3w8Q3faOjMtxwvP9vWf5hmNqWpAIgolS4C7frUO4QrmRXbO81OCB0LEM
 q9FjKks5A+RnBJJIECoTIIoEsDsi9i27QPNxm+2OQEAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1947;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=jpOlR4FrXLye3vpx6nf93LZCb0Jz0USXhQVJsLSshQQ=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUptbi0YlDAuUnDmJvMATVdFaYZi4Gf+4P1j4
 8XWx3TQ2fqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFKbQAKCRDQJndZfgLx
 cFj3D/4r/D4GhgIGyqRPvaysdkdT/dTkqMWwe2yTMsIezSwttXY4C30tZFjSJhkeBif6j9E0FYn
 S9PK136WJJ39ODmzo1fj+mmf7m6idiBUyOqADfrSTMc2QPW8/BcosXKaTXQSYwWkMDhEfu3aory
 XyzmucwYeOyDWNXiQxXBqSY1y1sOuCxH+8uvfgxL7dawMYkswY0Ncy2QHJw5Oo9/7Xp0wqC84Da
 AKyMHcbaQR8ZIKc1WeeamRjzygQ93Onkd8WhhnNQArMHaWYa5sXNpn373CNyb45n0tzVApBTsLp
 7kcleD2dg+7O0e2CHk0Mks/uLtOOio1/vpG6+Qt4ZqGXfd4Fdi4DtkaRpaFIrUFjHL+16eCXJRA
 H8+dyKWzj9SDH/tb7urpguv8A+WibDNT9wFF+JXod/khLymRQuNMmbx3rKnaRfdsKpXbzWgXpuY
 rhovbHy+8BVuAfZOd0cpLAwHWwk/CbDZjIcpQ3EwVQ6F6IcpChU+DxFyD1F+oPNTtA8T9VAYuag
 +cHuyDp9SJ3xTrOxmWnPWWXvg/QJymjv3Ve2AccpklSfLG7MPf3yHtVKGU8VkY98KH21WMi9mEk
 kJJC5rjqONjA3PF6xWawnNrt2C378vH0jDNsavFlFNuSsa5a7ZoJWDu+dsj8FU9QIjEYa1uMU+x
 HYDcrx9wxQ7vXmQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b214a73 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=VwQbUJbxAAAA:8 a=r_1tXGB3AAAA:8 a=bC-a23v3AAAA:8 a=CQj461ePjVDZif4WjUgA:9
 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: XSP36ql8F4YVraA7V2pWdSJRGBWU4Q2I
X-Proofpoint-GUID: XSP36ql8F4YVraA7V2pWdSJRGBWU4Q2I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX3uz+Y3r3YriL
 8f1lonlPHsFquDFjZwLRz2upF2P0J1ILKZdbEak3bysmruoI04aRN1T4h2GIJbHHdThgtJI2tdH
 h7KGP5v1oeY9nUxorInlltskBE53QKpbFZfJDmxKjVdOa2UHGRXqAjTwkAeLv/YA2UAuL/wZSmj
 wbgNjflQc+5Zzx2C2jnEhY+u/ejJV1RAbdYY89RxVZW0Q8v4P67pO6KcpD/lV8VhzP3gDN8ZVZ6
 kin0AuQcaN3b86/o2Z5Z3dR8g/tCKDi/9uugsoDdsHJNCAcKeU80y32l1DXBZWQPU77IoC3AHOK
 l2PNfbeG023X6GKPwZhmO2muSLnwEL2aTR2DaE85QJWkDEf7fhjqlOcZB/kpp9YZyGkRVblwcye
 ++5LLOlig+Wq/1F/WSm5CLcxkceaeazDt37tTbyQTzmZeUJaLYpTaa8zHOLDR3UPRq0hhqYaL89
 V1enycZ61FJGU2Q38PQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX8y/qTkp7R2Ai
 Z5AEq+JUgAeVDQd/50IqnArV6u67XHA91CpReDK8uB3kFsw3igKAMmA6TDKJx33UAVab6s2UdS/
 FDc3FCMLN56104SuW7Qws7jFvvIpU00=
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
Changes in v4:
- Fix extra UTF-8 in FW info query commit as pointed by Sashiko.
- Link to v3: https://patch.msgid.link/20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com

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

