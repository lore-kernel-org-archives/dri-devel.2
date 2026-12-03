Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D12E606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T62GthhR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D918112A41;
	Thu,  3 Dec 2026 17:28:00 +0000 (UTC)
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A7B010E800
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:27:53 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so14585385eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796318873; x=1796923673;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
 b=T62GthhRxlVz572vFwimO6p3SVsLpqU2SaQVftsmqJRmvutqPBWfn3xXkHDEeRlwyZ
 Q0SyOefxSUisWKJre+u9SzkgbXCFFtTzN2Yr4/MEcgG+C0Pz1F90pM28eqF9N5Z4+iMZ
 s1O9Zn62NKZ6dswneMbIjUgp43GM4FK/Lr7FuQkj+tr2gcU1rrpQMLmBNnkDSP34x0ve
 rql9gMLmNKw8n07jM9oX8ZMTA4yoAlVSpJkYOGyJsg+dinz7apmD+hN0fbxqTyphXxyD
 T6TJe3mQ1WMnlXGZ6XcU9RRSD7Xy5eun53Ib8B/WAHKgMydP36otwwkBa39YjmtX9lxc
 rOFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318873; x=1796923673;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
 b=Oz9guFB/t3Oy9nu5iZY8/MtS3WN8c8Ji20SnLuCsOMDhEZTPnx4AnQzSqlck7k0Mq0
 Jy/5BroJ2E4QWdTOY8RgWmiy0V0Vv70+oeNE4cLpWeUdjPUucSXvI3+DUq1E+EqmTuiu
 4WO/4lm09z45PXsiZD4llC5BtD/gc8s3A9maaeeHQd1U2bL5lP4UKMK6y/x8324zeuRY
 C3ZJkKVWwRH+l2qVXA14Z84Fg5Pue9Oj6wPWqNYBblhrT5tRl+ZLmJcvtUSMrts0CDYQ
 CDRSCTmxrRuVFhQrHFfmnvYVM/HpWqf4roVbB1lP4c30GvtHXcf16XBNyj71bk9NQSh5
 NMYg==
X-Forwarded-Encrypted: i=1;
 AL+hErFg6ERRBaEqoYS/UeUaKWQ5dP6WTZzeGBNX58chyQxViuZl+VQjojyjyId8cw12Ni02Th4Us+QTK6E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9l9go2AAizFPwxskL4z5p3AmXRYjA+PnQASesOCOjXL+goG0L3
 DI2gNWiOVWFv/KVdmMZYmXzaJOriJ39GIflKKg/CL8tfFL6AhDoWU/kc37M4Q3AZVVY3c/2GReO
 b7vNMu2e0ag==
X-Received: from dycnh8.prod.google.com ([2002:a05:7300:ce88:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:65d3:b0:387:435c:c225
 with SMTP id 5a478bee46e88-387435cc4b1mr2254282eec.24.1796318872002; Thu, 03
 Dec 2026 09:27:52 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:40 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-2-irogers@google.com>
Subject: [PATCH v2 1/3] drm/nouveau: Handle NVIF_CONN_TV in
 nouveau_connector_create()
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nouveau_connector_create(), the switch translating nvif connector
types (nv_connector->conn.info.type) to DCB connector types omits
NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
handles DCB_CONNECTOR_TV_0.

Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, matching the surrounding case
formatting.

Found with Clang's -Wswitch-enum on an x86_64 allyesconfig build; Gemini
helped audit the warning and draft the patch and commit message.
Compile-tested on nouveau_connector.o with LLVM=1 W=1 (-Werror) and
-Wswitch-enum; not runtime-tested because NVIDIA GPU hardware with a TV
connector is not available.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split from v1 patch 1/2 and matched the surrounding switch column
        alignment (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index cc3caf8de64b..d71a920f0a3d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1394,6 +1394,7 @@ nouveau_connector_create(struct drm_device *dev, int index)
 
 		switch (nv_connector->conn.info.type) {
 		case NVIF_CONN_VGA      : type = DCB_CONNECTOR_VGA; break;
+		case NVIF_CONN_TV       : type = DCB_CONNECTOR_TV_0; break;
 		case NVIF_CONN_DVI_I    : type = DCB_CONNECTOR_DVI_I; break;
 		case NVIF_CONN_DVI_D    : type = DCB_CONNECTOR_DVI_D; break;
 		case NVIF_CONN_LVDS     : type = DCB_CONNECTOR_LVDS; break;
-- 
2.56.1.911.g883d8bcb20-goog

