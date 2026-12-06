Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62AB606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0qTqiHD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51A4610ED53;
	Sun,  6 Dec 2026 16:02:59 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB15710E9BE
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:52 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-33fb4680717so1916349eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572972; x=1797177772; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
 b=g0qTqiHDq+d/jcDCMuyOXO5e7LArPk1bfHhLWfB6GwC6DXsWi1wrlF9eu6tYYCF791
 Cvse7Y+YeXVItLlInMiYbcnBc8gVRqxNSslxwVsQ95ZCq8FWAAFijSXYeRDlkjh5xi5W
 W6+8Su8/+/RBfvQrdcUPO8ES93GhDf+TGdlZWmeOPNxQqYUwUwwmUFEMObK9vacCNOS2
 B6EEWtZfBr/3aqM+b8OoWzyQD027d0j36MCmWybka58Nhoyy2Jjl2c+HZvIJE0JSO+VH
 nL91Pz+BfesMMOVqbNBK2Wgk/Bjexcl/9b6ejcvNzLge8mFKG2Q3p8mNaKP5PjNo6/19
 PBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572972; x=1797177772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
 b=JRxTT219c2Nev0swYcYibzPU3xh9uWfYeF5l7c6S/wLvPEhyGTpykmBptOIJSeiqvb
 xsPYNwv38re9DvKrP1i5grnriXvxYp09moDfjMS0HAcblv3+RG8c2vr23J8fHFgoWREB
 wNE/Y0XCHP5QC9n6IMKPK/blfuZCPQGAqpg7aQfSSYVkflGysP0QkZIcy+KuLcH1iBMF
 TiTriPK2WaQ+oWs7iPa/asy1kLQYbFtpD8auCr7uT+hfV7OJ6hU4jIxeOE9Zd4vFpYb0
 xcA3a+W3Yt2bp68wHyWHKigamCH1gqu7f5q8E5BmBrddrXRFAAEGHEleGNkkGsuMbwLP
 OVvA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5LRM0VmzzULrlJuIzABzacFTO/Pg4n+ZrZiG5Gi1EQzepetCm4NEJl5clw+B44mLUlTzAG2niw9o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9nJJdv1Bh+IJNqkmtM1HB/4QLZqzl0OLCzLCn+tFTjZyZA9IB
 EIICGDZPodlbI3bWX21JHngT4WItRicLxo7mo2yK1fk/gsWM0HrRUa+T7Z1y3wVc1Cg=
X-Gm-Gg: AZFdTZcbZbJNAG3WrLpajrqajod4MVcUED7ImNjCn9/KaUeleppOgAMuswO9aBoFuvS
 ojku6ZRIT8ad97vOzM1Y5jT4A3ZrkiArKAcQb+Id1MwhyvVWh+XSX4Br/erUhzv4JF1xTvkFzi4
 OSz54Egmcztf21raoHVmlGZfkJumTbgTLB4DuiHqlYdZWHd2+bEiOdqmP7gem8L/sIH2cxwgHOS
 YttAGB2Ywjk1ishZLUO1DLqZgxi+Uz/2fO5E/b+Mj5flwRWk0D/z0DC1L0KDEevTMv5IjuTO+fm
 RjdJqBtYDuQ9hjmI6cDQfsDHINwRKdXb66lR3xqlMdhBuhqdRabeYBIHtAtwxRvDC44KCsBfutQ
 zsHS3mcxC/QNuJ1g188vKf4kI3D9Qa1/lWpEYs7jfMKD6thgBA4DZS4dyOOz45wr1bgC30lZkGm
 SngnyCn1T8849QCAiujz9YFboDEKJ/9Tx5pXGLkK46QiiaEGxFyk4xSwRRRdgH5rLFa8vWiVlBP
 BwmlpVQwUOkudvng7I/3L82gKUnt1qfkr3+3rbGs/GAKBJwX8p7AzfgzS67eN5ttp0+zX71ksSB
 zgDLK3LChQlLqECN0rSztPgmWJza0IS0fjb2iQs=
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id
 5a478bee46e88-387520db8fcmr7824597eec.14.1796572972065; 
 Sun, 06 Dec 2026 08:02:52 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:02:51 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 13:02:43 -0300
Message-ID: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v3:
- Widen hz to 64 bits and mask/apply ADJ1000DIV1001 in gf119/gv100.
- Drop spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH encodings.
- Install the reconstructed mode via drm_atomic_set_mode_for_crtc() so mode_blob is created.
- Fix u16 wraparound/bounds checks and skip re-reading already-active cloned heads.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 66 ++++++++++++++++++-
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 +++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  1 -
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  2 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++
 9 files changed, 151 insertions(+), 9 deletions(-)

-- 
2.56.1

