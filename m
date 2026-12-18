Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB16606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fc63f/H6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBEBE10E69F;
	Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0240610EB1A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:36 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so2613727a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797630695; x=1798235495; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
 b=fc63f/H6De/FizY21EQoRgC0goc+DvBMr+3tilRrk+Tba8o65sqZRZ3eZEq3+bYIOr
 RzHp8g0Ixzjb02EdUeyPWOokvvdWAOOz4l6K1rWrhOIBgsHPm4Fx8Dciyl7m5dc801cG
 41wxIniWE8xeytFy3nkTVVQM8m46nVycSvqrcm0tDZEYFhDpW4i5uBdiCgfr4aDapLlt
 /MaGoajFEByWq+OCXX4kkSrqmMV+8sf3JnFUxPgAOrwwyKnh2qVCLjlfktINwujhHvLq
 +brqZ8cItjRKOqzMqrrWx0TC+jrAz+iXZuQVhVMV/4FxAFD0SCkVAhLCJF3ctva5XzOi
 n2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630695; x=1798235495;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
 b=iQDP8Yi3TDyTHkZIOIgEcX1gecxR5VQVPSzmwrK+MK6s8d94WDOioVOAP/x+zTaM68
 A39MS2l5SmajttHUKGqJZFWQTSUkUi48cb/b5VlTQb2vFYOfR7oEWs0PZYaIRYZFRQm5
 M8b4Nf3lJVCGYAO6JRlJBH7ds136LkLP7cbvpFH+jsQJCPnC06snwVqF4109/BuQetOy
 E9L1RY1TnfJZFjZf/MR9uVkglRgL66EGzyySdgCcE+DyX7diIGuCzMu0qA1OilAUThB9
 og1+pr0XSEW56kSxNZ0E+JTqRCY759g3M64HMkRat7uXiaeG7AorN2eadl9HcAHmZEwe
 sHUA==
X-Forwarded-Encrypted: i=1;
 AL+hErEX8hgr0HzZDYa/Ql4mUNWEWP+g9iuma/Lr+pXic6Gm42d82yneBBrjtboxKfNFHoCyoDxoSG9+tTI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG1SU79Y8sdxW3buGt+INUVPW/J+3Jvek4Xwa0eOQhyD+jf13yy
 MoB0atU4O9tE3VVVm7IyfW4GuwiaDn81rqU9VBUx+1xy0igEeWYL+dlc
X-Gm-Gg: AZFdTZePQ82sDOLzdC0euMrfX+/EJ9qk06DXZ4Kkelj8XasxaMEirA9qRjuqKNUdgYj
 OhW3vaV90pJ70L4ux4QCwC2626zo4BG1i7Nu2sn3SMJOlw5pKQcHuc5hDRgw/0ioXfHnjHTZTM6
 knL+fWoNouXWyZDm1OxLG13Ck1Xstz+oodkCK7aehp6oYZ5gJaCUkr0/4O40wwrAuIBvR2iDZqo
 lApEFc6m2s8izGsolWBTrD5e0F+UyVSGz3cdrUJ13+JhJFblM7q3pbyYXKN7kJNpyqo0xKduT/6
 rk0EEbgeuXMiRzIRrwPqceE1VG1Z8c7Ec9bI/E59/ubu8yth2w97PtbCaBs4M6byk4gjDEogHYO
 uMJb58W7y99lTA0UHHADhpFAlZY9I/+9zJuSBotvvZTdqIovTOhTNInejcM3fA4uoRHx97OuDJw
 ffWduBGjU5kMVlNLPpVloD7jBtyX/EyN75WFpbW/f4QZGmKkvVwzuGyI3Wn0fty29mY3iqbPWrw
 2zLzu2WMtLZ5NX0dIwfYWueQd+ozzfRWQl8mU2bjgauqgPqAfu+93aMEjw5kn3qAVirvemuLKFA
 4vv2WMCb6eAl3hSILWpFMKx04usKOCDpdqeGeQPgH3+iMUUoATU5kSmo79x9YvGeQC68g+BXINQ
 3SpIHgFAMizyca0ddHQEP9gATBPpDm6WEt8kHqzAcoXPXRu+nxYvtNspftN3lmb1Ml2cXEIkCb/
 4f3KhwuetG0lMDLmomKOptuqgMXGNO0oi9kg==
X-Received: by 2002:a05:6402:42d2:b0:6c4:4db9:1310 with SMTP id
 4fb4d7f45d1cf-6cb34dad20dmr4088238a12.18.1797630695081; 
 Fri, 18 Dec 2026 13:51:35 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:51:33 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 nouveau@lists.freedesktop.org
Cc: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 David Airlie <airlied@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Timur Tabi <ttabi@nvidia.com>,
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Jan van der Lugt <janlugt@gmail.com>
Subject: [PATCH 2/4] drm/nouveau: start GR before reporting GRAPH_UNITS
Date: Fri, 18 Dec 2026 22:50:25 +0100
Message-ID: <20261218215027.21486-3-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

On Tegra (seen on GP10B), nvkm_gr_units() returns 0 until the GR engine
has been initialised, which only happens on first use. As a result,
NOUVEAU_GETPARAM_GRAPH_UNITS reports 0 to the first process that asks
after the driver is loaded; later processes get the correct value.

NVK uses this value to size shader local memory. With 0 units, a shader
that needs local memory traps with "SKED: 00001000 [TOTAL_TEMP_SIZE]"
and does not run.

Take a reference on the GR engine while reading the unit count, which
initialises the engine if needed, and drop it afterwards. If there is no
GR engine, keep reporting 0.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: as the first process
after loading nouveau, a compute shader using local memory now runs
instead of trapping, and GRAPH_UNITS reads 0x200000201 instead of 0.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..0ce9494f2cec 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -305,9 +305,21 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
 	case NOUVEAU_GETPARAM_HAS_PAGEFLIP:
 		getparam->value = 1;
 		break;
-	case NOUVEAU_GETPARAM_GRAPH_UNITS:
-		getparam->value = gr ? nvkm_gr_units(gr) : 0;
+	case NOUVEAU_GETPARAM_GRAPH_UNITS: {
+		struct nvkm_engine *engine;
+
+		if (!gr) {
+			getparam->value = 0;
+			break;
+		}
+
+		engine = nvkm_engine_ref(&gr->engine);
+		if (IS_ERR(engine))
+			return PTR_ERR(engine);
+		getparam->value = nvkm_gr_units(gr);
+		nvkm_engine_unref(&engine);
 		break;
+	}
 	case NOUVEAU_GETPARAM_EXEC_PUSH_MAX: {
 		int ib_max = getparam_dma_ib_max(device);
 
-- 
2.50.1 (Apple Git-155)

