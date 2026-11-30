Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F0F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F07310F1C8;
	Mon, 30 Nov 2026 15:18:42 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2376410E6CC
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:56:56 +0000 (UTC)
X-QQ-mid: esmtpsz20t1796007394tf20484f9
X-QQ-Originating-IP: Zn8h2S49IF7QKS64d7YQa4GypJlhdfMnPUPBWykEpxQ=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Mon, 30 Nov 2026 10:56:28 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8353884390282290308
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
Date: Mon, 30 Nov 2026 11:56:26 +0900
Message-ID: <89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OFSVK8O3wxGqL06iVp0AIQZbyG2sdt3H9mkkhGJvrTuTI29J3OQZlE9l
 aQ/rXj5xIvBjozI+6s9j8H8ZUzSm+Womw9h93gjOKmP0PuW/TyPxmFs6ehACWBZkx0GaNhJ
 74k4Wj5ywTcliij8fNgr8f9BHyEryJPzeRKCxm/jqGuDV5mMQcDl9lJ8s+qPqm55akiDFW2
 a3yF5e8Q+sawaFs9jKFVjF4erd/880I+4rPUphtMk3ALRin42hpXzWm58/PKfmQmM9H64b4
 +LBgb+d3c1g7XRTNO1EvjBFv3iptOgjyJ+jF0qO66tqXv/0vCVQlF5G2DD9rpQasDiEMiUs
 aRpq+LhhbC7Vd5Lk4mfb1EOVkEI1xPFNxZ23cQ8EH1WHeMi/mp+6SkpbbdUXF8WkaFonA7w
 MeRW2zdGq5Dcc8Q3xVMd8qps0aBqupuOlcA1aAsgSucgOc2CGBc2tTZRONFT0h1UD6uYWC+
 XB5lKRScRanVDMQWhKgsFtu76HNeE43LzACyYcglcKwkZyUAwm1vqPHeDSYXl3/vr0kUFnK
 ni+XhJxp12/qsdjyL/kLOnO5g3EBVzHs8nJGwXFmp2PSTEjip+/pbr/XcM4k7Qc1y3eIEC4
 fb856r2yCpfbU39ReINFqplzbpuBzxnm6rWiCNz8q4/L2cC1sBOmKrsdLFKk5aTFrctZ39P
 2d2j1LN5rtSQghcMmJue4O0s2Wp1o+gQJKMkLDYz0WGTC2KtLGnjcyooaFH16T4YoC+EAsu
 UfAFb0n34vzp+8eihNNc9UO86dGSczgIa2SFOmy3YAYW/5kwF9zfhJAq2jrEI2PpAkZbxPg
 7klhG/6g0XZ+Wq3AnY8ABi62ytIEbTxDbmjdoS69ulV7w8Y5kmkOSYsgmRUf/4qkp7EWjoU
 jgkXKbDFWTWKuJ08r6hDH3zFL+h1uiiTMGAfbKp2NUUjHpy5irLnewAXI9hF8RYNyTfWkXZ
 at2DJssIsCB3t74oc6eAsEFaVCG1MfZLAnkUhDnUa3hfGjNwGMX3abP3i3pe4eLaWaBfOdG
 K9YWvUsUsJArpSzxeaoiwFQUyDe2N4KbHdGx5nGtll7cVgvt8QO+Pti03oSx0=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rocket_ioctl_create_bo() passes args->size directly to
drm_gem_shmem_create() and drm_gem_shmem_get_pages_sgt(). When
args->size is zero, drm_gem_get_pages() allocates a zero-element page
array (ZERO_SIZE_PTR), and drm_gem_shmem_get_sg_table() calls
sg_alloc_append_table_from_pages() with n_pages == 0, which initializes
chunks = 1 and dereferences pages[0].

Reject zero-sized buffer objects with -EINVAL.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 drivers/accel/rocket/rocket_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..be9c217 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -68,6 +68,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct sg_table *sgt;
 	int ret;
 
+	if (!args->size)
+		return -EINVAL;
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
-- 
2.43.0

