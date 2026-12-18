Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39A6606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3qokQNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 260F3112ABB;
	Fri, 18 Dec 2026 08:34:27 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CAD011294B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:23:11 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55eaf398dd6so12935651cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797582190; x=1798186990; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=02myziHWcoOaDA5wBK6/2mviVG9jThIy8QyXvgxzwZE=;
 b=T3qokQNr2U+yFxiRNccQsjYlJRqDgyPhgTx10y7Ck0nt+ewjDiptblv7HEJgGvbC4o
 ZwSB5amXltVk5Zqxe05UNNqlENguDV63FPDGhM33jC5OPnPYY06BrxKm8iKEnKjRlKVc
 A56C01lZiZ2V9SsZSKybtMhG6ZmxF8xEUhaxcXV10OzcK9TqRPWB9AtBB9PXK6naAAaj
 0JVA0SnGi+8zUUmAG+VqG4P+DY4PYdCk4UvtlLY5go2LlnEyMczvGcmSFiR0iJB11sKT
 U0W9D2yUYkupM3m9XDG5F3ufZDx2kUop5tDkfJ3VhJ/5COMP6nwia0cmuxu/VNWkj9mo
 bKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797582190; x=1798186990;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=02myziHWcoOaDA5wBK6/2mviVG9jThIy8QyXvgxzwZE=;
 b=k5Tjg5NJJ8Asdf7maHTWW0TXHqHHUb0HDDyGtIQBdVemCcjTNNDPiSakcLkibW+qev
 ee/MT5+RMo7haiFC7MNC8NMXFRh6Gm6JYIEDWI7J5H2CABy0zkKrAcANSbyU6oTFOImB
 kD1725ih+ifByTTSmFTqy7l3mqn8bW9Sz0eJ/43HA7aLo3oWLIDolSxqvChZTQy6toFq
 AZAyi3xk99EQiDKB/E1al5x0heLj3TCTwJrQZ3N9T7wWDbaa5TogxLNsU+yZIWr59TK3
 u1UI4n2PpMqXJe1jFX4SWsZ/hxEjzID5JjtCgTap6Za0BNQMqQNUIwIYU7CV02Hv08dz
 Esxg==
X-Gm-Message-State: AB4q+uEJehsofq0pZSPwpmW4nP3+eQniDUD5gcPl7cXvxb79yi6D5d6J
 xSOgoGK8uqmjga/JS3flxb44TraYCdxHbZc5u3NEZARiCW6PNsDSLFzx
X-Gm-Gg: AZFdTZeOkDHfbeIBpI3aEBuR4wkzj8LohtPvmz6HZx+9z7Ywwf0gBeJc1IS4/+tG3eA
 whCyJ5KyMWQ+m6quKGzWHkmEwT1k47fcCR/VcSWgXlogibjku9mQ+6mMz7yCCDgashgApITOITs
 gVs/SkV1RC0/lm8xtwhrckutW0AxH4SGXrN/JlncwzggGgvxRFeLJfAYss/Cziawg7L7brEC/6Q
 tniED1ld81UVXVxZ+hX+F6gVrCsymatH9IPdfUf9mMTqc5iNprcczkLCNJYJMNvHsKf3/ANeshC
 5NSQgIfFW+IaCgj9fwVfwURyRsQkSHJY0p5PLVIH/FWyunAunDrlO8YdMiQvpwUv98fvAWNf7sl
 aDU+TBUeM1tY1UyjPF9OjPRJAj2aLg9nNyyEBRH5fKdtxWgw3LvTpl3wU4iBQBDjpO3VEnRMEoL
 PWGW9z4sDpmYATVzppxQI36e0WfbQ00oMPBa58MNcFQ4AgiOSIS7XzFsGNAwQIypegA7yMrBsSn
 uvPE7Jhi5VUvV5mEVFenwy0eUjKfGbDBgjYan1H/sb9Ai5Q5T+oaBYN4wbjC2lYJoTWKtTYcvS5
 KqFfvoibAe1dR4DDsRZrxg+AwtIwXTrBKN9iLWK634vRgvD8F/xlfVppHdY91wprgTqk3quKmPR
 xk9bN93f3/G0qIVprYJGAL9NR/s1M/iDmuC1ah3KJRkKS4NRk63afwynh4IhIBkRGwjGIv+XKoq
 ZkFj/0oQ==
X-Received: by 2002:a05:622a:342:b0:534:e675:4712 with SMTP id
 d75a77b69052e-56050af01e0mr81396521cf.52.1797582189746; 
 Fri, 18 Dec 2026 00:23:09 -0800 (PST)
Received: from PuterVIIII.. ([2607:fb91:2679:c0a0:9e1b:a4a9:912f:6c11])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09d06bsm65434561cf.15.2026.12.18.00.23.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 00:23:09 -0800 (PST)
From: "zelon88 (HonestRepair Software)" <zelon88@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: [RFC PATCH] drm/nouveau/kms/nv50-: leave the output LUT off for an
 identity ramp
Date: Fri, 18 Dec 2026 03:22:19 -0500
Message-ID: <20261218082219.85184-1-zelon88@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a GK104 (GeForce GTX 670) driving three monitors, two of them keep
switching to washed-out colours: blacks turn blue-grey and dark
gradients get a purple ring.  The third monitor never does.  Screenshots,
X's gamma ramps and the GAMMA_LUT blobs are all correct; only the picture
the head scans out is wrong.

nv50_head_atomic_check_lut() runs whenever colour management changes or
the head's window state changes, the cursor entering or leaving the head
included, and each run loads the gamma ramp into the other of the head's
two output LUT buffers.  On the two affected heads, one of the two
buffers shows wrong colours although both hold the same identity ramp:

 - with the pointer parked away from both monitors, each run of
   "xrandr --output HDMI-1-1 --brightness 1 --output DVI-D-1-1
   --brightness 1", which loads the same identity ramp every time,
   flips which of the two monitors shows the wrong colours;
 - moving the pointer onto or off an affected monitor does the same.

Why one buffer shows wrong colours is not known.  Both are allocated and
written the same way, and neither allocation is split in VRAM.

An identity ramp changes nothing, so neither buffer needs to be read.
On heads that can scan out without an output LUT (no olut_identity),
leave the LUT off when every entry of the ramp is within one 8-bit step
(0x101) of the identity line.  The check runs after the size check, so
a ramp of unsupported size is still rejected.  The tolerance is needed
for X: it builds its 1024-entry ramp from a 256-entry colormap, so its
identity ramp is a staircase up to 213 (0.83 of an 8-bit step) off the
line.  amdgpu_dm treats a linear LUT as a bypass in the same way
(__is_lut_linear()), within +/-1, which X's ramp does not meet.

Any other ramp is loaded as before, so the wrong colours can still show
while, for example, a night-light tool sets a non-identity ramp: this
works around the problem rather than fixing its cause.

The problem was traced, and this patch and message drafted, with the
help of an AI coding assistant (Claude Opus 5.5); details below the ---.

Closes: https://gitlab.freedesktop.org/drm/nouveau/-/issues/531
Signed-off-by: zelon88 (HonestRepair Software) <zelon88@gmail.com>
---
RFC because the cause is unknown and this only works around it.  Hints
on why one of a head's two LUT buffers would show wrong colours, or on
how to read back what the head actually fetches, are welcome; I can run
tests on this machine.

Hardware: Gigabyte GeForce GTX 670 (GK104, 10de:1189, VBIOS
80.04.31.00.58) with three monitors: Dell U2211H on DVI-I (never
affected), Dell P2213 on HDMI through an HDMI-to-DVI cable (affected)
and Dell 1908FP on DVI-D (affected).  X.Org 21.1.12 runs modesetting on
the GTX 670 as a reverse-PRIME output sink for a GTX 1660 Ti on NVIDIA's
proprietary driver.

Testing: this change, applied to Ubuntu's 6.8.0-155 kernel (whose
nv50_head_atomic_check_lut() is the same as in v7.4-rc7), stops the
wrong colours on both affected monitors: neither the xrandr runs above
nor moving the pointer brings them back.  On v7.4-rc7 it is build-tested
only (x86_64 defconfig with nouveau as a module, W=1 and KCFLAGS=-W, no
new warnings), and checkpatch.pl --strict is clean.  I can't boot a
newer kernel on this machine, because the NVIDIA driver the other GPU
needs doesn't build for it.  Not done: sparse, other architectures,
other GPUs.

No Fixes: tag, as the commit that introduced the problem is not known.

AI assistance (Documentation/process/generated-content.rst): I worked
with Claude Opus 5.5 (Anthropic) in Claude Code over several sessions.
I reported the symptom, filmed it, noticed that a brightness tool moved
the wrong colours, and ran every test on my machine.  Claude read the
nouveau source and my logs, traced the problem to the LUT buffer flip,
wrote the code and this message, and build-tested it on v7.4-rc7.  I
have reviewed the patch and tested it as described above.

 drivers/gpu/drm/nouveau/dispnv50/head.c | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0..8611cdfbf 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -30,6 +30,8 @@
 #include <nvif/event.h>
 #include <nvif/cl0046.h>
 
+#include <linux/math.h>
+
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_edid.h>
@@ -221,6 +223,33 @@ nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 	asyh->set.view = true;
 }
 
+/*
+ * Whether every entry of a gamma ramp is within one 8-bit step of the
+ * identity line.  X builds its ramp from a 256-entry colormap, so even its
+ * identity ramp reaches us as a staircase, up to 0.83 of a step off.
+ */
+static bool
+nv50_head_lut_is_identity(const struct drm_property_blob *blob)
+{
+	const struct drm_color_lut *lut = blob->data;
+	int size = drm_color_lut_size(blob);
+	int i;
+
+	if (size < 2)
+		return false;
+
+	for (i = 0; i < size; i++) {
+		int want = DIV_ROUND_CLOSEST(i * 0xffff, size - 1);
+
+		if (abs(lut[i].red - want) > 0x101 ||
+		    abs(lut[i].green - want) > 0x101 ||
+		    abs(lut[i].blue - want) > 0x101)
+			return false;
+	}
+
+	return true;
+}
+
 static int
 nv50_head_atomic_check_lut(struct nv50_head *head,
 			   struct nv50_head_atom *asyh)
@@ -273,6 +302,18 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 			  size, crtc->base.id, crtc->name);
 		return -EINVAL;
 	}
+
+	/*
+	 * An identity ramp changes nothing: where the head can scan out
+	 * without an output LUT, leave it off rather than load the ramp into
+	 * the next of the head's two LUT buffers.
+	 */
+	if (olut && !head->func->olut_identity &&
+	    nv50_head_lut_is_identity(olut)) {
+		asyh->olut.handle = 0;
+		return 0;
+	}
+
 	asyh->olut.handle = disp->core->chan.vram.handle;
 	asyh->olut.buffer = !asyh->olut.buffer;
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

