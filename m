Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1AB606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGdYc5SV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CBCA10FBAE;
	Tue,  8 Dec 2026 15:43:22 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72F0610EC49
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:51:40 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-170135e43c7so2613252c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 10:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796410300; x=1797015100; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IVQYLzbWPzwjvKjMXdrwWUBqxYL6fxxMMS7pfYFWoCA=;
 b=KGdYc5SVa9U+6ZzkYdldDJjSE0DgRfBarR+gejOJJKQdeMPtGFkTJzLB6uI1zR8oX2
 kErYEzi9TulwI6KvwS2SULd5rpS8+NaSJ6n3j4xt1KN0ymggyAp2laEFE5QdSm2+iHlk
 W21gBUR9aefgzQU7+YLmrWFnUPpnCOmaJmNsQugaHbjYeiscVfrnEzGvyXzF2Imf75gh
 1YjpLNvYTIYqlICEdEptR8TLr6+rWbj3/AWNPiIrhR9s9HUq13AA6Y9rTINCchUo6sLY
 YPa1+GMfF1XYlkp1XlxcTgCJY3hdi171zK7+iJpBFvrT3pqrehnhzCBqb3wd38HOcU4B
 r2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796410300; x=1797015100;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IVQYLzbWPzwjvKjMXdrwWUBqxYL6fxxMMS7pfYFWoCA=;
 b=1CDWcgUzPRVikjs+8Cq+Y/0At3WsvTe8Xw6ze0I7VadPX/uO1PAhkEBam0tZf6Hz6o
 qir64q1u4pjYn0Uly4e1fJ5T6M8BrNRSTekbWSfoAoU3fwXrz9d55YMkhgma5jKoHqN3
 m4WhxYs87mxO8SLkRrVjrGZU+XVXLgYkq+Xs9gj/hRx8cmd5wS86K+o6N9Hc11Iv/pau
 bLMqbAv2bamJ4GFR25BdIH8cs0JeJifpkE4YpIbOBA0t0I7RlegFTHkgSYxtRza1ajFr
 OVUnI5qgYESJ8RWy+jB6l1s2R49ielvTlHKY8TnXGTEWFFSlVoP00IU2ISt37QOKQTEo
 vFTw==
X-Forwarded-Encrypted: i=1;
 AL+hErH2e9RJFuwP0GBfrdcVfNjMY+Gtiy7Z64sKy655h20AdzHDkeYJCEAD672Zn9QHzlEOl5fcOdLncxo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGXMRwLtY7FMoh9j11EYUiWrXetgrSE4qBkcaopBmKMirnPhVf8
 ZlJNcfbh+P35riyiGntTHsvhhMOM/08ryEHovg5nefNzBQir8IOroBZY
X-Gm-Gg: AZFdTZcnAzGUMa/sUuCitftko2QtZdeHdG13Sy3OnOEeDIhrPXOZNsGZYwjQYMUa3eX
 jHEpMeh1yMqdjNGK6D/OOYneqJwI4d90/01aoCzvuzcqhBmcIr44c2XQ9oRqpE/bw4Der1BQ5M3
 Vhp6PWrO1eKM2mPVr1r8zi09HcVHZfsjJYR4avN+bySvtpu0HNOZnfjMmBYQIjATqJQo0Fh4Coh
 F6rhh4EwO0fiMZF56WKG/QCe5sNBX9Q+AQClGlGu8RqgrvTyv+ZsHqAU5xBTMB4MpeQbGYnMvYX
 Ub7ft4JSx2567hjywnUxDhep6EOLwj0US7il2QLU4Jfz8wJyXhMGIg2vaVrXLKZi6pNV0MN7rzt
 t6CTVeWSdZsmz7CsGS4VZhBJDrM28dGlbI0MNKk5f0geeOXZXZ7IjKW4QE9vSUs5czL+uMCVtkT
 e7qh4CSaJ+euf3Ki+UmVo1NyqxzNU8be5nVG6MetszpNhFXnZxLgfmcaJ4rtx9jAZJg8IeUiJ6C
 Gp0BtzvJCJKGq+kXOy/so6TgwYBA//26wZGNNkdNhDR0R1SD5qH/X/o09tliPvTjmt1d0qcvDnh
 dmMqSiEaYaxv6AQ1jMXragf+yiBdAdbQlC/+NTZvVOD1mNl/XB5GToMfceme3sB8DQQ=
X-Received: by 2002:a05:7301:1a83:b0:387:11c7:1ff0 with SMTP id
 5a478bee46e88-38752105321mr2587467eec.15.1796410299365; 
 Fri, 04 Dec 2026 10:51:39 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224895asm10279596eec.27.2026.12.04.10.51.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:51:39 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Helge Deller <deller@gmx.de>,
	Bernie Thompson <bernie@plugable.com>
Cc: Mikulas Patocka <mpatocka@redhat.com>, Xiang Mei <xmei5@asu.edu>,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Praneeth Balasubramanian <praneethb2002@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] fbdev: udlfb: Hold info->lock when edid_store() sets the mode
Date: Fri,  4 Dec 2026 10:51:36 -0800
Message-Id: <20261204185136.1688369-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

edid_store() calls dlfb_setup_modes(), which takes info->lock and drops
it before it returns, and then calls dlfb_ops_set_par() with no lock
held. Since commit 7433914efd58 ("udlfb: allow reallocating the
framebuffer"), dlfb_ops_set_par() calls dlfb_realloc_framebuffer(), whose
comment says "Assumes &info->lock held by caller". The fbdev core holds
info->lock when it calls ->fb_set_par(), for example for
FBIOPUT_VSCREENINFO.

The edid attribute has mode 0666. Two writes to it at the same time go
through dlfb_setup_modes() one after the other, but then call
dlfb_ops_set_par() at the same time. dlfb_setup_modes() refuses to run
while the device is open, but a process can open /dev/fbN after that
check and race FBIOPUT_VSCREENINFO with the write in the same way. Either
way dlfb_realloc_framebuffer() runs twice at once. Both runs can queue
the same old buffer on dlfb->deferred_free, which is then vfree()d twice
when the device goes away, and the unlocked list_add() can corrupt that
list. The stores to info->screen_buffer and info->fix.smem_len can also
interleave, so the green screen fill in dlfb_ops_set_par() and later
writes to /dev/fbN can use the length of one buffer with the other,
smaller one.

Take info->lock around dlfb_ops_set_par() in edid_store(), as the fbdev
core does.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers. The sashiko review of an earlier udlfb fix also points it out.

Link: https://lore.kernel.org/all/20260912212923.016901F000FF@smtp.kernel.org/
Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/video/fbdev/udlfb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/video/fbdev/udlfb.c b/drivers/video/fbdev/udlfb.c
index 8b7b4bdac4fb..521a8392df82 100644
--- a/drivers/video/fbdev/udlfb.c
+++ b/drivers/video/fbdev/udlfb.c
@@ -1496,7 +1496,9 @@ static ssize_t edid_store(
 	if (!dlfb->edid || memcmp(src, dlfb->edid, src_size))
 		return -EINVAL;
 
+	mutex_lock(&fb_info->lock);
 	ret = dlfb_ops_set_par(fb_info);
+	mutex_unlock(&fb_info->lock);
 	if (ret)
 		return ret;
 
-- 
2.25.1

