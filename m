Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41506606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=Jd1c1y1x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C17511358D;
	Fri, 18 Dec 2026 10:50:25 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 736B411358D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:50:19 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xeVXT-0008At-Gl; Fri, 18 Dec 2026 05:50:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=UBUH55ugl7rxwyJFDvZDyeE9E4WOsugVAhH+sCBFUxs=; b=Jd1c1y1xktQD6NP1IfTg
 8LC9C1+8+bbmiiQuIELdOIW1bJ8G8zXAdTq847o4AZBF2drqzQWRVbLinMuPtaku3do/cpO1V7W7k
 8Lo5xcJr8U/ac/yCocjTVmDbb8N0G9saz37tn51JP9y9ds0cQDNvP1YMXe0iyD4JO95FA5f8GTewT
 w2E86kKgSlj4LwPy4CKITtpMOEm0aDLQ1P6YkUJYzMceN8PRB8A4MeJxnbF2CJdd+8zJ1ARGQfcRR
 NoiTPvxWBzZGGq6MVmd6ApfKU9dafmZ3HP7xykmlhn4CxzbnJqtZgBc5Bl7ZJmI4WjyGZSdFZGA3L
 MLKryfXBjwxpcA==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/3] fbcon: Keep a framebuffer's blank state in step with
 the console
In-Reply-To: <cover.1797587418.git.j@gnu.org>
Date: Fri, 18 Dec 2026 16:15:13 +0530
Message-ID: <70c1e3d40cb8a88a1df81b41bd9b3366c6242e62.1797587418.git.j@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fbcon blanks and unblanks only the framebuffer of the console in front,
and ignores a blank made through sysfs or FBIOBLANK of any other. So a
framebuffer can stay blanked under an unblanked console: after an
unblank while another framebuffer's console is in front or while the
framebuffer is suspended during a resume, after such a blank, or after
fbcon gives the framebuffer up and takes it back. fbcon_switch()
doesn't unblank it when its console comes to the front, and a key press
doesn't either.

On atomic DRM drivers, the switch's fb_set_par() and pan light it
anyway, but in the first case fbcon still counts it blanked and skips
it at the next blank, so it stays lit. On a driver that keeps a blank
across those, it stays dark on a console no key press wakes.

Unblank the framebuffer in fbcon_switch() when the console isn't
blanked but fbcon's state or fb_info's blank says the framebuffer is.

Claude Code (Claude Opus 5.5) helped me write this patch and its description.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/video/fbdev/core/fbcon.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 7720dfc80..cd438a9e3 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -2189,6 +2189,18 @@ static bool fbcon_switch(struct vc_data *vc)
 			fbcon_del_cursor_work(old_info);
 	}
 
+	/*
+	 * fbcon blanks and unblanks only the framebuffer of the console in
+	 * front, and doesn't count a blank of another one made through sysfs
+	 * or FBIOBLANK, so this one can be blanked while the console isn't.
+	 */
+	if (!console_blanked && fbcon_is_active(vc, info) &&
+	    (par->blank_state != FB_BLANK_UNBLANK ||
+	     info->blank != FB_BLANK_UNBLANK)) {
+		par->blank_state = FB_BLANK_UNBLANK;
+		fb_blank(info, FB_BLANK_UNBLANK);
+	}
+
 	if (!fbcon_is_active(vc, info) || par->blank_state != FB_BLANK_UNBLANK)
 		fbcon_del_cursor_work(info);
 	else
-- 
2.47.3

