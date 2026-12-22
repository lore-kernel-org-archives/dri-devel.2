Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A5C606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WTH5IsB9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6983610E851;
	Tue, 22 Dec 2026 16:25:14 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BA6210EA41
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:03 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so695383f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956702;
 x=1798561502; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
 b=WTH5IsB93YvPWCMHeDk2eaknc89iJNtclmVKmi4v65yhyaha6F3IrdW2zr7xZeI2JW
 gtAMVFhhSqjT+1oM8+sEPglW+kaTDwmJsjU1LagU+jBNGOex6ZaDeKm+m3JahPNfbpyf
 TAlans7/LgIqxA9B4GcjSTJ6BAjxpKnMpMO2NCsG3PkIzvfBT2I7Eu+DRQdzEX8VLyNH
 P0gGDvu7dD1VyGMu9WhL0OcRRnOrcA3AYFfYGbqpL86J2aLFmoxjk+IcUr0kYW+SRX99
 /Z/kvWIEqgs9dXpKBxzZLbNKi37nVJa6McrIdaBRRmC0fHlcu42YDDrp2qgr5gidaUyj
 QrAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956702; x=1798561502;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
 b=vjp+hmn4Vrk1joETxsJ0t4H3SSXN0KKk9Hp6f/Dzhq5t1Md/Cqf6WUEawb3ePJx0Ad
 kKp8KFdsiPxYx9a13v2J25r066MluNTo/M3pr7RSiJ46MO8xgTXKbs23bAH529roO6lN
 O/C0u8oo5jWNBR7Cu2iWr4+O0CA79XXBLz0J9ofgiIlT2s9rwS0qB9swAvsz8LGfleL2
 2JqzvU/OfhcO0E4ZI50/JtgYiqc5V0b5iA5kdO5k+kCs/HoCi/AcisEHzCacyMMLED1O
 inB54imZCR825rVTxqeH7WDNaEVZiKaa47jc/39zVOI3ZmAWGdfNoDVBuXlkI+YHlJU6
 1MOA==
X-Forwarded-Encrypted: i=1;
 AL+hErFlHo6ALc3XAerZbw4B7Q8Ee4K5N0dALRopTYldXKyGA18qVe7Mwpst81ku9GMSX9AbeNqSB+PNdq0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnRwotpKPLhw5Xs8HcHchD5eXgVoxg4O5yxfdeGhJg+sDTZSCg
 lSEDnjCx08naGLPoc9JF0lFjah34niXlLyCQ/uxJWZKM177DsAgNziMiU+Dcot3auwQ=
X-Gm-Gg: AZFdTZe0cmM8/7WFAkb19mMAtE+Kl+Xjz5Udz2fBLJa4/5nDIVn3XVBG5sAJ8YDLHFe
 bd4BtoUUDw0oQufp16niBlzPM9zDX3UImqfMQiYIMxh5nzeLHSts+SW0zTCIYN84WTccYOIX38C
 79GJMD5kd0QAjaA2KMWAPWCuRrBE0o9mAQ1+7I5fk+EWxIRfvK/Hp//hIBaUEwU8+hzXRHK8qKW
 m1jH/CNiOCG0gP+zl6zSNq7UqOq6a4BCgc/D/R1SBgT7cS418qqUiqTxbGJfnSRShHn152HWFh0
 wPZ47gKWQVp+G2VtSN/XNE3/L+NIUbPiY9TYN450E3SrZ6oxN1thdkUm38F3JUvtKVBtVp9AySq
 5HfwfyqZH2RnpUSMegOzfPHRGhH3KfAcDZZTn6rdIKalPt0rfC4z/bXu9kmHTp3zWHzQydUyBfl
 pRmvBAegGA1Hz4rfebzTS5KTLPGRFNjv39MZR59NC52v8+sP56eLYyW3NRF58GIkxRUqdXVjGi8
 J2pNOapfstVsIcAbpBiQ3rfP2hgh/fym8+u9R4HdW2idUosvmEbhK7GA0AaIsnGlb5LM5bCt79C
 e/MeyMSBJxYqtpoh8srNtmOrwPhnsOffk5LzQuBecJf+/gwQ+a/5TC99p/7EhW1oKLC+6+/mp0o
 eVw==
X-Received: by 2002:a05:6000:22c2:b0:4eb:bbd5:4f22 with SMTP id
 ffacd0b85a97d-4f00dfeaa88mr4886840f8f.23.1797956701922; 
 Tue, 22 Dec 2026 08:25:01 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:25:01 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>,
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>,
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>,
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org,
 kernel-team@cloudflare.com
Subject: [PATCH v6 05/10] mm/slub: use stack_depot_fetch_into() for owner
 tracking
Date: Tue, 22 Dec 2026 16:24:46 +0000
Message-ID: <20261222162451.986282-6-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

SLUB owner tracking stores allocation and free stacks as persistent stack
depot handles. Compressed frames must be decompressed before use, so
__kmem_obj_info() and the alloc_traces and free_traces debugfs files
cannot use stack_depot_fetch().

Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
limit and debugfs formatting unchanged. Continue
to copy or print no frames when the fetch returns zero.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/slub.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index f6720b9901486..98c8bb4768354 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8343,12 +8343,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 #ifdef CONFIG_STACKDEPOT
 	{
 		depot_stack_handle_t handle;
-		unsigned long *entries;
+		unsigned long entries[TRACK_ADDRS_COUNT];
 		unsigned int nr_entries;
 
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_stack[i] = (void *)entries[i];
 		}
@@ -8356,7 +8356,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10046,12 +10046,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 #ifdef CONFIG_STACKDEPOT
 		{
 			depot_stack_handle_t handle;
-			unsigned long *entries;
+			unsigned long entries[TRACK_ADDRS_COUNT];
 			unsigned int nr_entries, j;
 
 			handle = READ_ONCE(l->handle);
 			if (handle) {
-				nr_entries = stack_depot_fetch(handle, &entries);
+				nr_entries =
+					stack_depot_fetch_into(handle, entries,
+							       ARRAY_SIZE(entries));
 				seq_puts(seq, "\n");
 				for (j = 0; j < nr_entries; j++)
 					seq_printf(seq, "        %pS\n", (void *)entries[j]);
-- 
2.43.0

