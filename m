Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E7A606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nI7PFH6W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29981113991;
	Fri, 18 Dec 2026 18:29:48 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30026113991
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:29:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 01D611A1B38;
 Fri, 18 Dec 2026 18:29:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1D016044E;
 Fri, 18 Dec 2026 18:29:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 325B1103C1ACF; Fri, 18 Dec 2026 19:29:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618574; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=dRhXxxdJADV5F3ldwlDbVdIhGeBllfJJOjxTAFOTlY8=;
 b=nI7PFH6WVaWgB+mASCFFZdOA6wusi+ViGrcR8o7LJPU3sI+6fuSJtSQedjVeCNr1EXCz/Y
 yQ5zLLq0/txoWUjXNLglekPpW5XuvE6g3bri6/g+S4nr0anGXy0KR783nYHpr5MxizcdTj
 Umc+GzzLmRpzBMMmuoqRZuiyq7fuD3zZiVyktCqL/rBPh63Y/bJus+KSNLTN8eVfH8gvud
 c85V/ZQ5s41BE3UAXYUqch1I9JgXZJcdKdwGY5yBGllLoaC1oXXJn9ehcxBdNaqYCHfeJ8
 uFPiTvXMiSja5yvA9MCHKuYo4WnMdJEYkZnzF60XAQv+OIGpaHmplH23TzzkdQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:59 +0100
Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=736;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=p0X5HOV0pVegTPSMZ87ck1Idzxjpxrc8Mt5hz6dAJK4=;
 b=kA0DAAgBIK0uxlsQLOIByyZiAGslezah7ZhcReTm0E2ieDyfz6x8+IE0rQgU2c4oBJEa3SuMk
 4kCTwQAAQgAORYhBE+PuD++eDwxDFBZBCCtLsZbECziBQJrJXs2GxSAAAAAAAQADm1hbnUyLDIu
 NSsxLjEyLDIsMgAKCRAgrS7GWxAs4v3wEADJih+i79O4cQ4c4SZFyFTnalFihpixgTMU4v7u/zI
 KSENqKG23oLE8Hi9U+mcYmRRJfToJLAfLExRcuYDO38R2q+jdf+jky+J6d4RF6l/KbXv42anqAC
 y04D5OX15FaRyqu6l8QjZmMu2xBf94DGKQlBYSy61uk74eIMKlpGSCbGkiIaGm0B8T+m5pRrwRg
 qkMOxeivGut2jzLNaBgsFsZ9jCCorWLaaCklypXDr3igCpvL1r+50A7FN9TD6sZ5JVfP8jqMpp2
 EQbN8+o6rUHRsYer6fPzCNgbih7RIYhM5jSp5rC9AvpLUWnl8eJbOvommF14jslkWVsLQONl2lh
 nXwyzOoG9N/SbM/2tS9U/ocUjFr/5g+O+hbljNTKWm9AszN1e7/rkzblDgZnixlqxfzs2cnBQG9
 qUJWIRErwcbQUya5Rihg5Jk4eTLi3Ojc9ItafhJ09bZDZOqTAOFVNg6aLRSaFQwZrw7xUBDn6iS
 JEeJb6H+LXje9qm83ei2YrtcyrZrJNo+dZ7Zc1r9vpvIYlH5NXJ9LcGTbFAn410944Hxboaj2UF
 GH5tL+7xiHkYzKv+ASmqjzE+US27n2wFGAsVJxcqnpUQJRHL4gRYrcNjhXoyLKoLNpdo4jFvEZf
 doy+9ZCA2kYGoRuJCkoo+pkTTBxKKaXJvb8o0l/l6nA==
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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

There is no need for a non-const pointer in this function.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 include/linux/list.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e76c..8448d34b6242 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -805,7 +805,7 @@ static inline void list_splice_tail_init(struct list_head *list,
  * list_count_nodes - count nodes in the list
  * @head:	the head for your list.
  */
-static inline size_t list_count_nodes(struct list_head *head)
+static inline size_t list_count_nodes(const struct list_head *head)
 {
 	struct list_head *pos;
 	size_t count = 0;

-- 
2.56.0

