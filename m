Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA29C606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkdsiVIB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4148510E584;
	Sat, 12 Dec 2026 14:02:30 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FE3310E584
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:02:24 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b4efdc8c20so11301137b3.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797084143; cv=none;
 d=google.com; s=arc-20260327;
 b=KBoiiELbbeNQntp5W+OINpFozgIJHXiDvbmM29mG9XX/iPnYjvV1XpuY9AJiZeWRgd
 WZgsLvpP780D0xzx8f2/2MG6+tBPloXE4UonpegqgXEzKdnYLHC2jUzEYwy7rLHGJPNi
 QnC5z/qKX0p7xNC4hVpZxKQtztNdwb2HqTeMd6mtCrJWBglo3+NhUr5ff1mssc8YqeON
 iOstvcmb/gKfWHP4avMlseFFEP755wBcibdaCcE0/utqtiraWPIvuGJtexf/EH6ldW3J
 yUabF6ooTcpaJnpSMOjcYvF4BtR6BV+U2iiK400EUkql1r9PUi7EYK8SMOBKRpdG1Ket
 4AZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
 fh=Sr/KqjU+w4tGTTvojCLBiQGaVM+nvT1/U52ntWh0sjE=;
 b=Jvd1yj3wWoawDcYyFjoQwcVd5obvz79LvBj1JRVY/iQkUxHrDBP0rUWeZGLKxxcGvG
 S+QCEb0MCOkONEnLMx/hZllLOa23ioNfBoOMs3NLGlS+mo3rxQzD9Y9diJ4ZLzpVJp3Q
 HK7IdTbcojHaHyAI7tdqa5F4olpxcmpXYCViS4s8re47k6RDsrB7D+FpNBINprtnlbIG
 vF9SX8CfRthYJsauEc0D9sjjv8TSS7pIOqEiR1MDosh75ZDfiLiK8rAaM4o0UTASBnAh
 KNyDrR/B+Y+AodgtltdPFCDqiXLUMEieGFtGGkiL7mwl37RNLv6AVYVFQfsZP+v3WRRg
 7DIA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797084143; x=1797688943; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
 b=DkdsiVIB2AsLdAXgWi5gmyPGBOY6eFZ3MU6nz5pOCgz1e+Eu6G2mAUPsP6X+Br7f5R
 tb/70xsBi03/1BDwzDaonMWiyW8ESm4U0LWVTVwXDWjZLQ/7LCyRQUGEnNreJvNbS8FM
 qNGMg+od46FMr7MBqnBNvNmc04TGPVD/CXZK0cVdw9yORKdBxUocB56Twyq3AkYmUEDw
 wvQW78+YOkiiK62Ro/VVAbKDBe+CpF/FJT4L1WEad33FrWOg5mXojpw0Gh2qJ1lfR2fs
 Fc1pcJVdFTLff5HGhL0J90Xg6Rnkn7X/N+1zjXe8uKyq/uQVW83sSoT7TMXlsdyWNGwR
 cynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797084143; x=1797688943;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
 b=dQJsfOC3k/7L5U6w2bQWA6EQrn2/VxZK2Lw8Aq5uVOzwbsFVr4Sv6QWZHI5tVP40Yy
 QUBe83xbj+5hoO2jdYytkxep44gcFFJ9U3pu8JEFfxJx+14pF9ZXf2WCGd51EdhDH+Wb
 4itkDZVydFBmmCko3Lv8xC3txTV2CAj521O0KhagBbLC9n/upxcCCMegXba7NU0DuZI4
 iSaC4qN2oyGiDNPowMSsgveMUs3UnpPUWxLKMGqbO5yhvrEz9NjrxImRDa4cjjh1FX4C
 R3BhAuj9dJqkMAqbT2Iq02NIN25b0laVFfwnEQEhgovb1uMxl3ExnK4d5QXKIwpnPZZl
 gcAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEl9SoMFTu9gLO4UlLS0yw5aJsdXY68noNQRR4Ud7pk3iwJEKGDz0i56/CHbgL2aupI4O0wYkPjAhY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEY2W51nG6x/pA76fGG+vTb8bRGN6HZIKh6OyJsnbHe51Sen6Hu
 7FM9UTw2EIIq0Jtkms8BfoMh8TeJ7BaMz2Avw4eQ3vFWna3VZrctOBvFflEAy1NAws9fW+YMyT5
 fzS9VDkx6MKp51XDHMu6xZbbDwhUMSnw=
X-Gm-Gg: AZFdTZcC894uvKIgmbmKknUFoSssRjwzKgl1EPxTQ4tIOoQx95hgcb32gioo9utcfwi
 K+v9Wu+6UXayuxBp41vqMoPMlIUoH6ILERls1Uc22RTYWbdE2nnXRSJI5i+oE+ycjCTMMDnNiST
 Lwf+q2Qg8q4aJvHL2QxPqIs9l9RRAdf5zHSvpeDfFAfE9R3stEIaVkDZ/eirBfrtkUcXdeugetZ
 hGkGLrQphwj0kC5foZDzN6C3nnR9HtdlGoARRHtSBQyt+pYSl4L6ubDt3G1/Fj6xgJvj/y7LnwU
 Y2WDdjBLpmXCpdvMPFWUHYgGN84Ml/9DpL8QhdmEdOfUuFv2VAhE8sMft+NnigBUQCd9y9p7DIZ
 JdkMCSQyvBEYaH4tKZAqRrS6H+aUanoPLhbnvWqw=
X-Received: by 2002:a05:690c:348a:b0:8b3:5b88:a21e with SMTP id
 00721157ae682-8b77781fef0mr3437207b3.31.1797084142944; Sat, 12 Dec 2026
 06:02:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
In-Reply-To: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 23:02:12 +0900
X-Gm-Features: Aa3M54oUXo4NBUJUyG67hklUZI14j40b58XhGuI_SBXrPNY3QoyygQQq_BUDGMs
Message-ID: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko's review raised two points.

Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as is.

Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the SW
cleanup drops the GEM reference while the PTEs are still live, so the pages
could be freed under the GPU.

A proper fix (an unmap that cannot fail) looks hard, and I don't know how
long it would take. Until then, I think we have to accept one of these two
on failure:
 - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
 - free in SW as v2 does: less leak, but a possible UAF.

I believe either is better than the hang we have today. Which would you
prefer?
