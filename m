Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26935606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=U4XJNGtq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA5E710EA7A;
	Sun, 27 Dec 2026 17:20:03 +0000 (UTC)
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F236310E2FC;
 Sat, 26 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv; 
 s=mail;
 h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=OJdDtaWR3yJ5ZXuqQ/AzrPsrVJ4WaNnusPz3GhCu+Ns=; b=U4XJNGtqaPQ/Da4P1hFcWEmnmC
 4Zk0bbHI2hW4UxZfxscNGbJgPQsosGxE7poUso87dhukiQgewmlV56oRLx0SoRYXT5edEAkIv6yWz
 stY5R/IwfuJp8xLC9s47JO3OoguOOPFyeL9JASjBjWRipnt4egUkrAzgetj12oYaj4hg=;
Received: from arkadi by mail.hosting.lv with local id 1xhXRR-000L1W-RJ;
 Sat, 26 Dec 2026 21:28:33 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: dri-devel@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org, Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, linux-kernel@vger.kernel.org,
 Arkadi Shishlov <arkadi.shishlov@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm/nouveau/fence: let the scheduler run during the busy wait
Date: Sat, 26 Dec 2026 21:28:30 +0200
Message-ID: <20261226192830.1219753-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

nouveau_fence_wait_busy() polls the fence until it signals or times out,
normally 15 seconds, without ever giving up the CPU.  With voluntary or no
preemption, a channel that stops making progress therefore stalls
everything else on that CPU for the whole timeout.

On a single-core Athlon XP with a GeForce 7300 GT (G73) the channel of an
exiting glxgears (Mesa 21.3.9) sometimes wedges, and the machine freezes
for 15 seconds in nouveau_channel_idle() before "failed to idle channel"
is logged.  Booting the same kernel into full preemption removes the freeze
but not the wait.

Call cond_resched() in the polling loop.  It only yields when another task
is due to run.  Why the channel wedges is a separate problem.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
Tested on 6.18.71 with voluntary preemption on a GeForce 7300 GT: the
channel wedged in 7 of 8 glxgears exits and a process waking every 0.2 s
was never delayed (longest gap 0.21 s).  Without the patch a wedge stalls
it for about 15 s.  No other card was tested with the patch.

--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -314,6 +314,9 @@ nouveau_fence_wait_busy(struct nouveau_fence *fence, bool intr)
 			ret = -ERESTARTSYS;
 			break;
 		}
+
+		/* A wedged channel keeps us here until the timeout. */
+		cond_resched();
 	}
 
 	__set_current_state(TASK_RUNNING);
