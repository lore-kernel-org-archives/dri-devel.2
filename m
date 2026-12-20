Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AAF606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=ZFYpxbZD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C35410E6E1;
	Sun, 20 Dec 2026 11:04:12 +0000 (UTC)
X-Greylist: delayed 302 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 10:47:28 UTC
Received: from out-2z4y-a132.jellyfish.systems
 (out-2z4y-a132.jellyfish.systems [198.54.127.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BE9110E149
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:47:28 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHw0LXVz8sWN;
 Sun, 20 Dec 2026 10:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797763341;
 bh=I+N4XJ6n9D3Cz/X5rWFdBG47AvGAH5WSgaNjhhj9ROI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ZFYpxbZDs4cmg8gx3ZVBoVxwOdWiBCV6S+ojb/4J13ieYNwZp1nZisZYL1RSVSdFT
 rpDp2iQM0Mc0dt0RK0UCy13htBsp5BgfVoOXC+BW0N6GmZKbhUA4DglciJoZeK7MzU
 xCCv+59+bltlHtxQHJHfB7/IixkdXZn/W0TApP+GAsUMh9NWN+ifKQ3dOld7YFv7cv
 Y83dKOu3HHQdNZtfL7ybFxr2Tws3gguf6BZO14Hfqn46CrIjh3+OWsGbcxacPjgYpT
 NDRBrMY2P5FAyPXzCGi4qivs5wMnCb6+Scm9vLwN3V2dhsiqr+6HHp3dV4qXNinwVo
 jaiW5MBBySIEg==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 11:41:12 +0100
Message-ID: <20261220104115.7415-3-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261220104115.7415-1-github@ilyasm.dev>
References: <20261220104115.7415-1-github@ilyasm.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
 drivers/video/fbdev/pvr2fb.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index 2949022bb9..3e2c53990b 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
 #ifndef MODULE
 static int __init pvr2fb_setup(char *options)
 {
+	const char *cable_arg = "";
+	const char *output_arg = "";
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
+			cable_arg = this_opt + 6;
 		} else if (!strncmp(this_opt, "output:", 7)) {
-			strcpy(output_arg, this_opt + 7);
+			output_arg = this_opt + 7;
 		} else if (!strncmp(this_opt, "nopan", 5)) {
 			nopan = 1;
 		} else if (!strncmp(this_opt, "nowrap", 6)) {
-- 
2.53.0

