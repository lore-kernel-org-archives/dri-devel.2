Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD46606A685
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJXqYrIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8A7A10E339;
	Sat,  2 Jan 2027 13:24:04 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C21C310E844
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:23:58 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so10003521b3a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896238; x=1799501038; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RGZWWeg9EhXaDKssSLdJwVBUHr7zV50SsDemrrEZJE0=;
 b=oJXqYrIKbMwrYp5rqKikIvkJV8pCK9qpOLpKn++v1WR9A6/7jA4MLngFjuT+SYXFLY
 e2vW+4HP9+vM+sjp9XCRRj3LQZod3tmJJo8r7r8rcf9B7A/6APAV5kHTQD3pRDMwjXth
 EGFPZXuBh7BNWsOJAwUEapFTjhLWZ3Vdjf2Uv2eWSEJiv5mED+dNEQXk3t0w/5xVRORQ
 LmdU44vwiCM4RPpaARFY/Dl85ruJfjur6J9Fk21FLQawMuDHS+G2ZtGQwiVfJcNE0muS
 IRWRi8KEsiNn0gyuISBPu3DzYL7MB++GAxNvTRiddZmFhTG3fl8Zs/ygkGCiqhelMwnY
 mRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896238; x=1799501038;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RGZWWeg9EhXaDKssSLdJwVBUHr7zV50SsDemrrEZJE0=;
 b=YPLOPkBhWos8YH7CO5jUSOCzvpy9UBFe0dbG5plKYiaSwyhQDMB6Rd4CUnBVi3iy84
 B7tmh7IqG3ROqu9KOCvhP88lqeG9MBGHRjrYlopjPaDt5g4u9l0bT4OBCTXHQFEJuYr0
 e3lOmS24o4YpxTa4iIpLXXW90U61SsSvg9DNEO5pKCyatX5KjXRk1LpSeniN89HrGtfa
 qRebVyac8odrLOTrKFMEwo+gx3hawj/oRCccNIkvyZ4e++DR12rzfq6EonsyqyxaQDWb
 soRshIHklot3VIz2zyDHzDbC0rBwzYKgYksYbo10LMQyrJ3RoKLUj88XCBbMoAfIayXr
 qduA==
X-Forwarded-Encrypted: i=1;
 AL+hErGfp4SzqCgic7nr9kBmcjm+90LnDpqFDJgWfTkPntz8Ukms1bC96XsoD1bcPpiXoR/tlnOHFQx9wKk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHdH2pSU4ksJ4jnXsU7vTnENxy68S1aXyrG/Imva/a8gKhXVAoG
 AMRhfdtHAFpiOHTEMsXOQSljBwU0UJAGAO+MzPErL0/SJP0XODQUeayAlTl2UQ==
X-Gm-Gg: AZFdTZflpRzbtCOVx7mP/d2F1pfPNdh87DiS0x4fpB+nXRwX2RKPwrGOQimd8UxbjqK
 PPRS5LZ6lu0MU5rRc5UTlGXuiWWcXdZLyYtY7nQTAeOJ7uqCLJvNygNGlbBP/l5yMCpfP//9Se3
 hbE5y9tVAJIa/DMbOnv3dnUx498XaNlbMZjan8FYIBJhJJG67j9bS0Rqg5DVdg44MvsZaTT+RCg
 dMrlsi7w9CBHgBWaJTrDqbwSOSzWViV96zBHIzE2tU7K1gcvW6yz/jMkqqBN4kRS9gkUCOF7Fx8
 Nfg8XH/7qkVbYgcxmclA63JSIDDyXek2rl70SrAuypavpOJ5u0XZMB9RSEPDL8oE2HifyP6e+pK
 A3t/A2WDy2y06SHdhZoW5SvteeZYyjnSOYJhEUDGqrGB4fpZoBSaIF8EMkWDs1n/vC+/y8evN6d
 FAXoFGBv4RHKKzVt9QgeBWoHT2COrs0eblWK3Y+XPQD6bxgDK6H5/UU1g3HGaeJ/V1iAHKxVHef
 MF6kwUQ3jEDyXgMS6KbBAy1MM8MLWUWw/H8SRTp7QqTEzm4TTa9sfrtiMiAgUSTG+sNA8U0S7H2
 Qut7puNTyxWpBVMHBtiV3DJXvpw5oEMs+n2rgAG/Py6j8R8=
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id
 98e67ed59e1d1-3bbbb4515f5mr26377468a91.19.1798896238143; 
 Sat, 02 Jan 2027 05:23:58 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:23:57 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:01 +0900
Subject: [PATCH 3/5] drm/sched: Remove leftover wake_up_all() from
 drm_sched_fini()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-drm-sched-rq-v1-3-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4827d6d83f07 ("drm/sched: Remove racy hack from drm_sched_fini()")
removed the code that set entity->stopped. The wake_up_all() was paired
with that code, but was left behind.

Entities must be torn down before the scheduler, so nobody should be
waiting in drm_sched_entity_flush() at this point. (Even if a driver
violates this, entity->stopped is not set, so the waiter goes back to
sleep after being woken up.)

It no longer serves any purpose, so remove it.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 4214df2bbbc4..93e90566ab03 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1187,9 +1187,6 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 
 	drm_sched_wqueue_stop(sched);
 
-	/* Wakeup everyone stuck in drm_sched_entity_flush for this scheduler */
-	wake_up_all(&sched->job_scheduled);
-
 	/* Confirm no work left behind accessing device structures */
 	cancel_delayed_work_sync(&sched->work_tdr);
 

-- 
2.43.0

