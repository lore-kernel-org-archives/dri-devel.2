Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D0D606A695
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DbMPgNbr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DlltZE9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DbMPgNbr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DlltZE9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E518F112A55;
	Wed, 16 Dec 2026 16:03:51 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97398112A81
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:03:40 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 2C71A1F79D;
 Wed, 16 Dec 2026 16:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437019; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Wgx38kcqDgA7XSiwi/D5jjIC8u5tWik2oqWyJOKi9og=;
 b=DbMPgNbr920HyNnjepllhd92o+VHVJObYc1jro7klhtXB0hzs7MgmsOZ3RKfq/ASKivzOz
 Xt20Mu9MDUKmtBzsQHyik8sK/19R5VlEDOyOFQCTIbHLj5cQ9NWbzAxn7B+KfmQB6PUTF2
 kFF8zaQ5L5/Bte64U7BKAHUip+TXIRM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437019;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Wgx38kcqDgA7XSiwi/D5jjIC8u5tWik2oqWyJOKi9og=;
 b=9DlltZE9B/IEsGoyKkwiiBktZId0l0ozs7BfQUKOUyQNmkPQeXXjX6/jHlIXmP7VzRNr0N
 z+KeO24fgsCxeODw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437019; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Wgx38kcqDgA7XSiwi/D5jjIC8u5tWik2oqWyJOKi9og=;
 b=DbMPgNbr920HyNnjepllhd92o+VHVJObYc1jro7klhtXB0hzs7MgmsOZ3RKfq/ASKivzOz
 Xt20Mu9MDUKmtBzsQHyik8sK/19R5VlEDOyOFQCTIbHLj5cQ9NWbzAxn7B+KfmQB6PUTF2
 kFF8zaQ5L5/Bte64U7BKAHUip+TXIRM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437019;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Wgx38kcqDgA7XSiwi/D5jjIC8u5tWik2oqWyJOKi9og=;
 b=9DlltZE9B/IEsGoyKkwiiBktZId0l0ozs7BfQUKOUyQNmkPQeXXjX6/jHlIXmP7VzRNr0N
 z+KeO24fgsCxeODw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B6DD013512;
 Wed, 16 Dec 2026 16:03:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RZC8LVm2ImutBgAAD6G6ig:T3
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:38 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com, jfalempe@redhat.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, airlied@gmail.com, simona@ffwll.ch,
 shiyongbang@huawei.com, tiantao6@hisilicon.com,
 kong.kongxinwei@hisilicon.com, kraxel@redhat.com, javierm@redhat.com,
 ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 2/8] drm/damage: Merge damage rectangles with
 drm_rect_enclose()
Date: Wed, 16 Dec 2026 16:53:43 +0100
Message-ID: <20261216160334.63561-3-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160334.63561-1-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
 ARC_NA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_TWELVE(0.00)[15];
 MIME_TRACE(0.00)[0:+]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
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

Calculate bounding boxes of rectangles in drm_rect_enclose(). Use
the helper to merge damage clips. Also initialize the damage rectangle
with drm_rect_init(). Only shares common code, no functional changes.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
---
 drivers/gpu/drm/drm_damage_helper.c | 10 ++--------
 drivers/gpu/drm/drm_rect.c          | 17 +++++++++++++++++
 include/drm/drm_rect.h              |  1 +
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_damage_helper.c
index b4b3160931a5..557a4bcd7c31 100644
--- a/drivers/gpu/drm/drm_damage_helper.c
+++ b/drivers/gpu/drm/drm_damage_helper.c
@@ -321,17 +321,11 @@ bool drm_atomic_helper_damage_merged(const struct drm_plane_state *old_state,
 	struct drm_rect clip;
 	bool valid = false;
 
-	rect->x1 = INT_MAX;
-	rect->y1 = INT_MAX;
-	rect->x2 = 0;
-	rect->y2 = 0;
+	drm_rect_init(rect, INT_MAX, INT_MAX, -INT_MAX, -INT_MAX);
 
 	drm_atomic_helper_damage_iter_init(&iter, old_state, state);
 	drm_atomic_for_each_plane_damage(&iter, &clip) {
-		rect->x1 = min(rect->x1, clip.x1);
-		rect->y1 = min(rect->y1, clip.y1);
-		rect->x2 = max(rect->x2, clip.x2);
-		rect->y2 = max(rect->y2, clip.y2);
+		drm_rect_enclose(rect, &clip);
 		valid = true;
 	}
 
diff --git a/drivers/gpu/drm/drm_rect.c b/drivers/gpu/drm/drm_rect.c
index bd20a7535620..4e34524930cb 100644
--- a/drivers/gpu/drm/drm_rect.c
+++ b/drivers/gpu/drm/drm_rect.c
@@ -29,6 +29,23 @@
 #include <drm/drm_print.h>
 #include <drm/drm_rect.h>
 
+/**
+ * drm_rect_enclose - increases rectangle
+ * @r1: first rectangle
+ * @r2: second rectangle
+ *
+ * Grows rectangle @r1 to contain @r2. @r1 will be overwritten with
+ * the bounding box of both rectangles.
+ */
+void drm_rect_enclose(struct drm_rect *r1, const struct drm_rect *r2)
+{
+	r1->x1 = min(r1->x1, r2->x1);
+	r1->y1 = min(r1->y1, r2->y1);
+	r1->x2 = max(r1->x2, r2->x2);
+	r1->y2 = max(r1->y2, r2->y2);
+}
+EXPORT_SYMBOL(drm_rect_enclose);
+
 /**
  * drm_rect_intersect - intersect two rectangles
  * @r1: first rectangle
diff --git a/include/drm/drm_rect.h b/include/drm/drm_rect.h
index 46f09cf68458..14065fe80a3c 100644
--- a/include/drm/drm_rect.h
+++ b/include/drm/drm_rect.h
@@ -253,6 +253,7 @@ static inline bool drm_rect_overlap(const struct drm_rect *a,
 		a->y2 > b->y1 && b->y2 > a->y1);
 }
 
+void drm_rect_enclose(struct drm_rect *r1, const struct drm_rect *r2);
 bool drm_rect_intersect(struct drm_rect *r, const struct drm_rect *clip);
 bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 			  const struct drm_rect *clip);
-- 
2.56.1

