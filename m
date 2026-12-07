Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17C2606A33A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0I/tdNz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 203A210E0E5;
	Mon,  7 Dec 2026 19:59:56 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3452F10E4E7
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:59:50 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso4453243c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 11:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796673589; x=1797278389; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UHUFI33AIInV2vqX7HUr2St4HNNAxYjroaVYvepHNbs=;
 b=Y0I/tdNzQXo4mZcer12f6/AKf+NV5fYUIfRLrFQc4gvNppqrpAkdHzmC4WILVgHSs3
 hBGDTy3j/FQt58vZg17Z4hOApG6c7z7brurlo1ZUz6bkoREMXXiFngL3cS3U10LZ9/6P
 mrQktt/Mm9HDHhJiHuT1t3IStA/fx29P/LucE0gSIH/8zxrOiXMKyH1NgR3QWjpPqEQu
 iGqBb3PQCAxlfNvZ30ioZmZMIShITbnTp2JJsT6ulW2RJMa271eQZ1dCo1z/dalXAyoq
 O23GwstWuwUEjxOxybjIXle/79AwSQGe77dHdM1mQnJ49dRxCt6BtCvWZ2XZI7xsu/ph
 ct+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673589; x=1797278389;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UHUFI33AIInV2vqX7HUr2St4HNNAxYjroaVYvepHNbs=;
 b=LjXdnsnwz52VYWiCDntmuS+h/JRCxVWIC2CzQ40ls4LIkWwAs8NVeaLCry/PooS0wb
 7KNotAGX4ELmde6oYL4N4v8cTL45MpKGd7td0jJQu+udmVgGeLgeoB52wNDI+BwHdBqA
 95U56kLYrfceXxtvHksq4/tnP0MXpTSQGbopZ8Rl5tJ8ob0qw17Hqq4t0wyqtY5D5Kk9
 3os1cS1M/ovORyrOdOpd8vxHsrx/Dq7L55nhmLl5MBf2ui8iuTPe7Cst0YXseLS5Nm0z
 pDqD8hSONaxkpTzS4HQX3ryUbH+NZyImwf5FaW21TEsrtYTfuJDm/9iJWnXKEFqFlfK3
 9W4g==
X-Forwarded-Encrypted: i=1;
 AL+hErGJas4RNBLznza05DwGD5Cfy8pTqNfIzE32SLM31YIRFf1bas+uSaPqUUUS4t0o9oDmdOllTeP88Wc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9uLVdtKT5V9SVhmGhkueVCOOc8I3VdBW2gFXh/svqDLx917X9B
 sJbQlSaeFiOuOiAanp/eadvK1fL13O6Mj6zvren59WvH9dKUH2EFi1au
X-Gm-Gg: AZFdTZehgvyPsDIFgNsy8RbfNWPa+jLkV/ooHla8xbvZ8ecREwymOZKLE7f+loykXcD
 ztnNZoG7fc16H34qgoKj5E73NDAToDotUYysuvvltuQjD4KeuMzbhzZMJYmt4BCRZxFzr5TVPyn
 tJ7DzVmjHG13OrxCJgpdecr7JQJx50E1kJyktXzTi3M+481vaUrUYgniOhiYCbl7j/vzSvJZr1G
 AGMS0ULJvBATE7iV1xN5LcIt7VtYeunJbc67+e1/N8zVStNoxJK0YyWA8hrBNJrwJBtk5+ER5YU
 97BTGWZD6Q/hQJ/nB6jIsjEHAY+EB7LA2wQVlsAKiooUa0LiRK7Y/flFRALle2Sxu5C1cby0KaY
 owrR7VZ00gg+UezDqiOQYUMvG8KFidr9PaazqnDltHXuPajkXY3GL8MkAXC19tmSwkEoCAeqspP
 8RKz6PfJAOHu9QDFV45WOFyOZJBicfgNAcMwwqa6jbYiqKr2Xu58CJK9f3OWr8vGjoiBmRGgTDh
 jNXzLn73IMh89jafhYcH/pfN6l0Tneeyh9sFPM3bsulSYEIoxK+9yxF4UQqCRvvkUDG+4UGzjGZ
 50HNqbk49vs0W/Oy4N9h5wWf7X+0FdY4vVN3n7wQi6Lz2M+VShe6f9itRws=
X-Received: by 2002:a05:7022:f315:b0:1b5:9bdd:5036 with SMTP id
 a92af1059eb24-1b5d70cf968mr11025640c88.13.1796673589050; 
 Mon, 07 Dec 2026 11:59:49 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm48496256eec.11.2026.12.07.11.59.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:59:48 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v14 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 16:59:41 -0300
Message-ID: <20261207195943.6803-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds NVIF_HEAD_V0_STATE and uses it in dispnv50 to reconstruct
the active CRTC mode, mode_blob, vblank state and private head atom
during probe when inheriting firmware-initialized display outputs.

Changes in v14:
- Set `state->or.depth_valid = true` (with `depth = 0`) for unrecognized
  `PIXEL_DEPTH` encodings in `gf119_head_state()`, `gv100_head_state()`,
  and `gb202_head_state()`, leaving `depth_valid = false` only for
  `PIXEL_DEPTH_DEFAULT` (`enc == 0`) on `gf119`, matching
  `nvkm_ior_state_depth()`.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 272 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  19 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   7 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  23 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  22 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  30 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  39 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |  11 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  41 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  63 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   5 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  79 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  18 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 698 insertions(+), 102 deletions(-)

-- 
2.56.1

