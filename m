Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C1606A68C
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCJhGBXJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77CC610ED8B;
	Mon, 21 Dec 2026 13:37:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBBD510ED8B;
 Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7FB16441FF;
 Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797860252;
 b=qWmgYi65o+GKZfZ7YIaElRYHnJCWOWk5NLnZDq5COi5dQ/QVXjKfSxM+Pu+fq7p2PA5Z
 pdsbfRU2j1HaBePwDxgS5Ckwe20CuOvbqIslMBe06hD2nk2PYlDqF/4AdzYunFkv3G0vI
 SoCjkN1EvyQTZfhupoF7ad8ZO7ux9R+1BEzRpSA9pLt2aQiW6kRkhTjhExaLz6Y9cheZx
 A9g5w8hTgN0vgLiZqTisDGTvopLkz6+Tdm5TCw+4HlyLSIf0bdKe2tbGvSAVCDwzzTy84
 HrU5LBsA08UfdBd6/Ch36F5VxZRRJaT4p07L+dcMoPwmT4ALzwKcYUIRUfgB7ZC7CQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797860252;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=lhYZ1DR/Pac2JyZX3hVxLahnJJ7Rvx6my2pvPTJjGbw=;
 b=HyENuluh6oWoSw8lAjjYFSazVQZB/yy9A6XkouYAhUfUoGZ5yN1POEMRo7pN4ILWmDP9
 9Vz219GFzgWwtjmQzoTqa7tbYOQtFI57uxxFIaMNLUk3CECRG8XKX6WxJU8bHRfddDej+
 2ok6thzU9FZENjTs1k/3Oxz+HEuCyK6gxWo19AE4HNzkUDXMEhDwGXBA0MBwn0Q8tihNI
 P8TsWWUknXjKXYR9BnFdlrKpD3agQX7Cs1gCAb0MMVy6TtJEv2Mi6CRAHRzOjvIYPSek+
 BAcy7HKQDCeV1yzV3bBoHDh+OMfXscQFj+UsmsmWBkdLIoFulS8EH2ad42z6zK7kyVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E551F1F000DA;
 Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797860252;
 bh=lhYZ1DR/Pac2JyZX3hVxLahnJJ7Rvx6my2pvPTJjGbw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=lCJhGBXJLAauRLvzGxkr/suwXb6v41XIBSl/xACILNIA8GroToD09iF2845ObOj1H
 ixJi2g9J0dg4SNPUwW3qnX25muxorBkrJb3s9t6vHFE2SLAJrxAAf3zlC4fZMLkoqz
 2rG34JT/P5sdNJZAXFVuvETv57XWkg7mFB//fJHKlTBZ5V9zNow/+ORZXZoXbc9gQ6
 Gtq6VtyzMKgQSUogA30/eLEoeOi2ov0/kbPHhLmX6f0BunaEvAYSomj/r4iR+orFuv
 X0aExM8L0o1J6S3iXx56vP3RErvyBH9l70ySBrbQuzZhsGo3SUoMDQXb8Mpv3Y6S0V
 FunhcTOlMQYEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 75CDC562C3;
 Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 19:07:30 +0530
Subject: [PATCH 1/2] drm/xe: Re-arm TLB invalidation timeout on timeout_wq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-fix-tlb-inval-reset-order-v1-1-345ba3e9df51@gmail.com>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
In-Reply-To: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: Brian Nguyen <brian3.nguyen@intel.com>, linux-kernel@vger.kernel.org, 
 David Airlie <airlied@gmail.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860249; l=2035;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=jP+GDRKAEvKdI8MkmAi23A82ZorVfCxxKQkez+v9bBI=;
 b=M7rlymmDHddOJGtmK1MuQr2vHSQSc2+TrfB/bBhhWZYxtqaRgNsjzHD+IGQq0gYrbfRGTse4V
 LafvbIG5u52BABlcV6tybGzaPm/prEY2a4wEIP3mCbaNku20kchyxo2
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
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
Reply-To: learn.rahul.rai@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

xe_gt_tlb_inval_init_early() sets tlb_inval->timeout_wq to gt->ordered_wq
so that fence_tdr is serialized with gt_reset_worker() and
gt_wedge_worker(), and every other caller in xe_tlb_inval.c queues or
modifies fence_tdr on timeout_wq. xe_tlb_inval_reset_timeout(), called
when a G2H ack arrives with TLB_INVALIDATION_SEQNO_INVALID, passes
system_wq instead.

After such an ack, fence_tdr runs on system_wq and can overlap
gt_reset_worker(). That lets fence_tdr signal -ETIME fences before
do_gt_reset() completes and capture a devcoredump mid-reset, violating
the serialized gt_reset expectation documented on __xe_devcoredump().
Re-arm on tlb_inval->timeout_wq to match xe_tlb_inval_done_handler() and
keep fence_tdr serialized with GT resets.

Note that xe_tlb_inval_reset() still uses cancel_delayed_work() rather
than cancel_delayed_work_sync(); teardown draining in tlb_inval_fini()
is left unchanged here.

This bug was found by reading the code and has not been reproduced on
hardware. xe_tlb_inval.o was built with W=1, CONFIG_DRM_XE=m, and
CONFIG_DRM_XE_DEBUG=y on x86_64 with no warnings, and the change has not
been run. This patch and message were drafted with help from an AI
coding assistant.

Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_tlb_inval.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 1fd39434dc0e..72fc6b4dc92f 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -267,7 +267,7 @@ static void xe_tlb_inval_reset_timeout(struct xe_tlb_inval *tlb_inval)
 {
 	lockdep_assert_held(&tlb_inval->pending_lock);
 
-	mod_delayed_work(system_wq, &tlb_inval->fence_tdr,
+	mod_delayed_work(tlb_inval->timeout_wq, &tlb_inval->fence_tdr,
 			 tlb_inval->ops->timeout_delay(tlb_inval));
 }
 

-- 
2.53.0


