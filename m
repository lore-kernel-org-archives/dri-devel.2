Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5154A606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFkkBf55
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E27910EA6E;
	Sun, 27 Dec 2026 17:20:00 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83BD810E6CC
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:13 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so19026945e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798216872; x=1798821672; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
 b=LFkkBf55rQ1ssZJEcw65o+MaJCLrSEbBP6siM3G8rvaHyS+j8WdGlpBbBEcbV779KW
 Ef0iJ/Ys6XFRovlTGicZBp10ZC799blwO3rfyHyXSywpNW3Z/whbjGS04gwG8KK3LMDP
 TXdm/ILejmz2mNuRfsBLN0gBee8661302i5LFpcgTNTbzxmkz2lgVAwZEod8BnNRpxPb
 MpFhWLfkV/ME3WaE8dWkU+zJKMgKiV3xpWFO1rFFYrXXkQkoPu8sv8DQNVAKQUf3nDtA
 KYPQWA34zrtPJjy9VcuJKznxR6z6DfAapVmGyz6rzlJ6a1xiwXVIyMroX1a3NjAX7wtk
 +mTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798216872; x=1798821672;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
 b=qRXd3n290f+d3ApRIJKqOGnOK9EDB+luIRXwQkAINpxoTeG2HMvzgq70gYqUYZvbq/
 jVTj2A8ePJ7VutM65InqGHQBm2P3YI6wceOxKbkVNg+UsKCrraAW7VI4NWANRrGKg1sb
 aPE9WEQZSSbiYIYaLavymMgE2mjsfDkoYNBkNHehu0QtlZeodjjmhlVW58zVYgTC1IfG
 1ZedZqmcgKE0L3XLZYEfG3/l99ZOKRfHMcrX9Jjb0NOktvP7BKyBm9lglYFDeSPCpJWT
 U7zd3OuDYB5vmRVW+dIh9e2UE5f7SMXebJpsF/VmAFloyszZ6pHUL0EMEezGmFYLrWle
 gong==
X-Gm-Message-State: AB4q+uHgTJwCDQn/ySOty0pwGRuUcqtd450xq3T4lKXM1ZLp5tQXgsBs
 t6yn3cF9uQVlFCms5wGIDowocwy8fElBTsSEz9H0DC4EaXSeuF08PaWTDoazPQ==
X-Gm-Gg: AZFdTZe+NYftbKqKo6QHYTzhEEpoHRbj+QauUJ7xEgl19+pNiaGypOzNL15BKSJv2RN
 xyPp6/l11HjM+mDUXR9s2GEGQQgO2npaIDP+pJzFEIHxtv45NDFUYwXt0/W9k6I0qF9fQbwiMTI
 fKvg2kAIIYydwbKL9Qvp6WYMs0kQO9A4c/ETLaxWtnk15wMrqKLL/BkQ8vH57TQWYB8rABzdVgV
 qv4FyykFrPIAe5IAhoqPAm5ns+/s0BNhN2ODGbrGKRhcRm25wpMnvYPwA1fSkCwAYH2mZNowaZW
 aLNHr4Prj0khTBhObRDWJhfWjgQ3b03KWnTuqqyOx6MItgMwJx1Owjb2966NPJ6kQmrxy2PjjMg
 PLm0rIaHNlg6hzIU9Aror7htTvuVlMQPJf+Z1GOGHxXv+BQVpkYQnqsGBYl3e8dNx5OAIBc0fCy
 ZwpsKduqUBfQPHG5TWEShBmvnkmtSYOSw9LmJc713OcwItZhNtUxq7aWDYHaDmuO4QVdv1ioNt+
 TScm0lQw321BgWnHjmZZL8ZdyUfxBzaTkZZmE+P3tK43IehCGpx6NgfCu0OhDUp8489pgHPByjD
 vXRahqD52vyYbMlLn72RDwhODpzhvE7UF7pT6g==
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bdcf8aaeb5mr217153075e9.12.1798216871882; 
 Fri, 25 Dec 2026 08:41:11 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 08:41:11 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org, inki.dae@samsung.com,
 lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 airlied@gmail.com, simona@ffwll.ch, mail@taterr.org
Subject: [PATCH 2/2] drm/nouveau: Replace create_singlethread_workqueue with
 alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:03 +0200
Message-ID: <20261225164003.53845-3-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225164003.53845-1-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

create_singlethread_workqueue() is deprecated. Replace it with

alloc_ordered_workqueue().

The nvkm-disp workqueue processes display hotplug and event work

triggered from IRQ context. It is not part of the memory reclaim

path, so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
index d44c4316a578..eb812e4ceafb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
@@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, struct nvkm_device *device,
 	}
 
 	if (func->super) {
-		disp->super.wq = create_singlethread_workqueue("nvkm-disp");
+		disp->super.wq = alloc_ordered_workqueue("nvkm-disp", 0);
 		if (!disp->super.wq)
 			return -ENOMEM;
 
-- 
2.56.1

