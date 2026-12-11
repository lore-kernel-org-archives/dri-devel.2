Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E3606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0PpEscA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEE4D10EADB;
	Sat, 12 Dec 2026 09:32:09 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 120F01133DC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:30:09 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-491971ac844so699271f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796995807; x=1797600607; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lHPsbO4XmFXcVhTcAPbvKuXACoTwFjA3KeGsAbTVIl4=;
 b=m0PpEscAEf0/IoFUYQt3X4LK1FOGYUEFxC9mBz24jqWkd0rYhPiY7VGdrjYOrgGUU9
 WDfYc7LR/j49ag6maNOR0MRWg3ANR4Vq9rsNe6V+xd0I3pdKbU52fCbn9M/6rVDaigQi
 0GOQts353ruumWNwOLyE4pLNKqRmyNTBf73OIPfdIKEub4VdKPPKCCcwfiVOg51uIkcG
 9I9MvG7iSCoch7k8cke+fVDADQ+p48rvy5J737yrPcmLC5qB1Xbw0Z/oyzzVw9OhEBf5
 hiEmfGoH1EsDWapwnxksl2ynmGCZJBjENNW9C08OkzH24CLdywRH06GVVf4svBdEC3q0
 ZnOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995807; x=1797600607;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lHPsbO4XmFXcVhTcAPbvKuXACoTwFjA3KeGsAbTVIl4=;
 b=WB/MFUQnrDg2dbJD9UQaqNdxSQpdgtCNCH2mJRnwNT14nm0HS8+/5vejST836tc5uN
 sMreTixH628lICJjeGM5GM9hrLiOild/17I9vM/tUVw5P8fA0oOqGQbmEM+aqZiVoqXJ
 EDlRo2OtiNK5BrK7jXsKrk5hGAt7IWJrLn9ksAgDeG4r7cyj0USvKMYzHjDq5XdxN83z
 UuUJHx48ZbACqJdUz7hJ1fWdbznO2XojCzie2INjT5BmtnRwHtSFCazD34B4Yw0vHIpM
 xGa1q3qZVEyWL2l1R55l0llk/9h+xWAN3wkVa+9vmr2jEZ6iV1ES1nKboW6XfvaIdflO
 MQbw==
X-Forwarded-Encrypted: i=1;
 AL+hErF9nEQxslsR35/VwFs7zV0kKXmJP3h1wpHvwT8T73F5xINOrJcW3DEa66b9HZZv+yhA8UG2zjMTjCg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqUsQpoUGRyTItZagxaAG8I+FtVU+6j2pVXVG2W0N/KnZtIQCp
 C/1/Mi6tQP0RYEKidZV4VPiavLmcLqrCkuITYyRM+pLp+grZmjOEl3pD
X-Gm-Gg: AZFdTZceoAlW1aJVA83sBUDegFn9U451wkSDA0cwPJ7HHhFjAID4s9Zg848c6puedEZ
 IFn+MNays8OxJp7co5ZgVu5/5Un33oKIZePTntLsPNo1fAxvGtUaZi7kOMefgpTremHrwAIv6GU
 QftiVk3nGC/S4WMJtH6FLlsUYcNLKwUffTo2YVWXiWfTse0RnoR1ciQgTRmYhyYQrzTKONRlcOk
 LDiPrXNBUSyUU4UlO9oMzccgopeEnXtCe9FD1f4u7RIsL5dS2U7MxH1R+8GvoTwe4ncuDAqYqwT
 dbh6IV5texODNbovCHj5JmnPtvXuMG0cEp9WZFFFFE43szbDiTvfPsbzC51pO4BDNebR3Upl5rd
 Cg+749sn3zQybWruPrAvTpJn9/oKKtLgE55Tjx+D56+N2QrxbAy/t2yBc4d64fj7NK0OZeqE4qg
 jQMuwN5jv7U1J3hix408Ujv51WO9nh8IN9aBnOnwSZiTcJ3apqesHTo3OCy/tGZaIcT3VKUcbJ1
 p5bUQ1lJXky574rYq6aby4QjOx5w2LZCPnkH38YBGRtg2A8HVwSz4fwjBDOE4tfQf/wPgi4CNwp
 jePNZPGL3BVLHrnNs3n6M1kdY4siXPcj6ghxdWKU7O9sIYUQwdRvNQEY1K4=
X-Received: by 2002:a05:6000:607:b0:4a6:ed6f:7a6d with SMTP id
 ffacd0b85a97d-4e33e3b679emr4657828f8f.28.1796995807080; 
 Fri, 11 Dec 2026 05:30:07 -0800 (PST)
Received: from macbook-m1-fed.lan ([159.147.128.1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b1d99sm5677940f8f.11.2026.12.11.05.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:30:06 -0800 (PST)
From: =?UTF-8?q?Manuel=20Jes=C3=BAs=20Romero=20Mateos?= <manu4.2012@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org,
 =?UTF-8?q?Manuel=20Jes=C3=BAs=20Romero=20Mateos?= <manu4.2012@gmail.com>
Subject: [PATCH] drm/tegra: Use the imported dma-buf's reservation object
Date: Fri, 11 Dec 2026 14:29:39 +0100
Message-ID: <20261211132939.190237-1-manu4.2012@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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

tegra_bo_import() creates the GEM object with drm_gem_object_init(),
which gives it a private reservation object, and never replaces it.
drm_gem_prime_import_dev() does replace it for the drivers that go
through it (obj->resv = dma_buf->resv), but Tegra DRM has its own import
path and skips that step.

The private reservation object of an imported buffer is always empty, so
the fences that the exporting device attaches to the dma-buf are
invisible to the plane: tegra_plane_prepare_fb() calls
drm_gem_plane_helper_prepare_fb(), which asks obj->resv for the write
fences, finds none, and the atomic commit does not wait for anything.
The flip is applied at the next vblank even if the exporter is still
writing the buffer.

This shows up when a buffer rendered by another DRM device is scanned
out by Tegra DRM, as on Tegra X1, where nouveau (GM20B) renders and
tegra-drm drives the display. With a Wayland compositor (labwc/wlroots
on Mesa NVK + zink) rendering a linear XRGB8888 buffer on nouveau, a
band of tearing is visible whenever the compositor's GPU job takes
longer than the time left before the vblank.

Tracing dma_fence, drm_vblank and gpu_scheduler events for 4 seconds on
a 60 Hz panel, with nouveau adding its job fences with
DMA_RESV_USAGE_WRITE (as upstream does), and the compositor's job
(about 10 ms of GPU time) depending on a client's job:

                      flips applied before     dma_fence_wait_start
                      their GPU job ended      events
  without this patch  66 of 77 (85%)           0
  with this patch      0 of 77 (0%)            79

Without the patch the flips were up to 33 ms early. With it, every flip
waits for the compositor's job and the tearing is gone.

Sharing the dma-buf's reservation object is safe: bo->dma_buf holds a
reference to the dma-buf for as long as the GEM object lives, and
drm_gem_object_release() only finalizes the embedded reservation object.

Fixes: 2e8d8749f6f9 ("drm/tegra: Support DMA API for display controllers")
Signed-off-by: Manuel Jesús Romero Mateos <manu4.2012@gmail.com>
---
Notes for the maintainers (not part of the commit message):

 - Tested on a Nintendo Switch Lite (Tegra X1, T210B01) with a v7.4-rc6
   based tree (Linux-NX) that carries the board's device tree and the
   nouveau support for the Tegra GPU. The patch only touches tegra-drm
   and does not depend on those; I have not tried other Tegra SoCs.

 - The fence-wait counts above come from the dma_fence_wait_start
   tracepoint; the early flips come from matching each
   drm_vblank_event_delivered with the gpu_scheduler job of the
   compositor that was queued before it.

 - I looked for other users of the reservation object of an imported
   object in drivers/gpu/drm/tegra and found none that this would
   change: the only other match of "resv" there is
   iommu_get_resv_regions() in drm.c, which is unrelated.

 drivers/gpu/drm/tegra/gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index e6aa6dae4ec8..563d4e9ca615 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -495,6 +495,9 @@ static struct tegra_bo *tegra_bo_import(struct drm_device *drm,
 	get_dma_buf(buf);
 	bo->dma_buf = buf;
 
+	/* Share the exporter's fences, or plane fences never see its GPU jobs. */
+	bo->gem.resv = buf->resv;
+
 	return bo;
 
 detach:
-- 
2.56.1

