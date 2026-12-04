Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748D7606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZkCtjF7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD9FF10FC7B;
	Fri,  4 Dec 2026 06:35:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 506CC112910
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E7CD451CF;
 Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796366106;
 b=xzxi5s5Fy+pMEYyXg/BVCldBULagXVQT7RdNyLnhDLvSECnxLCZPMMxAspDCjSyWg056
 Own3A0XW5azbBT5XG3Qh4oHrPUzNka8ZavXx4rj/VoZD/JjsXOtHIT1NaPDrBQQu8NvoB
 uCit5eV15zAZn4KBSxTMF42+WsgXU5aEEfklqm5Yfq9zxIzHC+uKpA9UAyduWzgq5jC/w
 1USZTDwNgB2Z3anuP9IrXdikqG7dl9c/NrRXjra8jQ/oLowruaYyBTe7ksu8JkHLtQYLG
 1T4Vy8/xoAdldsUZ3W88q5+L4pkjlCjDYwJ1fWEzUm7SIfEM73ARFUc/e+aH0Ap2jQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796366106;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=8eu4Xxg2uiRNfPHchFriRqyRr13m3xhmXKPCzVRg5K0=;
 b=ZeAhdAucRaX23sAmvcpaAk6P0zBtRAQy/dePBtrrIgCjnfjslcOl1HmSobt+yvWoBGPG
 4sH+NLg4sqVfae/vcEi5efd4hIukKhb/dDU4knq4Wr2jdbky1axG530hymkn7vzGF2UZe
 xbKIy0B7jawx/ij09+4m0fAHMI1MGyNXQt6lvzWucEp6nWEHg4TM6ET/YVVPJyd/+0RrJ
 NLgQqwxy1PpnfC0Z6/cUx8Le9FvoMDQsKQ0nXShm05U3EqIG8xPZrQR6wdtGrp9k7WofC
 hwwY7LUSIeQ21x58CaSNbpC5w9lQuPoK1QZyf8/82tb2NLHL/VF0deRdjU7aBp2/etQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 411561F00897;
 Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796366106;
 bh=8eu4Xxg2uiRNfPHchFriRqyRr13m3xhmXKPCzVRg5K0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dZkCtjF7vsgZ1D4sitdRZVojZ14OMIQFe8759FvgoSg5CIoLbES+Lcl49yJjQL8yp
 b5XRJtRuvpVSTY7b+tlsh6anZRBxiJGGxJbsoPNIMQgDZQuHokfEhFZLNWPzWhg4Ez
 dzIzXF0et2CbheVCrvjFMzNkC1nAzcVCx0HGOSNyzPB+ENMTNcS7ABF/dGZEHT4WR/
 yuKG1XCVLUCAHo6OMP8Q1Vv3hwpiDEzHrY8foqh2kE+fYgLBSNwVKmKcyJBElq/C6o
 a1Eq2xBiTzKWtityeys+pRcwlwuosEDcryZA6bWo2skX04Ty+Xswbll32k7oOVIATL
 wvbG2yq0X7V4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C54FB4D96B;
 Fri,  4 Dec 2026 06:35:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:35:05 +0000
Subject: [PATCH v2 2/4] accel/rocket: Reset the core before detaching its IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-rocket-fixes-v2-2-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
In-Reply-To: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366104; l=1605;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=vjCh/lz8Uv74AztS1spIjefsawlLtWQrhTkv0ZshJKs=;
 b=NVeONIMDRayYM/d6sAOBO7IxGH+C0QYeMKrlCrp96Gh1QZ4Wen0OU+PclhlBa1NhunIxDfmJB
 N+b61Zu0NO1Cn3TYXXchAziBUF6d+zK4W+ZA1lhg50BsYkb4uOxLqya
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 32926afb0144..8bc0b80d9190 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -427,15 +427,17 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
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


