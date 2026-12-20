Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D928E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=VJOvTU9+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED30D10EDDC;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
X-Greylist: delayed 303 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 13:14:47 UTC
Received: from out-utut-a196.jellyfish.systems
 (out-utut-a196.jellyfish.systems [198.177.127.196])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BC3810E8B3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:14:46 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jshYh0pNGz6tkL;
 Sun, 20 Dec 2026 13:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797772168;
 bh=PbygP5WMl0+de0gJp6/13tahfEmMobnWfXDyEP1QM7A=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=VJOvTU9+xNA1lTyEW3xU8ig/SArvWDsLoethlTVwOJFM+Scc/EYREpi/nelqRk/30
 czihQhoeznXBhBa8nLOY9Hv6TVmeUYM1Niza8XT6313vfj/5+WIYeQhxJvzpgw16zr
 w82ZSOX/XCSttFX3+Kjrf+F0yHt32XWxCstxFX0FbQ7Ha92lPF7ixEkDIWALoUA4KZ
 Tfj7R0QVdp76vKG3/oZSTiqy2hiDu4UdnIrRttZkSXYfiTaovw2d7LV71jV0/TFnL7
 FKMmD5RxlXWELav2MdQctZHiLksKBPyaMuy/zIMXoQqJcx6eQLymCwiJ2hngN+Z9fQ
 rEZ+cvWgnshzQ==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 14:09:12 +0100
Message-ID: <20261220130913.11454-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
References: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cable and output arguments point into the option string tokenized
by strsep(). Keep those pointers until the final lookups to remove the
two strcpy() calls and their stack buffers. Preserve the last argument
for each option and skip empty arguments as before.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
Changes in v2:
- Use NULL pointers as suggested by Helge. An empty "cable:" or "output:"
  argument still leaves the pointer NULL, so it is skipped as before.

v1: https://lore.kernel.org/r/20261220104115.7415-3-github@ilyasm.dev

 drivers/video/fbdev/pvr2fb.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index 2949022bb9..6c4eb4a2a8 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
 #ifndef MODULE
 static int __init pvr2fb_setup(char *options)
 {
+	const char *cable_arg = NULL;
+	const char *output_arg = NULL;
 	char *this_opt;
-	char cable_arg[80];
-	char output_arg[80];
 
 	if (!options || !*options)
 		return 0;
 
-	cable_arg[0] = output_arg[0] = 0;
-
 	while ((this_opt = strsep(&options, ","))) {
 		if (!*this_opt)
 			continue;
 		if (!strcmp(this_opt, "inverse")) {
 			fb_invert_cmaps();
 		} else if (!strncmp(this_opt, "cable:", 6)) {
-			strcpy(cable_arg, this_opt + 6);
+			cable_arg = this_opt[6] ? this_opt + 6 : NULL;
 		} else if (!strncmp(this_opt, "output:", 7)) {
-			strcpy(output_arg, this_opt + 7);
+			output_arg = this_opt[7] ? this_opt + 7 : NULL;
 		} else if (!strncmp(this_opt, "nopan", 5)) {
 			nopan = 1;
 		} else if (!strncmp(this_opt, "nowrap", 6)) {
@@ -1065,9 +1063,9 @@ static int __init pvr2fb_setup(char *options)
 		}
 	}
 
-	if (*cable_arg)
+	if (cable_arg)
 		cable_type = pvr2_get_param_val(cables, cable_arg, 3);
-	if (*output_arg)
+	if (output_arg)
 		video_output = pvr2_get_param_val(outputs, output_arg, 3);
 
 	return 0;

base-commit: 49a3e21d494c7a13ace9a20c29ea732fdef72593
prerequisite-patch-id: 45fbf99e25f2e6ca930ea97d0d55bed301e776dd
-- 
2.53.0

