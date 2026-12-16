Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E6C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6MoH1q4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B1F110EE54;
	Wed, 16 Dec 2026 19:02:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF54C10EE54
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:02:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10EB960D48;
 Wed, 16 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797447747;
 b=aTyO7CFaIj0JwfwjrlqB2Pf2fBo2lyHqnG7CywbrRzDcEfamRCV3mkWs0EfFF7X9LxYP
 ezxan1fDz7ZwkpHGYeHeNXiuWuVo46m5QUUffykyJjnTtbbmM1+wUdm+LkB8o3xCEVCbZ
 4iMDROy5uDtYLZy7OiX+CKsQM2/BCjEmUnzdSOs1+K01KnKWOK25sgUpwWfge6gFMo71W
 NUTJvhIYNHO0LrrNOtWNiVRd3n/AelNhxSD3UKvK+YBEuIvZVfHEV/nIf1pqouRnc1zJd
 Qoc8U5+26VMe3AINSlKXunFtNa1ydkO2ycYJ5DjIhA1Va2aRZOA3w6VAWsZRJycKLtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797447747;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=XRRYZd1lbbBDaP8LrM1sEMAQCMa/u5qfwLzcoyQ3V9w=;
 b=FEISuj5etkJK6YAzjxo1Y8cridJsO5SUqH9JBwOlNqUleo/ddwHKClvqbMx6MzEdCUPO
 0EMcJWwZ7310Z9h4Vw8EZiMLEX2t7e9aTy0JxZmypwsv8tyVt2yv0r5nXcdPM1Ix09G+D
 8oVmsKTMXnalF2a0PzwxeOYHTnB+O+pPflac19dbdSVE7/wdcBBRLb3bypWs0Cfge+NuC
 ck+pwM5c/tk+8ulDBDGzIxbZUz7JIR2RJe8NKetpfgkCKoCh1dBZhWoqsacyr6hQjs3JY
 NtavQwfSpJtJP+TMD3EYuCbwa5kCuac8VPgDrA+U87zMbOhqrSy+x/RTQIj5TdgZGng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2C83E1F00936;
 Wed, 16 Dec 2026 19:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447747;
 bh=XRRYZd1lbbBDaP8LrM1sEMAQCMa/u5qfwLzcoyQ3V9w=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=N6MoH1q4E0+Ytr/yEtkuyPRLbWhDcbzY0z7F8MM+8iuzmJ+6aZ+5e8xasWitX78Yz
 t1pjbWihSIlETQcFBJjRwpHBiPsKueAjplYc7Y1UhKJP9GyZGR0isDUcVKLhHUNIxg
 DeZ26esSNiGJpwnoz/10i8a8OWJWY5OVBiDHOn97bQQjwM3d+UZe8K5xyCeSMZBJ3z
 9XzzWpgMiH9DW8zmll6juGj9qUIgQfBVyciLADbBqQ8t7ZyVb5/dc9DwfI63fNf8LH
 TnPO7/qrlBecL7oehvii3womLuMkOXKetCc335jk9vLmEqE6a/4Cquda1WqVPMwebC
 TPfL0jxzhPseQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6B20854872;
 Wed, 16 Dec 2026 19:02:26 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:02:25 -0700
Subject: [PATCH] drm/print: fix drm_printer dynamic debug bit-test bypass
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-dbg-printer-fix-v1-1-89a74f28ba3a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2ACUVtrlK6iGais2gqkyIB8
 e4F3wHeiSqmUhHohMmhVb8FgVxHWLZYVmFNCATf+8F5N3CyD6d55d20/MQ4a+Mpx2cU/5jGtKA
 j7CZZ272+3tf1B7i8UiRlAAAA
X-Change-ID: 20261216-drm-dbg-printer-fix-8fa9ae2487dc
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Luca Coelho <luciano.coelho@intel.com>
Cc: dri-devel@lists.freedesktop.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797447746; l=3006;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=sXPaf41dw51sqB8FI4RCqtkbqUaJdV6kNe/R/SvARLI=;
 b=skZSCjLQk5cldL8Y0PbXDLogbT4sAQYFwneG/5FMS9RUNuEejEuRsj5pax+OZuHNQXxwjvhed
 qzqb44bdRguBrDlgdOUGXX3z+7LvY8udd53n0pNzwaLo/3vJqutLSAy
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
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
Reply-To: jim.cromie@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jim Cromie <jim.cromie@gmail.com>

drm_debug_enabled() [$1] is the canonical bit-test for drm.debug.
Commit 6ce6fae84536 ("drm_print: optimize drm_debug_enabled for
jump-label") elaborated it into 4 names, controlled by
CONFIG_DRM_USE_DYNAMIC_DEBUG:

A- $1_raw() - rename of the original bit-test.
B- $1_instrumented() - like raw, but adds a pr_debug(), allowing us to
   count callsite frequency and consider optimizing them later.
C- __$1() - evaluates to 'true' when CONFIG_DRM_USE_DYNAMIC_DEBUG=y
   (avoiding the bit-test where callsites are already guarded by a
   dyndbg static-key), and forwards to A when =n.
D- $1() - forwards to B when CONFIG_DRM_USE_DYNAMIC_DEBUG=y, and to A
   when =n, for cases where an explicit bit-mask check is required.

Later, commit 9fd6f61a297e ("drm/print: add drm_dbg_printer() for drm
device specific printer") added a general-use __drm_printfn_dbg()
function, but used __$1() instead of $1(). When
CONFIG_DRM_USE_DYNAMIC_DEBUG=y, __$1() evaluates to 'true' and always
prints.  This went unnoticed because CONFIG_DRM_USE_DYNAMIC_DEBUG was
marked BROKEN.

With =y, this results in a flood of messages, and in CI-tests on slow
serial consoles, creates bottlenecks, as seen in DRM-CI on i915 CML
devices.  When IGT causes a mismatch in intel_pipe_config_compare(),
the resulting UART storm causes a hard timeout after 20 minutes.

NOTES:

Replacing __$1() with $1() or $1_raw() would also work, but
$1_instrumented() adds the pr_debug() in both =y and =n configs; when
enabled it can provide call-freq data to inform further callsite
optimization choices.

Drop the single-use `category` local variable and pass p->category
directly (which previously also triggered an unused-variable warning
under the old __$1() bypass).

Because __drm_printfn_dbg() is a shared helper invoked via p->printfn
with a runtime p->category, the callsite cannot be guarded by a
static-key; we'd need a macro version and callsites where category is
a compile-time constant.

Fixes: 9fd6f61a297e ("drm/print: add drm_dbg_printer() for drm device specific printer")
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 drivers/gpu/drm/drm_print.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
index 86cef1a37678..b970df73de76 100644
--- a/drivers/gpu/drm/drm_print.c
+++ b/drivers/gpu/drm/drm_print.c
@@ -218,9 +218,8 @@ void __drm_printfn_dbg(struct drm_printer *p, struct va_format *vaf)
 {
 	const struct drm_device *drm = p->arg;
 	const struct device *dev = drm ? drm->dev : NULL;
-	enum drm_debug_category category = p->category;
 
-	if (!__drm_debug_enabled(category))
+	if (!drm_debug_enabled_instrumented(p->category))
 		return;
 
 	__drm_dev_vprintk(dev, KERN_DEBUG, p->origin, p->prefix, vaf);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-drm-dbg-printer-fix-8fa9ae2487dc

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


