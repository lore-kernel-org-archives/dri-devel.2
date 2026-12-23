Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E3C606A321
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=onet.pl header.i=@onet.pl header.a=rsa-sha256 header.s=2011 header.b=pepxNjg5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 966EF10EE53;
	Fri, 25 Dec 2026 09:33:23 +0000 (UTC)
X-Greylist: delayed 306 seconds by postgrey-1.36 at gabe;
 Wed, 23 Dec 2026 12:41:46 UTC
Received: from smtpa42.poczta.onet.pl (smtpa42.poczta.onet.pl [213.180.142.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 762FD10F93A;
 Wed, 23 Dec 2026 12:41:46 +0000 (UTC)
Received: from DESKTOP (83.29.53.156.ipv4.supernova.orange.pl [83.29.53.156])
 (using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256
 bits)) (No client certificate requested)
 (Authenticated sender: lukasz.michalski@onet.pl)
 by smtp.poczta.onet.pl (Onet) with ESMTPSA id 4jvWhB05WPzkQw;
 Wed, 23 Dec 2026 13:36:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onet.pl; s=2011;
 t=1798029393; x=1798374993;
 bh=bkz7hwHfYcERDldNWMkVFIk2Imtwc8zIQ/2H0MxDf1E=;
 h=From:To:Cc:Subject:Date:From:To:Cc:Subject:Reply-To:Date;
 b=pepxNjg5dlVwFO1YvtOzx/ElXfHb56T2US6uvb4Z6UFpuBuTMQXd0Ysy+HtawWz37
 lk6aNdiFbe7zHI//HBuFR9k7dLTs6KThMoATuFFD5xhkxBO1F8pKmHroPSnoi1i4PD
 S3mMh5kk6UWv8sV/szJaXWzJVksLMz+PylZ43hWY=
From: =?iso-8859-2?Q?=A3ukasz_Michalski?= <lukasz.michalski@onet.pl>
To: "'Qiang Yu'" <yuq825@gmail.com>
Cc: "'Maarten Lankhorst'" <maarten.lankhorst@linux.intel.com>,
 "'Maxime Ripard'" <mripard@kernel.org>,
 "'Thomas Zimmermann'" <tzimmermann@suse.de>,
 "'David Airlie'" <airlied@gmail.com>, "'Simona Vetter'" <simona@ffwll.ch>,
 <dri-devel@lists.freedesktop.org>, <lima@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH] drm/lima: tear down the PP entity before the GP entity
Date: Wed, 23 Dec 2026 13:36:24 +0100
Message-ID: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-2"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2S2fXJIi4DnrXkR8qc7uIukuAGUw==
Content-Language: pl
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Michalski <lukasz.michalski@onet.pl>

When a client goes away with work still queued, its contexts are
released with the GP entity first and the PP entity second.

When the process is exiting, drm_sched_entity_destroy() gives the GP
entity up to one second to drain and then kills it. That signals the
finished fences of all GP jobs that are still queued, with an error but
without running them. The PP entity is still alive at this point, so
the PP jobs that depend on those fences become ready and get scheduled.
They read tile lists that were never written, and each of them ends in
an MMU page fault:

  lima f9200000.gpu: ppmmu0 page fault at 0x302b800 from bus id 0 of type read
  lima f9200000.gpu: ppmmu1 page fault at 0x302b800 from bus id 0 of type read
  lima f9200000.gpu: pp0 task error 0 int_state=0 status=1

It takes a second client that keeps the GPU busy, otherwise the queue
usually drains in time. It first showed up on Android, when a client was
killed while the launcher was drawing.

Release the entities in the opposite order. The PP jobs are then
cancelled while their GP jobs are still pending, and nothing is left
that depends on a GP job when the GP entity is killed.

With five clients killed while another one was rendering, the
gpu_scheduler trace events show 50 PP jobs that ran although their GP
job never did, matching the 50 page faults in the log. With this change
both numbers are zero.

The bug was found, analysed and fixed with the help of an AI assistant,
which also wrote the reproducer and this changelog.

Fixes: a1d2a6339961 ("drm/lima: driver for ARM Mali4xx GPUs")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Lukasz Michalski <lukasz.michalski@onet.pl>
---
Tested on real hardware (Mali-450 MP2) on v6.18.39. Not tested
on mainline, where the code involved is the same. The reproducer needs
nothing but EGL and GLES2, I can send it if it is useful.

 drivers/gpu/drm/lima/lima_ctx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_ctx.c
index 68ede7a..ac4bc86 100644
--- a/drivers/gpu/drm/lima/lima_ctx.c
+++ b/drivers/gpu/drm/lima/lima_ctx.c
@@ -45,7 +45,12 @@ static void lima_ctx_do_release(struct kref *ref)
 	struct lima_ctx *ctx = container_of(ref, struct lima_ctx, refcnt);
 	int i;
 
-	for (i = 0; i < lima_pipe_num; i++)
+	/*
+	 * Tear down PP before GP: killing the GP entity signals the fences
+	 * of jobs that never ran, and a PP job waiting for one of them would
+	 * then run without its tile lists.
+	 */
+	for (i = lima_pipe_num - 1; i >= 0; i--)
 		lima_sched_context_fini(ctx->dev->pipe + i, ctx->context + i);
 	kfree(ctx);
 }

base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
-- 
2.53.0


