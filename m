Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6584606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9XCznPU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 321DB10F8BD;
	Mon, 14 Dec 2026 17:24:52 +0000 (UTC)
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com
 [209.85.221.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBEBF10F722
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:57 +0000 (UTC)
Received: by mail-vk1-f171.google.com with SMTP id
 71dfb90a1353d-5ecd9a400cbso2284867e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797261237; x=1797866037; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:in-reply-to
 :references:message-id:cc:to:subject:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LM3rCX20J72pDfAEIbli8GNQW5OLC1ur0kZVInWSyEI=;
 b=U9XCznPUMmWmj4N2Gqf4j4aZYFNONGRkt7YydV2u1fAkD4hW0JwoYAvZIaH2yrhto9
 6mcGGQPH3l6L7Ut+nPVKBAhyG+fJYM75DK3vKK8dD7zdpipeGYxYYgorZGnPsjvOM+Hx
 nU4mBINVrKGsHeSSKVxp4IdsD4b4XDz4pPXerKaFIsA/EH/mrOCp3qGBWJ+sgZqef7tA
 xmjq4NbrTMav+2VkeZ7QNssZbTCk4XUZhsgjy5n9ny3uUb45FcwRBMkMBXc7hUAPN8Nc
 9gvWJNqXAnOb1PQie9iEG3omUYhGbDS5tSAQm0EzrJ9npFhbTqyVGF9i5xivMcuKkyFg
 7t7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261237; x=1797866037;
 h=mime-version:content-transfer-encoding:content-type:in-reply-to
 :references:message-id:cc:to:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LM3rCX20J72pDfAEIbli8GNQW5OLC1ur0kZVInWSyEI=;
 b=pEvI6Ws+hUqYjwfVa6wn27vTmmvHRp4YGf606Dc20wc0+fyTfJQlG7a2F9jm/hVfL5
 ftfXgg7IeFE+OOW3PD8CQjMmteX3wZZITAtM5HHlzacLDv72mPf9uhGDzb6Kl3G9DiPn
 MbP+FP+qtOfqxfSyTHg0fv/OlvwJbL4ZKnxTN3dlVUu2r3i/Te1ypKr/KNl0BONw32Fw
 vhV8TzU3BILGYPLaHKtph6W1I7wgj9vYCApJXlA2FYJBBLfjQnmCykDBbGXSTdfYCcYX
 HSZudvi+hi7v4QXMRH6Xd8PHGNiHrET9yi2z/LIN/PcWurhhT6LNl3b3qoqUk6jJTcP0
 TFvg==
X-Forwarded-Encrypted: i=1;
 AL+hErEJZPbb69HrnS1Z1OlxmEmDHvrMNwzGLsnJkN7LSkN01Khh69qXz9l8jpSKm8tIgffwdu21WeXlZOk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBKVKvY9NxONtukCmqtEqpPFuh1F9m/fD7kO9biLmGqlA7NlOg
 LZbarv+qMIYVisUOXha4FFOvZ/o/78UQeqEhXkY6H7rkgBzpoHbdKwmZ
X-Gm-Gg: AZFdTZfWSieUZVnxyfMMApiJk8XatlGUqrFhK/jxWGVA3HHrvV+jrHf9sKT1Iw90BWy
 PVr3ng6TYT4W9sIWBReFL6q4vFgEhKTGr8ffozAeKCgNymYocwO0J5LG6TwPBqdiC1E+8gGPCgs
 z0kqLAOhwjgRu8Sg+8lFY31v6PF9Z8mGVoAZ29aaM1etqlXVn3Xhd9zTPXOeHxuqEyic0/uJzrZ
 Qie/guoWnO8e6ZnvTRKhQCOX5gLsebSGfoPbsaABWv0bckiHyLpDxNCuOqQi8Y+vCsdGWrRJkG3
 I6tck7/eYsPV2iQKK+Lwe3xBjXpMhIN4nw82cKBCQMQD49TaIIJSgFnzA5AO0JFlbyHIs7VYeJZ
 o+t4n+hy1LxfNx6bEszlXmnAtXyftUvymTSCMEmDgRPFDE/neR54Hgwls/iM3iJKIK9VWQDPmfb
 KehZbP5RRgPnJ6EgZFMCEVw5g6iRfXgmaqVcohx03KKKNUkEUbaZkEZ2qFHPcJu3Jnu/GJcGlGN
 x1O5T5ifNHQUR8UqKO1qg1tHcUGJ/SyUjnPZZYKnJ1BZMmi/MWA+32a1mkUPX3Y4NIw04UEzCaM
 jU5y1QjbWpyZgQLt2i78+T5JkHZBBAdtm3YwF5Kcj8Si6/ipaSED/dmAnw==
X-Received: by 2002:a05:6123:2c5:b0:5ec:c186:d22b with SMTP id
 71dfb90a1353d-5f18023709dmr3495669e0c.22.1797261236858; 
 Mon, 14 Dec 2026 07:13:56 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
 by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:13:56 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 2/2] drm/nouveau/gr: Prefer R580 graphics firmware on GV100
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
    dri-devel@lists.freedesktop.org
Message-ID: <179726111636.85809.17524752164287983521@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow the GV100 graphics engine to use the FECS and GPCCS images
from NVIDIA 580.196.11 without replacing the files older kernels
request. The images carry version 3 signatures and use the same
bootloaders as the unversioned set.

Declare the twelve -580.bin files and try them together before the
unversioned set. Keep the existing GP108 boot descriptors and leave
ACR and SEC2 firmware selection unchanged. NvGrFw=0 selects the
original set explicitly.

The -580.bin names are provisional. The files exist locally for
testing and are absent from linux-firmware. A host test exercised
both choices and fallback with partial installations. The retry
only covers loading. GPU authentication and execution happen later
and remain untested on GV100.

OpenAI Codex traced the firmware selection, generated this change and
commit message, and ran the build and host tests.

Signed-off-by: jedace07 <jedacev07@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
index 883adc7f0..0d084fa52 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
@@ -315,6 +315,19 @@ gv100_gr = {
 	}
 };
 
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_sig-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_bl-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_inst-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_data-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_sig-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_ctx-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_nonctx-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_bundle_init-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init-580.bin");
+
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl.bin");
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst.bin");
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data.bin");
@@ -330,6 +343,7 @@ MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init.bin");
 
 static const struct gf100_gr_fwif
 gv100_gr_fwif[] = {
+	{ 580, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr },
 	{  0, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr },
 	{ -1, gm200_gr_nofw },
 	{}
-- 
2.56.1

