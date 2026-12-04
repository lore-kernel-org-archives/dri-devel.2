Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8F5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPYCU7Z6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C36010FC32;
	Tue,  8 Dec 2026 15:44:19 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54B8610E304
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:11:04 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso1089601f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 15:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796425862; x=1797030662; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
 b=lPYCU7Z6L5HmR5IM+gPv24w/D2jpKwcj8lvAfUJcR885bhX7FSFvPov4I5T6akSGJh
 j2BhP6Q6hAptXJ6IHlpTQqc4sSzl0tvMvOcjw7wB/GEiGQaswE4tGLuxPEDA03g+dVaV
 zTWKuLXJgmUN6YP/uff7GR72k0sEyQ4tvQjDvOqxpCtJxj9TH+Fj2hID34/IpCoq2sil
 x0sdkJqxJBxbDWHF7EkJHoahuSJlTnl1lr3TEWalTu+oqHQot03CaBDFPKuIvKLz62Ta
 4+QujRiLBA1NvGuWrA+whNjK7uTehk+OXOMnkMvYBGBTYNfCcNNHIhU6NhYRau3S3ONf
 jjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796425862; x=1797030662;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
 b=gomf5IYnWcv6BbYi4+CRBsE6gda92BDbrbgFrN0vjrzPadEHxJOvpU8iElli2bV1AX
 BqAjTnzNv4dE4j1FXlZYq3Bsy9a4BQcmsopXpLdFzVb4HVIug8yAUc06G9H+KxvHKGLb
 vreiiyywjfQNPMBkMeAF9bDV4FNQoqbzE6QXhEDyRTP/teJAzWBbFKcz7ZQB4M2HKj6W
 6vyR08oMyF71NxKFid111/EgVJ3XzZ08AhVSht75urH8aKCYDXNcaxIJvhZLC7+nO8gE
 qMCWWP3cXkzCsorCuCtWymssrxSiPcdqi+CYeOSGk/j6WTjo4SNeOpc70l7bhkWGtHHx
 1ujg==
X-Forwarded-Encrypted: i=1;
 AL+hErGA3eVDybMaz7mi+ou41ydPNqATI+iqYKEL1B/XQlKi6eR8mQL7vfmAB2b7QB411fA2GL/Gwnuh6ZU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0Ljysuvtilz+uKMb6Tdiot69k+9ZD84wo8/L8pnO2QJi+q1Yd
 LuRare7Euee5BYhrjz5g9cBa+dEa3zCYHawmtQ0UxgK6YoN8eFkLA3Jl
X-Gm-Gg: AZFdTZeCicfOXj0bmOpMqrfraEVuRFuOWy0CB/d/hUHSxeNKFr8zMqegQoFQKD021Ki
 SHy1Bu7qRdg2GkIToel1JJn3NQi8J0tBQE7oZwt2MwDNpOxQfEtm46VEuL8C0jBtNJYfzAVldy+
 EBTKPbm3FhOC9e9yVQ7pXqH3JgLT3W6omM3xcn5r7HKR5DDhnWK1JPrpRljtK/ffPgoqjf0lSt0
 i6/aFXcuck2cqJUys1gYrpDVF73pyE+MQPEtyCvAx2bEpSgN1z295v1AQHywQ+bGFwkmo+tMIis
 yW+diL8buQyH9f0Zai9ZrrVIwTDbsQw3b1RLRdaXBpwPsLKhNQozsTEFfoq4vPMLtbz1czffrbp
 cRjEuiRCo5p4njTTiH/Vxc1rLbX2RV9g5eBz+KeWq/l3KbEndRp5vbLHeVHGm7y9QgXqx/75fkU
 1fD7c2ubbd8ISOglqpsgY67kbMIWu2vsDyCfmLRDziwZtQnPYzFla8aGm4yd3sVHQFZNjJWNWSF
 m78pZ0EKATrxcLhmGfl3Wac19TMqx/Dbb8eVyvbUgD8unE2kVRri7uoqtkSeO8Pf1SmYVw4CrlO
 LAPBPsPKPa5s1XFyiMNbHS59UqTIpZLdQlagz//KRbXVMI1uAP+NcSu4HcFDmVtgKFD18OR0cK5
 1
X-Received: by 2002:a5d:5888:0:b0:4ad:d65:aaf9 with SMTP id
 ffacd0b85a97d-4d1ecde3293mr6458783f8f.56.1796425862407; 
 Fri, 04 Dec 2026 15:11:02 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.10.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:11:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
Date: Sat,  5 Dec 2026 02:10:56 +0300
Message-ID: <20261204231058.699120-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GPUs without per-process pagetables (a2xx-a5xx), all contexts share
priv->gpu->vm, so tearing down the GPU VMA in msm_gem_close() breaks
other users of a shared/imported buffer.

Patch 1 defers the shared priv->gpu->vm teardown to msm_gem_vma_put()
using explicit msm_gem_lock()/msm_gem_unlock() so it backports cleanly
to stable kernels.  Patch 2 converts has_vma() to guard(gem_lock) on
msm-next.

Changes in v4 (addressing Rob Clark's review):
- Patch 1: use drm_gpuvm_bo_find()/drm_gpuvm_bo_put() in has_vma()
  instead of open-coding the drm_gem_for_each_gpuvm_bo() loop.
- Patch 2: add follow-up patch converting has_vma() to guard(gem_lock)
  so Patch 1 stays easy to backport to stable trees.

Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() in has_vma() instead of
  guard(gem_lock) so the fix builds on v7.4/stable trees as well.
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and
  priv->kms->vm.
- Re-check dma_resv_test_signaled() under the lock and loop on an ABA
  vma_get/submit/vma_put cycle.

Link: https://lore.kernel.org/linux-arm-msm/20261129090012.183245-1-vlwwwwww@gmail.com/ [v3]

Vladimir Bely (2):
  drm/msm/gem: defer shared GPU VM teardown until last VMA user
  drm/msm/gem: use guard(gem_lock) in has_vma()

 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)


base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

