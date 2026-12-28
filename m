Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C2606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hmQSqK7c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FA3810F46C;
	Tue, 29 Dec 2026 10:20:11 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C29210E998;
 Mon, 28 Dec 2026 10:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
 s=onoh2408; t=1798454393;
 bh=mC/xcHuLexK/AnTJZPyEFKJI+LUWk3G7Ax07R57JT4A=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=hmQSqK7cjLNz4qG+iFT2/VArfmps6DJ9NKVEAHEksgqzxWoUPrtYaOgJ290VbIWub
 Zn9VqgSxcmBAQ/ZddLTUvRa5PylmDvqwCxYAVPKgbyKZrbu1WlwZ4YkZzUD3mc+C6e
 6J7vpev2wj7xET6LzoepNj/tdm9GyYhO4JD+qu/g=
X-QQ-mid: zesmtpgz6t1798454387t1f86dfb3
X-QQ-Originating-IP: XWjSmrDUMa1UWWHhQqeePJ7nu0xHNrpxI5bwZOjGEHI=
Received: from localhost.localdomain ( [113.57.152.160])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Mon, 28 Dec 2026 18:39:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 560270878055003452
EX-QQ-RecipientCnt: 8
From: Wentao Guan <guanwentao@uniontech.com>
To: intel-gfx@lists.freedesktop.org
Cc: jani.nikula@linux.intel.com, joonas.lahtinen@linux.intel.com,
 rodrigo.vivi@intel.com, tvrtko.ursulin@linux.intel.com,
 dri-devel@lists.freedesktop.org, Wentao Guan <guanwentao@uniontech.com>,
 stable@vger.kernel.org
Subject: [PATCH] drm/i915: Run i915_gem_suspend() before disabling interrupts
 on shutdown
Date: Mon, 28 Dec 2026 18:39:24 +0800
Message-ID: <5D2F0AB26DD88E42+20261228103923.520279-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OADVVhSDkkzQMHzHbMGSFb3JlXAY8o0AiwGuzErpxLNtTG7DJ0EjXHTU
 j0eKd13TvGFDp3knYaRJzdVTGC/15/EjLOxOku0R46PV6tKVtWmbIIOqtM6eHHaDjiQ2DnM
 9hGyVfHoTHTVF6EN8WqS0iXNWjIAQOYlqyyvZ82Islktb6pmDHMSHP7GjNKTFOOiljCcAuo
 RwXwWbH9zSjod50NLZO2AzFICdn0Oj52ecETNpeSCW7NzgrhxHqsipzyWdsS0F74dYal7IL
 HaY5cthrHJX3ryN1Zzm+6DMarGU0pE/190WRT777d1UiMW12eNR/FdqyF8+0T7iKIzua88P
 atIGJ5uH5v40KY7OfM0/dt8RDDt/2gMABpQweS4b9w+pQeu/cggDG3CI7M2ZDkVwNsY57oE
 tsm0HSwZkIpTEp7JFWBFGAOw16PLESofipUZcwtTw1OsomfTvKKFPnARJ+Lv+dkAlG+Emhn
 36ssI0Ph/j0qaTCiWSR8gO9HwnSrgLsg5XpWfqU/H7TNkjvwTMPePFo4MVtz1KAXBUFsCK6
 f6EUn36/E3AZPvMqTIuSTnZFhUCj8yLa1eNee6la2Nv2gfZJYfWGOcz6kD1lqhEJehYoq/Y
 8qiZyceHt8padOZiJOdYZ2Gka47SLEpv0Eb0nyeoKeW+/uVVSKckh8QM2MCdpkG9V52Ad9r
 lZR9HKbTMW9iURJDHmAy3rBOdD6f04j64gYwAAeDbTwUeJtmdS6XN0W5LqnEHMmkqLvBgH8
 shjZELCvyqh0qcj1ezf7OZu9hORFiGrcUpfLWVHZhSpdU0xj3PPbkVAn/LzcZgU/LdbZsJM
 3ISl2VdQFHzckWjj3yLzQJLOr3v0UdI4ISEaGkwHqS+U00HzXj3lXFiL3IpPzTsg9RLv5y7
 XGzyGPlne18/pxZVZrhpTdhFyVdf1uRGLLhhYJPfUrBrwOiEFldqgwyNdyacq+IU0uAblXu
 dzwF9w0RVP41QPjVOMq+TyHajqH5S9MGjSeGxED40AKvxCwNLHGs+Gx7kdiCtHoWN4u2vlr
 NPfyUhOQSHoOE7sewkr/EcxPXBVlM=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915_gem_suspend() drains GT wakerefs and, on timeout, cancels requests
via intel_gt_set_wedged(). Both rely on interrupt-driven completion and
GuC CT/G2H communication, but shutdown() calls it after interrupts have
been disabled. The final intel_wakeref_wait_for_idle() also requires
exclusive wakeref control, which does not hold when userspace GPU clients
were never stopped.

A direct reboot(LINUX_REBOOT_CMD_RESTART) (e.g. a forced userspace reboot
that skips stopping Xorg) can therefore leave active GuC contexts holding
wakerefs that cannot be released, stalling poweroff in i915_gem_suspend()
until an external signal breaks the killable wait.

Move i915_gem_suspend() after intel_display_driver_shutdown() (display is
already off, so display-freed GEM objects are still drained as intended)
but before intel_irq_suspend(), and reject new execbuffer ioctls during
system halt, poweroff or restart (excluding SYSTEM_SUSPEND) so no new
context pins are acquired during the drain.

Tested on an ASUS Vivobook 15 X1504VA with default GuC submission and Xorg
still running at "poweroff -f --reboot": reboot now completes promptly.
This patch was drafted with AI assistance and reviewed by the submitter.

Fixes: 421f5410965d ("drm/i915: Call i915_gem_suspend() only after display =
is turned off")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c | 4 ++++
 drivers/gpu/drm/i915/i915_driver.c             | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c b/drivers/gpu/d=
rm/i915/gem/i915_gem_execbuffer.c
index 7ed23dc392b81..f2fc4bc449f18 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
@@ -5,6 +5,7 @@
=20
 #include <linux/dma-resv.h>
 #include <linux/highmem.h>
+#include <linux/kernel.h>
 #include <linux/sync_file.h>
 #include <linux/uaccess.h>
=20
@@ -3579,6 +3580,9 @@ i915_gem_execbuffer2_ioctl(struct drm_device *dev, vo=
id *data,
 	const size_t count =3D args->buffer_count;
 	int err;
=20
+	if (system_state >=3D SYSTEM_HALT && system_state <=3D SYSTEM_RESTART)
+		return -ENODEV;
+
 	if (!check_buffer_count(count)) {
 		drm_dbg(&i915->drm, "execbuf2 with %zd buffers\n", count);
 		return -EINVAL;
diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915=
_driver.c
index aeb7b24c81c8b..6c20b9fba48c9 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -1023,12 +1023,12 @@ void i915_driver_shutdown(struct drm_i915_private *=
i915)
=20
 	intel_display_driver_shutdown(display);
=20
+	i915_gem_suspend(i915);
+
 	intel_irq_suspend(i915);
=20
 	intel_dmc_suspend(display);
=20
-	i915_gem_suspend(i915);
-
 	/*
 	 * TODO:
 	 * - unify the pci_driver::shutdown sequence here with the
--=20
2.47.3

