Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F360A606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 07:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvTxFYsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 444E010E5F0;
	Sun,  6 Dec 2026 07:17:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A672110E28B
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64AD544E5D;
 Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796541434;
 b=jezTayEU5rwsYhB0J6NXJZu5o77Jmvw+XOOvrACeQZU1Uqk0QJxB6vj9Umi+6/FEITtk
 Xsy1uH55itgqwM+Kqpd5JVn2EYKixlt8r3SVaADPoqSUpZfZumgK2nXn81tgQL7uoniHd
 41pp7c5bVvYN00Ol3L209ctfCviYq1tGPMn7R50U7Hibl4gJ3pfYRlRq9U57ZbqFD24H8
 yZYFm7Bp31afnn5Pbap4iL83vCZHHRnxtenu1QbY01CxRnUjGhWqON1ZOr6JJ28OHcQmW
 o2EiIq6+y9lBFvuD9kbWjuw1iuqixymeX4VArUJWhhbgExyBplVJnqnhCYHApgs90GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796541434;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=F5SSjqWnQGy0KCvBo8BUd874WB+VhME4w6HyWCsycyg=;
 b=HDBpbBo+jfrIdL+N4IkEH0BGQZGlJRdGpagYQ7CuanL8mt/FGRvMlP9c7rQ56YzeM2wQ
 m3awEnKN3hmbIQpomBnlLDOHH/r6vPFBOSAhHNMjfBJuSppwQ9Jiyu1zmzyTi6/nwBzkT
 4HTah+1vvm6cMWWGla7MeRhkZplMcBk+gfOC820W5sreROFc+hbXfiDukO2jN99y0uPZn
 A/PVKKMhKenk0K8KJIaOIiXLyDoFjdzTmgJgEygZelSZ/FreHs+rKWbJL/fBT1F9iUlg5
 oWEzWEj8ABHiBMAvqgo/1xcxyR3+wCEQxilsPt368kEgKEALGTrF5lx1jzZhtm6D3yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5ACFF1F00A07;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796541434;
 bh=F5SSjqWnQGy0KCvBo8BUd874WB+VhME4w6HyWCsycyg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IvTxFYsAhymSv5bK4Sy8PTOFGpp2L2EKiaMSpI5jgVcRYFdiAfUdn+5kzO6vGYcbR
 yHvdP2nNixpgAjbgumhOpoNdVXDw1rQTIs3DLDExiVQ3MWuHApuF4YMonQixdu5NKV
 c0NlvJj/NzyIPLGCcIG7WWg8ev4GP5kcCCX4BpO1BXOKMrEytbR5+F7lGbVJS0Z0RD
 6hOYLoGuzfcJf4QTV8L4Eop3t7BVVJs9wvprQwMulU56EXCgq8o6ng9bJvJ8oJLNzM
 TEyH7NSfYy0qABXtbEmzOeh9fGSw1vfrKOYQX9Lp9pDHp1k2+xwWY1c4ftEnBloVdS
 pp2fL9CeXmozw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D6FA850679;
 Sun,  6 Dec 2026 07:17:12 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:17:13 +0000
Subject: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541431; l=1605;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=o3HTGyaEwTrP2ELDNc1jaJZsu/HxreWyt+lII0Ia8vw=;
 b=+BASINF5rUAnei2A9xiLcKMqiDRRdG3n4bKKhcHixrprlLlXdjAv9ketunQPVILMU5SMtAsJx
 pHKPG9D304NB4ze6SirIiZTS62x34I6+m26nMgkeFxTMehn9Irf7hZ6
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


