Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E5D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:24 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C5B910F1C2;
	Mon, 30 Nov 2026 15:17:24 +0000 (UTC)
X-Greylist: delayed 11564 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 06:09:39 UTC
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.65.219])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EC7F10E5CB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:09:39 +0000 (UTC)
X-QQ-mid: esmtpsz20t1796018960tc9931ec4
X-QQ-Originating-IP: bvpXnkyWR9FqYOZZJaiTP/i1TWrXDyglo9Sq8vV3VTU=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Mon, 30 Nov 2026 14:09:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12918350417168260941
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
Date: Mon, 30 Nov 2026 15:09:17 +0900
Message-ID: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: M5znx2hx04lbEfHspf4zqZ/1Xy2Y/60BXynqmQ46t82HPNIn/ERjT6OF
 TSMfh/OAQzfRxH1ORIG3NzMMucFKEZdXfSNbNhcNdwB7jwI9UFPYJgEHH1fjRAnAauWtda1
 VXLrohgs250q2NH8LltZwmH+3dn9blhbGpYpQsNLicb1S9CAfHiMCqdj2qdFaGKFGtJbHeF
 xJ+09JB8hav63+egGlHG5myoZHExiD+R1FFzmchBi2oNP7pJDWs5/xmybLyT8yjoq0M3aCt
 LY0RzanLpN4+hF77hahoHNYXYcAvkdxg8m1gIp33pVVcyEvKYyWKO4Eau18JLhxNRhH4/67
 yZmY7dOgUYPEQdjjrNsLHMWRiQlzo0bEBDdu0jGJqynzgxdR2/IsqMKVrgA+sk/AaHXwoid
 9XUeGm9nBWk8s1Odqy3LVPgLk3q0ElDJN66s2bmGBaZcB1mZIW0AC64E7OjfZldAmOjQ20C
 ntvH6gi7y+uNTw2LesS3gEoRIQ2BJu4MimoIFiI7W3dIiLaM84Xw1kuZOvY2tBeQsTEpEPU
 JfpCja+Yds4r4DqgIHIZnvcQsiWM+DKMwoVA72GYczB+qHXLjuqsvQcBCVy9F5LOYWgEcFa
 tH4eXoCFiCZefUllMx+U4fvTPkHXgIs0GpMqROSbSJ0G/XKWXFhd766rKBTonx8ditoJhRn
 B2k5TbV0SNrdSEvFw2eJpSOyksG2P5lHhGmDBbznDOgFmMtOQdzi9IoIejia7W1yotEsOEL
 M5zUypJNfHGDQIKbmDvee0EdftzHZ6D2qehXjVsJpAOqtMoms61f5jIdhKL8Ky564yIJJgJ
 hnIDLH8YzgI2VL+0lZORUKiY9i+OtusIq2rdxaTfUFhOjFv0O5LlFBmDE75OwGU4KvvMH3P
 DJkMXFkcm7337kJUMbHSNtwXNUJgLMjif+gW58vH/Gmyg/IAzmvKMrOoiATM7YJN28M5kxW
 QNfUVodD5FY6j15z1aK02XUJr1Aj5QCpVMLoDAlrf0W5F8/NynPQ7GHwPYgHJ3uZumqd6A2
 2v9HPvgDRTP1JACLxGCaphJlCPmjLhXZ7iqHusLkWcBr3o2pjo
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

When args->size is 0, rocket_ioctl_create_bo() passes it to
drm_gem_shmem_create(), which allocates the GEM object and shmem
backing file before failing in drm_gem_create_mmap_offset() ->
drm_vma_offset_add() -> drm_mm_insert_node_in_range() with -ENOSPC
and tearing the object back down.

Reject zero-sized buffer objects upfront with -EINVAL, matching other
DRM and accel drivers such as panfrost and qaic, and avoiding
unnecessary object allocation and cleanup.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
v2:
  - Fix commit message to describe the actual -ENOSPC failure path in
    drm_gem_shmem_create() rather than drm_gem_shmem_get_pages_sgt(),
    and drop Cc: stable as no kernel crash occurs. (Sashiko)
  - Found during a GLM-5.4-assisted code audit, verified manually
    against v7.3.6 and mainline, and compile-tested with -Werror.
  - v1: https://lore.kernel.org/r/89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn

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

