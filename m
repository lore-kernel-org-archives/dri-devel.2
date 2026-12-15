Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CCA606A33F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzZWuKk8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0448D11226E;
	Tue, 15 Dec 2026 19:33:28 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBA7A11226C
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so11437025e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797363200; x=1797968000; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
 b=uzZWuKk8epdqOWySpWmhnt/U2qg6B2gaIhyy6P170ccgRXhv7LVI1Uo5OhI5JCShnw
 EWgUw8loNUHBlzoS8hwch/sig3LLSUNV0UiKccxCd0C0+J5BW63dNoEVzkM6tSdW7ytn
 aavmOHBqencktinaLi5lekbakgrN9LTZ2Wa8nd+i1/qBuWLNF20dnbAXqU2M53AZi350
 bZ8tu2JUuKAeR8J8W/e8qlt6PR/R36/ISiFCjDECXjFUOItkLG3FsE7shvRFFnha/Umd
 Cxd76Ryl5UMzXHM+NTsucJCdCOFaRkgtoY3PPVh3pmlm5NxCm2G9QFBTwENwEFjDisDm
 oB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363200; x=1797968000;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
 b=KFf6ynU//A8BN5DXIHe0x8tfoFKmYyvsDutrLhxE+LH9aY2bDouk251Mr13m4cEs1Q
 /0Ia/1/UQCXUQL4emR/MthN6q1VG1j5y/4kgVNXK5U6o1z7gN+mdDkpXBNY5pi1QB29A
 JaV02kcUoZzObMgpBj3dkxLdTfoMoEbC7xYev4JtEw2jZeimk/bWSWGeEAxUUYvHcZeI
 iWnQi8UHl8KQ3ZaHKf7KFZfMkfs8L1TIP9xMB28aLjy+veGipt2yqtbUQsHlp87k7yZ/
 7RPIndNzUu8nktdAL8sylCC5/YC+AM23gEqa/K79tgCz6bFDnI7SlRtAmMu60zuzkzpv
 KhtQ==
X-Gm-Message-State: AB4q+uEDGBs371aMan1F4qxCkRaA40ZoD1fKtwnnkbm5ed/CzuayWG31
 CjBcSxcqROX9EOuXnwubt1GTcMBMGYt2oCB9wx362RBWGqcFvEKsPtn0
X-Gm-Gg: AZFdTZdHEk2xDtORAxTiasUYr+yoF95VuxxrQmh6RUxuLagdA7aprw9BK6LA5A2vw95
 OwwVjJAdnx5pc19QLsZE1cIhBozH5QCcuZcm5BChNq96uUZ6dPaKJLZZ4ucXITlZc8O//xFlbNr
 h/ah+LBZhg2ba9XmsE4MWVf9yWdZ7rrc6BYsFk2fJendbovfxaAZ3VaJ+UyO8S6QzXMiw1xu/2n
 T2Ku8wiXmY2oXd4wlV5fz/EYpQHZfpPQBZntszf/FFkdWFT4GWhtUpD9mUkqZsEqp3IrixSsSI4
 j2ImFPjpfMFQ63yMdXXUFR0f7NiImjzJz1sCb+RV/onYP6CphORudQhIf+KrqfBPyM89xaJ//pY
 sZQRlvczmBX/m1snTUMINknx1ceHduu2tH4cRZDbiHZvxVbLmjqYdR6ykDi/qyNPveq0mrQKQ+y
 f6suwKyk8jo4QEeeehlJU+V1MH0QYY3GDNnNQDeGzOg2+pApVbFzjtbfSj+D5/d55fxNjYL0HKM
 9xCxvfU8/RGA71Jl08yH8VBcn2YENfGDcERYaAhVkYrpRb5bF5XVY31BilE56qpguEIXY5bqr2V
 qiwjAYhCMJG/23dbJ7rb0nNc4scfNvZzP1g9TcstKsMLDqld6B/XLZ+mJYB3s30Flw==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:67b9:d1f2 with SMTP id
 5b1f17b1804b1-4bd92cb3458mr5934465e9.1.1797363200186; 
 Tue, 15 Dec 2026 11:33:20 -0800 (PST)
Received: from alienfox ([87.201.31.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:33:20 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/nouveau/bar: order BAR2 WC writes before the
 GSP-RM flush read
Date: Tue, 15 Dec 2026 23:32:27 +0400
Message-ID: <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 4aa347da9b88..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
-- 
2.56.1

