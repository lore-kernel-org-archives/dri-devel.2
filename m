Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44426606A32F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 07:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp6wZLIs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3407D10E28B;
	Sun,  6 Dec 2026 07:17:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA67E10E38C
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81D8C4526C;
 Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796541434;
 b=2SH6Hf91yFwaar8N70WiuoBbIJEb0aM0nYqKJ7+hY6g8EGXoQutsX4kE7MLOAOOcolPf
 0ioAHDIvJx5wCNzWCPhmOX6YjERR94XpQH+SdamvWkLGUBanTo1wk1a3l7Lm15V8u1BnR
 MPwZNBsqu27f95H8JR9ZDGo84xHXc3AFmm5T0N1gNN8tTSDw1dd2LMVk3HuGaJX5X3i7c
 okY0HXHgbxr3JlWuOYE0yMJYnBv75Q6/lNz4TDbIUcJAyIXbimR5rEShInnAZLyNNI8rB
 m7rZPelfrgOOehmXEYjvnGXd4bM9eY4h2D8nETwhrUP3RgiMiaUpSzgIu7XpaT+f9Iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796541434;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
 b=rK9lrkK0Y8ncjQ1bHXOgt0Fxm/o0FtOixma3BTOlmNJW8gBxQELN4rAhUQcz61GIcVr9
 uRA7Ghlilv4/kEg20E6r/tY4W8JShRbCi8KStfBockNgbEV1wXklMXuZ8f2gasjwQNchV
 m5ldsYRVVeRS5fTsjhwyrYvxYFjVY4JPWO6mpe5RxIjDheIDRkcRcvalo1Eklp7eKYLLY
 pufMWG7uYIoF4sYA6c24iN5QYSXHeX2NGS3WR9NQNF22T/rTVXCGw/d5CUmsMPwiSemjJ
 E70c3YWkIbsueUeqwqorMds71NmxbcW19dWN0uChIi4dAgVAxjlXwGZ9YXGujbLnN9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 87DC81F00A10;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796541434;
 bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Tp6wZLIsrae5Nm0irD0eUfiJMg85xjAAcZdDHThL9gQHg8LPZGJtI5Sh/Tlu84GgG
 s+xn4mVkOKtp0uRXP2kR37Pwfu/Zlbf+w5+nVxV+Fq0bBG63Q5jsPaI2jP9/EjnDny
 IAiVX1IhvRQ0vTWHvZGwifwoC5HsUdmzePHc/mx+LfKES/qFRtRfE1s1/mpMQDOUeh
 Ef3MUBs4poTZte6vui0RA8bhqLYuP1cFcs2vStzmY7GwG2SG77FbC/g5cxhCeZQwu7
 qB2MdLrDf3N2Y/ksNT92VIy/lLowix+CgkWxu9JWWQmCcE75VD4ZwZZj9YpJAhrjkB
 0jNvaf8sfCmgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 101C45067D;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:17:14 +0000
Subject: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing
 the IOMMU group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541431; l=1124;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=i7Xfg0zWal1dPfJL3gRqdysN3DcbX4kdYv4hnZpnvME=;
 b=0/VA5U4TDTi1ssf9XUXahgIJAFXDhnlmZDS0AD8xT5+1olVmh81WcsyaH6+cX4zd6HND7uKn4
 NeM324ufDf0Ay8XB/pgOJwBd+R+fgT9iiZqPskJEwVWXlSZdFLDUrsI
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

rocket_core_fini() disables runtime PM and drops the IOMMU group before
it stops the scheduler. A job that times out in between runs
rocket_reset(), which detaches a NULL group and drops a runtime PM
reference of a disabled device.

Stop the scheduler first.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4ba95..e51b64845a8b 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -100,11 +100,11 @@ int rocket_core_init(struct rocket_core *core)
 
 void rocket_core_fini(struct rocket_core *core)
 {
+	rocket_job_fini(core);
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)

-- 
2.55.0


