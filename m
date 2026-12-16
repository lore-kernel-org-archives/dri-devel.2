Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3008C606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bIRUXKKQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93EA2112A57;
	Wed, 16 Dec 2026 15:53:02 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 640FB112A59;
 Wed, 16 Dec 2026 15:52:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797436353; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=N32usmCZTIw1uDOF7o0CbxvixtMf13mKY0HjuU2H0ecEpEWPKxo93FBubatnbfVZjXcUclzoAVkD/Wk9Unoe5BjlEukrnFZFvk6c3hMLFvWR7ofwjamSIPOU8jVNaLjGYq0dFBixIpgQAsUGQ/3XjSlmY0M5FvYGv3fXMO9+tGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797436353;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=ARzkdxBtu+lq9PklBhsqQeHXK1SBParYtn2rO3E94Js=; 
 b=ApV2FB9Ftu9ZOj5ffQrB1CRDM59dBu9/xUm8dyQcm26ZKKcKHZYQo9Smp6m1299j4S/ru/YV/I2dFjPWxwKdaY3yonIaOI5bMeh9Qy5oZcRArQYdlLPs83vmwhzV4lgK6394g7LMhBXEwMKQXE4cRbMnsfAZYCvrOhudofPGFO8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=bIRUXKKQFgrLP29w5Qg2p9TFWMaBBMmI5fdHgF1LEbZamIKF7KNJVIX/2moMq5FNn0nn6smMrJzpWhP+EpPEHXJVrz11yTNIBNwqYP1Qb1B63VpPwnIUYhbIr8rH01UUF/h24/AoVzTg+gmzGQJipR+UJexrQt9dfa7OLF9LIyI=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=ARzkdxBtu+lq9PklBhsqQeHXK1SBParYtn2rO3E94Js=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797436352906120.68233544964141; 
 Wed, 16 Dec 2026 07:52:32 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Date: Wed, 16 Dec 2026 16:51:57 +0100
Subject: [PATCH v2 2/2] drm/xe/guc: Replace direct pause_submit access
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-drm-sched-fini-race-v2-2-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
In-Reply-To: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pause_submit member of the DRM scheduler struct has been removed. Xe
is its only direct user outside of sched_main.c, and needs to be fixed
up.

Replace its current usage with an atomic_dec_if_positive of running,
which will decrease running from 1 to 0 but not affect the special
teardown value of -1 (which a simple atomic_set would).

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 0b231228bde8..f968b3e8a056 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2183,7 +2183,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 		INIT_LIST_HEAD(&q->multi_queue.link);
 		mutex_lock(&group->list_lock);
 		if (group->stopped)
-			WRITE_ONCE(q->guc->sched.base.pause_submit, true);
+			atomic_dec_if_positive(&q->guc->sched.base.running);
 		list_add_tail(&q->multi_queue.link, &group->list);
 		mutex_unlock(&group->list_lock);
 	}

-- 
2.56.1

