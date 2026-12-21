Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768D1606A685
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CBwIGmQJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB82D10E334;
	Mon, 21 Dec 2026 10:09:28 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECB2410E334
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797847755; x=1798106955;
 bh=IkGthXWcqmEhm0W5I9uH6Yr20c1Xwi7Uw2nKDS+qcVE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=CBwIGmQJgpjVxE+7DzkXjDq9GIalC865n4M4Rz+hrKWKOgqmj6EY7IALZMKA1Bb71
 hzoMZlpmEZSZpAcFuR8V28FbmozjCjmBYZKRkJo3gBP7tIYf1FCeDgta1S/uQb35+/
 Gr67q8hxTiNeHhJDENm8BYP3Bggfsgn5i71RKSXFzyC5wvxvXn3L0ZuZlALvEJpkEF
 Q1p0keKKRicUrmAgoIh34Sn++mwqr6s3TWnzXGSivJBBkNMfyqJiR7hP+bsPvO9e6S
 lL2Rz7lZmPOsplFvub/rccdacgHdb+3rfH6kfhRFjrG7sYiEFr7e9t4Sm+NCQtXx5f
 wOrWkwDHWIDoQ==
Date: Mon, 21 Dec 2026 10:09:07 +0000
To: sashiko-bot@kernel.org
From: K Frank <og_kbot@proton.me>
Cc: dri-devel@lists.freedesktop.org, og_kbot@proton.me,
 sashiko-reviews@lists.linux.dev
Subject: [PATCH v4] Documentation: accel/amdxdna: correct tracepoint lifecycle
 contexts
Message-ID: <XtnCZWFld2JKfr9A1iMvlQ97rlArfAnxrxpEz48M_7ar-FShxkDRAYBOingDr06H8XCeAbNUJRt_VyOhGvWVohhzo3YonJ2WBL2FtaO8spY=@proton.me>
In-Reply-To: <sashiko-outbox-273738@kernel.org>
References: <20261216071254.1221368-1-og_kbot@proton.me>
 <20261216191044.1439104-1-og_kbot@proton.me>
 <sashiko-outbox-273738@kernel.org>
Feedback-ID: 163388990:user:proton
X-Pm-Message-ID: 8d1027f693d5c6d2ba6d4e94f56d17d1dd75386e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Address Sashiko AI review (2026-12-16, Low): job release runs
wherever the last job reference drops, which can be the submitting
task synchronously (aie2_sched_notify + aie2_sched_job_free first),
so all phases through job release can precede job pushed. Channel
stop drains via mailbox_msg_done on the teardown thread, emitting
signaling fence there instead of the rx workqueue. Killed queued
jobs get job free/job release via drm_sched_entity_kill_jobs_work
with no run/sent/signaling phases. Also note job pushed is emitted
by the debug-BO paths calling amdxdna_cmd_submit directly, with no
preceding job received.
---
 Documentation/accel/amdxdna/tracepoints.rst | 41 ++++++++++++++++-----
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/ac=
cel/amdxdna/tracepoints.rst
index 6ef59de55..82257248c 100644
--- a/Documentation/accel/amdxdna/tracepoints.rst
+++ b/Documentation/accel/amdxdna/tracepoints.rst
@@ -38,14 +38,32 @@ operation. Note three non-obvious details:
=20
 - ``job run`` is emitted at the entry of the scheduler run
   callback, before the command is submitted to firmware.
-- The phases run in different execution contexts: the submit-side
-  phases (``job received``, ``job pushed``, ``job run``, ``sent to
-  device``) on the submitting task and the scheduler worker, and
-  the completion phases (``signaling fence``, ``job free``, ``job
-  release``) in the mailbox receive and scheduler free-job
-  workqueues. Events from
-  different CPUs are not globally ordered against each other; a
-  fast completion can trace ``signaling fence`` before ``sent to
+- The phases normally run in different execution contexts: the
+  submit-side phases (``job received``, ``job pushed``, ``job run``,
+  ``sent to device``) on the submitting task and the scheduler
+  worker, and the completion phases (``signaling fence``,
+  ``job free``) in the mailbox receive and scheduler free-job
+  workqueues. Three exceptions apply:
+
+  * ``job release`` runs wherever the job's last reference drops
+    (``aie2_job_put()``). If ``aie2_sched_notify()`` and
+    ``aie2_sched_job_free()`` drop their references first, release
+    runs synchronously on the submitting task, so every phase
+    through ``job release`` can be traced before ``job pushed``
+    (which is emitted only after ``amdxdna_cmd_submit()`` returns).
+  * On timeout, suspend, or context teardown,
+    ``xdna_mailbox_stop_channel()`` drains in-flight messages via
+    ``mailbox_msg_done()`` on the teardown thread, so
+    ``signaling fence`` is emitted there instead of the mailbox
+    receive workqueue.
+  * For jobs killed while queued, the DRM scheduler
+    (``drm_sched_entity_kill_jobs_work()``) calls ``free_job``
+    directly, emitting ``job free`` and ``job release`` with no
+    ``job run``, ``sent to device``, or ``signaling fence``.
+
+  Events from different CPUs are not globally ordered against each
+  other; a fast completion can trace ``signaling fence`` before
+  ``sent to
   device`` of the same job.
 - Early error returns at the top of the run callback emit ``job
   run`` without ``sent to device``; a failed submission emits
@@ -58,10 +76,13 @@ The phases themselves:
   ``comm`` and the number is the ioctl request type
   (``args->type``; e.g. 0 for AMDXDNA_CMD_SUBMIT_EXEC_BUF).
 - ``job pushed`` - emitted after the job has been handed to the DRM
-  scheduler, at the end of the submit ioctl
+  scheduler, at the end of ``amdxdna_cmd_submit()``
   (``amdxdna_debug_point``; ``amdxdna_ctx.c``). Because the
   scheduler worker can start the job before the submit ioctl
-  returns, ``job run`` may be traced before ``job pushed``.
+  returns, ``job run`` may be traced before ``job pushed``. The
+  debug-BO config/sync paths call ``amdxdna_cmd_submit()``
+  directly (``aie2_ctx.c``), emitting ``job pushed`` without a
+  preceding ``job received``.
 - ``job run`` - entry of the driver's ``run_job`` callback
   (``xdna_job``; ``aie2_ctx.c``).
 - ``sent to device`` - at the end of the run callback, after the
--=20
2.56.1

