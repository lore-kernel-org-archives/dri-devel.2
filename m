Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD106606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAncMDMa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF41910E464;
	Sun, 20 Dec 2026 11:04:08 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B3DA10E176
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:33 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso3091498a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797630692; x=1798235492; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
 b=QAncMDMamb0iFo79rkLgHubjS6uVJ5ThTvMz3C9WQMEj1bPmf8Ggru23/lwCWa3RNH
 ZspscUXwnTJsYwU++UEJdMSeQtRNONETXtnXRcpUQ3BHnfkkJaRXmmWb/jzhZNcYG8Vk
 Z+Ffw2txfUR/7TprLqvjPI2nHLjoJ+hbS0Otp5SgTJFcCNa9aIjvUvfwg3Tl0bG9w0cJ
 Mxd2J0ifIKc+pePn1TuEXjKkqdW4S3nThoYdyf544/8GxFmQ6XuUfv+3/B8WrYdMFY0w
 jl0JQA2c/8VBm2i49FN+JPATrMYxCA3HIgjtFI9HcHGDI8JPC56skQjNusXCjZHTGBlt
 I58Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630692; x=1798235492;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
 b=z2e8QyUg8aSbPSdTBfcxAgBiPxla8j9+mkVv7EsjOxvqMmj+6bYbHz68OWiNqtBTa4
 8J6mPfWCdbY+6W1yGWagR+FpnYfu82tK61zPMAvh3UQAhjUppFFW2vV9oZ/YPA9gM2yX
 kcas6iAm6yhODOIQgVSg22Sbt7hFXZ0e5vJR67BllEeWzvD4mhEjp0w5ldo53+yh2WkC
 qZeJK/aNN+v68YW95oK6asIybLHufKCO8QohFG0ZVofwcsO6YrUWXfCrLzQ6AIR7J/1W
 hAZwERda8ME/8Z1OoZ7M1r1MNUFfb9AXmMjrnPOVrXUtgQ3z799U+E0AqGTeiGtvPvn2
 xn5A==
X-Forwarded-Encrypted: i=1;
 AL+hErHNIx1xOTt2aoOwY3K+nqGOwZsdFuQkITgX/XuahEwqPzdQ1wc2b3gwIrT9MTDcVYZtKdr1fFeGLYg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0iExp98+j9uAiW7wxECJVCNVy+wVfVv3gmCtLkCoWTgb1bx6Z
 0KFPLkRhitxPCaohMbj4LQkVzZEOT/sl2cJAjaoWi89c4Fr0Gbeafars
X-Gm-Gg: AZFdTZclqkRVGnbmx6I94YWiuucYRi+Jc3/aClSON4lMkVpG9mNSIuVDhcJQb64XfH3
 hX+UF+JYE0F/V1205LpEHgp9IK4MOeVwfKUTKTXR4XEFs2dwH54LiVmfZNmPRnyIOVhr4fz6WQO
 vMHBPfMoc1O3ptjkBF6YG/31KkOPnGaCLc1Qivhzb2qbf+YOB+a6CKqBh/kcnqfCF5O5cpzw4RH
 zaFoCIQlxxUoetriLWWyVBEfHnF00cXTg1oheYmEPeDwWc8mCfjloaIN3FiKpwF2gpuDmVqGbMi
 DVtTviVJRO4GrHJDJdKtMBwrdy+ZoLCD5H0YaD5SB1OmeLEpwa/5isVCkbUF9NX7mw4SoAwWV8q
 880o6x2cNM7cS4qXMaVan3iM+4zKolm4luKhKZe0xVOxIO2EDH8cOtf2B0GB53uBpnWZjWonkJV
 EPlTOVIc1zCp8OVhCsE95WXyfd96rZSvhWUnS7bIeBrNvd+1p3UkbEFbbQ8k7kUj9VQhx1Dmpcq
 S3Zxw3/9V3irakDZjQe/d6dXToJmpgRPZYTCEdqHlmOQUeEV5297L2AUeN65Bkus83rh2xZZFXe
 VEQ7lpBAg0gDHWoeYGI8untiqfBLncSLO2c1WIM1X+B0ylGGzpXJ0aYiKXu806rJMoRFcE3bVVJ
 8EQa6iwsVGajfN8jLiqXAHxI6a7cS4pVLEmROcfTQ8w6f1CC1iJEd0EEQfQLZVd9dDl069kuhOI
 gLFyQesBivXu8ck1ahUkGMln+jfx+zyU9ILw==
X-Received: by 2002:a05:6402:915:b0:6c8:2588:5e72 with SMTP id
 4fb4d7f45d1cf-6cb35f32801mr4363620a12.29.1797630691965; 
 Fri, 18 Dec 2026 13:51:31 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:51:30 -0800 (PST)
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
 Jan van der Lugt <janlugt@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 1/4] drm/nouveau: sync channel semaphore before CPU reads on
 Tegra
Date: Fri, 18 Dec 2026 22:50:24 +0100
Message-ID: <20261218215027.21486-2-janlugt@gmail.com>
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

Since commit 862450a85b85 ("drm/nouveau/gf100-: track chan progress with
non-WFI semaphore release"), nouveau tracks channel progress through a
per-channel semaphore buffer in system memory: the GPU releases a
semaphore at the end of each push buffer segment, and the CPU reads the
GPFIFO and push buffer GET pointers back from that buffer.

On Tegra the GPU is not coherent with the CPU caches, so the CPU can keep
reading a stale copy of the semaphore. Once the ring fills up, nouveau
never sees space being freed: waiting for space fails with
"nv50cal_space: -110", the job times out and the channel is killed.

Sync the semaphore buffer for the CPU before reading the GET pointers.
This is only done on SoC devices; discrete GPUs don't need it. Mapping
the buffer uncached also fixes the hang, but added around 100 ms to
every submit in testing.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK, by queueing 20000
small compute submits back to back. Without this patch the channel
hangs as described above; with it, the run completes in about 4 seconds.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: 862450a85b85 ("drm/nouveau/gf100-: track chan progress with non-WFI semaphore release")
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/chan.h b/drivers/gpu/drm/nouveau/include/nvif/chan.h
index c329a29068d5..71c694f29db3 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/chan.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/chan.h
@@ -42,6 +42,11 @@ struct nvif_chan {
 		u64 addr;
 	} sema;
 
+	/* Optional: make GPU writes to the semaphore visible to the CPU
+	 * (non-coherent SoC GPUs such as Tegra).
+	 */
+	void (*sema_sync)(struct nvif_chan *chan);
+
 	struct nvif_push push;
 
 	struct nvif_user *usermode;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..bfb9497e466e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -357,6 +357,14 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	return 0;
 }
 
+static void
+nouveau_channel_sema_sync(struct nvif_chan *nchan)
+{
+	struct nouveau_channel *chan = container_of(nchan, typeof(*chan), chan);
+
+	nouveau_bo_sync_for_cpu(chan->sema.bo);
+}
+
 static int
 nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 {
@@ -466,6 +474,9 @@ nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 			return ret;
 	}
 
+	if (chan->sema.bo && drm->client.device.info.platform == NV_DEVICE_INFO_V0_SOC)
+		chan->chan.sema_sync = nouveau_channel_sema_sync;
+
 	chan->dma.put = 0;
 	chan->dma.cur = chan->dma.put;
 	chan->dma.free = chan->dma.max - chan->dma.cur;
diff --git a/drivers/gpu/drm/nouveau/nvif/chan906f.c b/drivers/gpu/drm/nouveau/nvif/chan906f.c
index c9cfb85179b0..634b040c8fc1 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan906f.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan906f.c
@@ -53,12 +53,16 @@ nvif_chan906f_gpfifo_post(struct nvif_chan *chan, u32 gpptr, u32 pbptr)
 u32
 nvif_chan906f_gpfifo_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) >> NVIF_CHAN906F_GPPTR_SHIFT;
 }
 
 u32
 nvif_chan906f_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) & NVIF_CHAN906F_PBPTR_MASK;
 }
 
-- 
2.50.1 (Apple Git-155)

