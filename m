Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772EE606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTKPBJDR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B5CA10E4C6;
	Mon,  7 Dec 2026 03:01:05 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E294810E493
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:00:55 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b0d126f631so21985977b3.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796612455; x=1797217255; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rh2/KaBXKd1WWVlQFM7lt/FsPVjRGvgE9Jyy/Af6nN8=;
 b=lTKPBJDRl6z2rG+eqLaRiBBzXpXIGmVBdiFSS+zbaJSGW14sUZl2Sgb/DIUb7IjGPK
 WQofehWnsbjMTs3Mhd4sPpU0eirQj+tBvUkqHBKjjDSsIyHHPK6QrIzlpsqHW85V8OrT
 y6a2plWHXJftm37jWzEppsQMhXuKpwvuzeRHGIO88kPKr6iPKJJ6HO4JURJmtfigaoZi
 U/hDBfxXD0052R1tkjoS50BAgUX+6KYsY2CjljMKj50WdxywYfOJBYRn+tzV4k0NeNJ5
 nYmpfau4sgOIQ+wwxCTgI+NKibbFGgtONj3C2Z3kQBzc3+zntSP8uSS2AfT3+9CYFLhV
 A5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796612455; x=1797217255;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rh2/KaBXKd1WWVlQFM7lt/FsPVjRGvgE9Jyy/Af6nN8=;
 b=vs4326e3gOmogB0FZadgAfOrE+9wF9Z65pU37F8VNCILHtY7pdnPUGarjM85DpaoGC
 Ji/+739uMy6PCIkFm6DWerFcA91rQ/xJHZTkpqjL+6FLcQKKlkYSRlFfBrHWQz9OALXI
 9mZGVk4TL8Un2nyu98gHKELUWDDvh0T75nQ3jcWZlJVC25SiDBxPQAtzCvX+wajCIbM1
 8fN1nf743kepsvqoAK6HLM2ADr0gRNqO/ziqBp++eKN3eOzm8aqe8DZOaX+TPdkrE59y
 BcHutCe4W0OecWgOzgOz0hYVgl/rtwOEn2PltXNMqTuudu3cjEY3r7AuqziUb/iEmxCu
 R96g==
X-Gm-Message-State: AB4q+uHCqLxZ8GFYwzizVUcNrxVrKRhuSt/7YM0prsz6sQvdf+LUSw1I
 BoemDhKP5nlfHQUqS9vtd1hEwc7dX5hv4r7lsK5wJjIS6yUxov8tJGpa
X-Gm-Gg: AZFdTZcWzbfUyqoY+cD8brXoTa/1dBFsz8HFQFN7fPyBksWvwNFLNwyKadBmBka8oBk
 k6ZRGSjvmar8nD3JysA04b1YicfiEIQEsEl0b6Nua9pWNo5Ys2wvX0msf5jqdleT/RSTIKZVuv+
 aJc5DH+EVLkSRSonNLTrXI1UcCnjZonnbBLi/qv+3DmriGWkGXRe1fMkwypvZ7/SOk9mEmDb6va
 6LqZ/rmlObkZ61TPnEMvBKclECpNL4rrQX71HSLQUce9V/l6hzONjHDBmcxcU88adTUzecnbNhy
 3b7Sk1H/zpQmwnzoNYUWFwU3Fe3q8Vs25QhXEYr1idVgEMaSBHU5kySQgWfvfG0no3JBdoi03Ro
 5vCEvXOVfCWY/u+D4EhBk5m/cETmeWS+rchK9weAox9dqBBoxm9+rs/6wyiUKlgGPyTonGeJJrT
 54eg1LpKGEzScWS6S71iHS2H9+NcHEZQhxOfX0TrWCRmL2xaY88mv8vas5NiSmQLyaA9i+R41c2
 T+A0beRElXx8vsBQyVqVfe5I0PJlAvQNVZTBlZjbK3FcmjExeCar0huHBxU0zyEkDl5gtmcQy2D
 JjsdyiGTR4atuppeEPqUhwFNPrAU9MH6l0/fr1rJF01JoOmlsCA5DcGCv3iqRHElOP+aYWCYV8J
 IkjtbOvTyxrhEubNsw7BHes7Yqe7WQLMXcxOYlkYkTw==
X-Received: by 2002:a05:690c:592:b0:8b4:d9d2:df93 with SMTP id
 00721157ae682-8b660677c30mr47805207b3.24.1796612454680; 
 Sun, 06 Dec 2026 19:00:54 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660d85f8esm40883927b3.27.2026.12.06.19.00.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 19:00:53 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 06 Dec 2026 22:00:51 -0500
Subject: [PATCH 1/2] drm/nouveau/tmr: derive the NV04-NV36 PTIMER rate from
 NVCLK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-nouveau-nv04-ptimer-v1-1-15ec82782c51@gmail.com>
References: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
In-Reply-To: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3613; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1/G8veSBqf9QXygu2zXZPzaxfJUptxWNMp8zuluc01Q=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJPEki5unL1Zruig+Fydl6r+W1j1s43vJwdbMC16H
 CMhMXdpx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzDP5mR4fJtS/Mkb2
 a5lqUq90LXxOpKskxd2LhEbcrDCa2npvxTfs/IsErHj19Ha4KJDPPKeYkVEh4fU92TNmqfz9v6v
 12FMbScEQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

Before NV41, PTIMER is clocked by NVCLK. Commit 591b06d73bb8
("drm/nouveau/tmr: calibrate for ns timestamps on init") programmed
NUMERATOR/DENOMINATOR from it, but commit 5a5c7432bbbd
("drm/nouveau/timer: port to subdev interfaces") disabled that path,
and since then nv04_timer_init() has kept whatever the firmware set. A
PC VBIOS sets them up, but Apple's Open Firmware leaves both at 1, so
on PowerPC Macs PTIMER advances 32 ns per NVCLK cycle instead of per
32 ns.

On an iMac G4 with an NV34 (27 MHz crystal, NVPLL 0x00013a03, so NVCLK
is 261 MHz) the GPU timestamps run about 8.35 times too fast, which
breaks GL_TIMESTAMP and timer queries.

Decode NVCLK the way the old code did through nouveau_hw_get_clock():
the NVPLL coefficients, including the second VCO stage on NV30/NV35
(same register) and NV31/NV36 (0x680570), times the reference clock
from the BIOS PLL limits table. nvkm cannot call into dispnv04, and the
NV04 clk subdev has no read-back, so the decoding is duplicated here.
Keep the firmware values if the PLL cannot be decoded. On PCs this
replaces the VBIOS-programmed ratio with one computed from the same
clock.

On the iMac G4 this programs 1044/125, and PTIMER then agrees with an
NTP server to within 3 ppm over five minutes. Only the single-stage
path was tested; the two-stage decoding follows nouveau_hw_decode_pll().

NV40 has the same problem, but its NVPLL is at 0x4000 and is left for
a separate change.

Fixes: 5a5c7432bbbd ("drm/nouveau/timer: port to subdev interfaces")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 46 +++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
index 0058e856b378..f42d7abf6ad9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
@@ -24,6 +24,9 @@
 #include "priv.h"
 #include "regsnv04.h"
 
+#include <subdev/bios.h>
+#include <subdev/bios/pll.h>
+
 void
 nv04_timer_time(struct nvkm_timer *tmr, u64 time)
 {
@@ -87,12 +90,53 @@ nv04_timer_intr(struct nvkm_timer *tmr)
 	}
 }
 
+/* Return NVCLK in kHz, decoded from the NVPLL coefficients, or 0. */
+static u32
+nv04_timer_nvclk(struct nvkm_device *device)
+{
+	u32 pll1 = nvkm_rd32(device, 0x680500);
+	u32 N1 = (pll1 >> 8) & 0xff, M1 = pll1 & 0xff;
+	u32 N2 = 1, M2 = 1;
+	u32 log2P = (pll1 >> 16) & 0x7;
+	struct nvbios_pll info;
+
+	if (nvbios_pll_parse(device->bios, 0x680500, &info))
+		info.refclk = device->crystal;
+
+	switch (device->chipset) {
+	case 0x30:
+	case 0x35:
+		/* The second stage's coefficients are in the same register. */
+		M1 &= 0xf;
+		if (pll1 & 0x00000080) {
+			M2 = (pll1 >> 4) & 0x7;
+			N2 = ((pll1 >> 21) & 0x18) | ((pll1 >> 19) & 0x7);
+		}
+		break;
+	case 0x31:
+	case 0x36: {
+		u32 pll2 = nvkm_rd32(device, 0x680570);
+
+		if (pll2 & 0x80000000) {
+			N2 = (pll2 >> 8) & 0xff;
+			M2 = pll2 & 0xff;
+		}
+		break;
+	}
+	}
+
+	if (!M1 || !M2)
+		return 0;
+
+	return info.refclk * N1 * N2 / (M1 * M2) >> log2P;
+}
+
 static void
 nv04_timer_init(struct nvkm_timer *tmr)
 {
 	struct nvkm_subdev *subdev = &tmr->subdev;
 	struct nvkm_device *device = subdev->device;
-	u32 f = 0; /*XXX: nvclk */
+	u32 f = nv04_timer_nvclk(device); /* PTIMER runs from NVCLK before NV41 */
 	u32 n, d;
 
 	/* aim for 31.25MHz, which gives us nanosecond timestamps */

-- 
2.56.1

