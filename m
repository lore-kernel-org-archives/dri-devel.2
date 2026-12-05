Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A415606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bar09DA6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F119B10E702;
	Sat,  5 Dec 2026 06:51:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B84610E705
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB8826122F;
 Sat,  5 Dec 2026 06:51:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796453467;
 b=F6igX8BDpWjrA28JSh5DVRJFjUHbIoOBzxa0Zit/AHdS3bevjJsXTUFQd5K5iDKYsJyV
 5nTwWkoKsfcDc17fk2CybhwjCos6m1bCzE6xCgk+xND/0lMx9o4VDaPKDKIFvDD1ruzj2
 aJTFScAnqo3risJVcvPwXgmzTz1OWGLSifSozikPSEuJyV/ubYVorE7H9mxdjaJYHV4qL
 HBSaASyo0M8tEub+PsJJZ6QMLRpbafs04iqUHuJAHCGbnWaktpD8+5r4uBwFP4DJtRdGI
 c7FDIyBfdVW+eIMp/iAuShq/ODL2BS1AG64ny1bIiOZOecRXPRDxdKBKgzEpTvV1Npg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796453467;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=F5SSjqWnQGy0KCvBo8BUd874WB+VhME4w6HyWCsycyg=;
 b=nrgF4LvLQGksOaQTYhpID5kLHGpWbFq8eawGEvswc2aMa/QsyFpKqmyJrO4P4Byj8BEN
 EcjX0f/RGbygrEcRij0L7sOZ29ixTyObdMthHxEN5GhOmHyTE8L9axAbZrSRizqH9BYtD
 Zkg5U4XdpteZfLWzLwkYUt6EnO49ML0QRPVndzkecUgftaj2ezDADj/4ORcPtSisen3/c
 Zl2VW8J7B8GxLGkd1EuLdjhmkxxzJbewr/xuT3M0vPzA9Gk7iqFAAVBqMO1YEspWca1sN
 I5XerMH2rTDFeofrLOG0XKJ4kx4FBDo4lZ/tC2MRUxm+SGJ0fvmQWLOTbDt6ZvOHe2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 97A621F00A10;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796453467;
 bh=F5SSjqWnQGy0KCvBo8BUd874WB+VhME4w6HyWCsycyg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Bar09DA6J4Kk7/G+bvrTnbgKeKms1EjjSPEJW/18OHODidfQOVJ6r0RmP2hbV/aum
 n3OaKXRR7o+xW+12fl4FeAagU2RmJELKdUV1WDb6hH0OZyVEGtCyXcJXZ4EByPchwO
 FimEK39C6a1qY3/DbJM53NYG3vkP9opcqMhKbMC+AlR2bhVBfaPpOkniAUiX7R02kc
 +cpLSmt8Gile4DNPbiVK2d+VmpDfMZ8eLSFV/KFLgp2cnuLGTdJ8yhmXKdo86JPzJi
 +gVbW6Z/sr2M1RGa0ZYqtF+Iz3g+elklO+zP0w+i2BuHHBbMZMvkbZfBZvnVLhusho
 SSx06Np6KNL1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 26A9C501D1;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:06 +0000
Subject: [PATCH v3 2/7] accel/rocket: Reset the core before detaching its IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rocket-fixes-v3-2-e5032fa408a3@gmail.com>
References: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
In-Reply-To: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=1605;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=o3HTGyaEwTrP2ELDNc1jaJZsu/HxreWyt+lII0Ia8vw=;
 b=G/x4bQ8wvgY5otE73wzfUMA9oLKqAVO8e3yP9BK8395Q7PLs/vvLxb2M51bkqpuFoWuXzDevM
 VlZ2TN5tKliDXRjHeEwHz1CRnvaTpEWxDfciLKdmA3bempk4ogB3+7l
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Midgy Balon posted the same change in an RK3568 RFC series [1].

A timed-out job leaves the NPU master hung on the bus. The IOMMU then
cannot enter stall mode, the detach fails and the IOMMU core warns:

  rk_iommu fdab9000.iommu: Enable stall request timed out, status: 0x0001cb
  WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x5c/0x98

Reset the core first, as the vendor driver does.

Link: https://lore.kernel.org/r/20260613070116.438906-5-midgy971@gmail.com [1]
Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Cc: Midgy BALON <midgy971@gmail.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 3fcf1d4ee85f..d83306eaeb86 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -426,15 +426,17 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
-
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset before detaching: the IOMMU cannot stall while a hung job
+	 * keeps the bus busy, and then the detach fails.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 

-- 
2.55.0


