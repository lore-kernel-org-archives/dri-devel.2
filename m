Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD59606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtFr0e1u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67D7E10FBC4;
	Tue,  8 Dec 2026 15:43:45 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25F5D10ECFF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:11:09 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so984858f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 15:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796425867; x=1797030667; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
 b=XtFr0e1u1oV9MiUkekmFohRjHPsQjABDWyJXAJ3Gz/bIeupjBlwxEDJw2isfG5aqPo
 8j94hvvnwT3pfICRIyvifkBMLt6dv+qBVgpRS2M+eU1KW7ULGjXGzkhXAYsSZsdWN+KT
 +vLU7P7QFc4YDh67lszE6rOdzh/FGFP/+4hVE06Mpf+Lb1xz/7xMrmpafzlahzJok7M5
 jXlg+2Of56JzbPLptK/wO5wHqFOzRqBHn6xs7ki927g8VO+s+rpeRCd1tgND1hXq0usq
 nTtx4fiy2yWeGFZ4eGHeMqB3cLl+7ikGHTkuCedpbrKI6iNQqwMxSafOzYz11VPxCEjS
 EvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796425867; x=1797030667;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
 b=d07AyIt3+e2fANvG2xwMbiHPYsS0hCwXalyKr4fgrRsrztTuFygnuVC8KGox6E2qfE
 nNndEDprSGC6pAJ0ghiFBYz8grYmT1B9v0Vrjws+1ty1kveQkQXKCYV2K+CfbwKJf5Vf
 vYQw3H6MTqqeRP8yv2lkFOKvW+K8JTVAfh+kpkdChSIAqSa3ctbg9I6U7NuMOqSdrzCD
 2ek8tsh51HBRhjwDg00x4+qEZJ9jr3Iz8vwpLXx+F5FW8GQXL4QHv/lHQWoIzd8Gt2sW
 gGpqhwpyhSfmYP1edObNmNshrgUQOzPF9TKfbsdpRpQrg5c3AW/NbJcCktBRKvuFYrse
 t+iA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxVj+uQQy3kelRlyFJGULNPh0b6ZYIVxLueEFQMEYRMa/Ynpex2lWMRTW9pjflG2R3mPUdRxd+PhM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEJjhunjNokvEohTkD/fFh7CRbe+/g/xZMWOz3/r+UbP41dYaPE
 vNc2dDwOfk6YNaRy4WYOBnUgkC0eRFVIlMHGfVbkE9yJavCnoD9BF2mH
X-Gm-Gg: AZFdTZea1pSACu2VPAjYOaiR3xF3TIByIY1iAns5yu4Xc9GyAsV2WLZklt3mC8r7v3M
 F27H6FMj1vnhcOxttRcKpNxDm5zG6affZqVzBJ2D9UUMKapTAgYLsSpdCscfcBK83x4f6BcFIac
 J+odipee260+uL2VTpaA2Jvn5WodhldjMLMq2RaI0/h2HJGTYxX+N06/D91Qk4nc/p+VdqR65Df
 +GgEM73A+bH5fk1OmVzkQmxGzcxIfmpyBFvxF6SJc/tNRpnWmGp9Mi7Rq5RYGwVGctOGVNNZ65A
 UwaMIt7s1NAKlYgBP2GHF6CH71U78+5qCDpXHiDkqYg+wrwxBFcJslPBNXbD/t7hoqRgd/HNAWX
 xhIJg3AF81E61JtVPm1sb/FrC0RH7ZBw/ViiFvepImnui8uoVshhfwvOaGDFDg/Pqub0ZR2OrEw
 5+ct65OCRvNhAin3q1c610hImeAmPxRYiOHeyTeOGYPhZrYY5u2FkjdK+LXZjP32it8fnud8AEB
 i544qsYGXCP25Nej0RthQBC43JWf0KDh2+007PvEo2ufbCjsun3HYdSkByW8LrQPBt3xUA0xZuE
 sBwydi8xRS8vXDHLNksOiAmVMejGJAf/K9Ad34wb7b0pvOBDlhbSlRgoZG2V4sc2xHQC7FQ8Pm8
 =
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id
 ffacd0b85a97d-4d1ea4b3bafmr6740097f8f.43.1796425867515; 
 Fri, 04 Dec 2026 15:11:07 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:11:06 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] drm/msm/gem: use guard(gem_lock) in has_vma()
Date: Sat,  5 Dec 2026 02:10:58 +0300
Message-ID: <20261204231058.699120-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert has_vma() from explicit msm_gem_lock()/msm_gem_unlock() to
guard(gem_lock)(obj) to match the rest of msm_gem.c while keeping the
preceding fix easy to backport to stable trees without guard(gem_lock).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index aac5926fb..06b8bc44b 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -57,10 +57,10 @@ static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
 {
 	struct drm_gpuvm_bo *vm_bo;
 
-	msm_gem_lock(obj);
+	guard(gem_lock)(obj);
+
 	vm_bo = drm_gpuvm_bo_find(vm, obj);
 	drm_gpuvm_bo_put(vm_bo);
-	msm_gem_unlock(obj);
 
 	return !!vm_bo;
 }
-- 
2.43.0

