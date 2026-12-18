Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B23606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgPyuKnQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AD7210E3DA;
	Fri, 18 Dec 2026 08:42:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68F1210E338
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:42:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E009A605D2;
 Fri, 18 Dec 2026 08:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4871F000DA;
 Fri, 18 Dec 2026 08:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583359;
 bh=3u2iq+Obems9PiVNeUZr5zhmkzNXns6aQVXIxTcwnzw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=JgPyuKnQB+SFBLPoN2LXBEr9SpRsxuiTCd3M45zIGzhs7vtg80DaHK4puXoILLUuy
 sICI0x4DlRUPQ1n3RQUmsLCfhgjyubhHJXiYYPleTTXpe9rOjVuMcuJXSFpdyzSoxV
 WdlOyz/JHxNMMSA2+xEbYURKKXunqy1fbEePwdnG8uGPPpQt7RjZAWdxvovjvlfvLX
 zA5Kd5uIvT1oFHAud7FiTQim0qcrpCtWHtAIEMkh5rUGEOIX8HdqhElWSQKwL6/T+o
 qPeYjdEQQ7dsjtjkkN8ky3LuqA1urUOSdhO+rG9ZwXSCqilL+XfHyw78dycZbV3ls/
 y74P/pVFG3ZVg==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 09:41:51 +0100
Subject: [PATCH v12 08/29] drm/mode-config: Introduce hw_reset hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-drm-state-readout-v12-8-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
In-Reply-To: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Jyri Sarha <jyri.sarha@iki.fi>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org, 
 Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5491; i=mripard@kernel.org;
 h=from:subject:message-id; bh=OhQSPuXWALnWIjrJGI2sWDXKnIo4l+KYazBBVcAz7RU=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkqH289/H+i0+zzP5835vu7v0Sun8TbHHn/UspZqw1VH
 1NXi7rldUxlYRDmZJAVU2R5IhN2enn74ioH+5U/YOawMoEMYeDiFICJzHVnbFgqE6Mf9tCRu35b
 0I2P9spOSZ8vnc6YNz1v4YeGrVxSfqUtXOu/sDDcu5Ch8nx1psuzqYwNp92n8bl+iby3x49L+kh
 uRPf/wqBFgg6JHB9E6steLZ5acWHBocs88T7J9R6TgqcYq80CAA==
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_mode_config_create_initial_state() tries to read out the current
hardware state to build the initial atomic state. If state readout is
disabled or fails, it falls back to creating pristine software state
using the objects' atomic_create_state callbacks.

However, creating pristine state without resetting the hardware leaves
the hardware and software states out of sync. drm_mode_config_reset()
handles this by resetting the hardware through the CRTC hw_reset and
encoder reset hooks while it creates the new states, but it always
resets the hardware, ignores the private objects, and has no notion of
state readout.

Introduce a new hw_reset hook in drm_mode_config_funcs that only
performs the hardware reset, without allocating any software state. Call
it in drm_mode_config_create_initial_state() after state readout fails,
right before falling back to drm_mode_config_create_state(). This
separates the hardware reset from state creation, allowing drivers that
implement state readout to share their reset logic with the fallback
path.

Reviewed-by: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/drm_mode_config.c | 13 ++++++++++---
 include/drm/drm_mode_config.h     | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 727920b63510..aedd2b58dddd 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -404,20 +404,21 @@ static int drm_mode_config_create_state(struct drm_device *dev)
  * can use this in e.g. probe to initialize their state.
  *
  * It creates the initial state in several steps. It first tries to
  * read-out the initial state from the hardware for all objects if state
  * read-out is enabled and the driver supports it. Then, if state
- * read-out isn't supported or fails, it creates a new, pristine state
+ * read-out isn't supported or fails, it resets the hardware using
+ * &drm_mode_config_funcs.hw_reset() and creates a new, pristine state
  * using the objects atomic_create_state callback.
  *
  * For historical reasons, drm_mode_config_reset() is similar, but
  * doesn't support state read-out, and will always reset the hardware.
  * It will also ignore all &drm_private_obj.
  *
  * The function holds all the modeset locks for the duration of the
- * readout and the state creation, so drivers don't need to guarantee
- * any kind of exclusivity themselves.
+ * readout, the hardware reset and the state creation, so drivers don't
+ * need to guarantee any kind of exclusivity themselves.
  *
  * Returns: 0 on success, negative error value on failure.
  */
 int drm_mode_config_create_initial_state(struct drm_device *dev)
 {
@@ -441,10 +442,16 @@ int drm_mode_config_create_initial_state(struct drm_device *dev)
 			drm_info(dev, "Successfully built atomic state from hardware state.\n");
 			goto out;
 		}
 	}
 
+	/* Reset the hardware first ... */
+	if (dev->mode_config.funcs &&
+	    dev->mode_config.funcs->hw_reset)
+		dev->mode_config.funcs->hw_reset(dev);
+
+	/* ... then allocate a new pristine state */
 	ret = drm_mode_config_create_state(dev);
 
 out:
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
 
diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
index 721e32a56521..9bf38632cff9 100644
--- a/include/drm/drm_mode_config.h
+++ b/include/drm/drm_mode_config.h
@@ -108,10 +108,47 @@ struct drm_mode_config_funcs {
 	 * should be checked in the .mode_valid() hook for each specific object.
 	 */
 	enum drm_mode_status (*mode_valid)(struct drm_device *dev,
 					   const struct drm_display_mode *mode);
 
+	/**
+	 * @hw_reset:
+	 *
+	 * Optional hook for device-specific hardware reset.
+	 *
+	 * Unlike drm_mode_config_reset(), which creates new software
+	 * state for every object and resets the hardware through the
+	 * &drm_crtc_helper_funcs.hw_reset and &drm_encoder_funcs.reset
+	 * hooks along the way, this hook only resets the hardware to a
+	 * known good state without touching the software state at all.
+	 *
+	 * This hook is called by
+	 * drm_mode_config_create_initial_state() when the hardware
+	 * state readout (atomic_sro_readout_state) is not supported
+	 * or fails. The call sequence is:
+	 *
+	 * 1. Try atomic_sro_readout_state() to read the hardware state
+	 * 2. If that fails, call hw_reset() to put the hardware in a
+	 *    known state
+	 * 3. Create pristine software state via atomic_create_state
+	 *    callbacks
+	 *
+	 * Drivers that need a hardware reset before their initial
+	 * state is created should implement this hook, whether they
+	 * implement state readout or not.
+	 *
+	 * This hook is optional. If not provided, the fallback path
+	 * will create software state without resetting the hardware
+	 * first.
+	 *
+	 * It is called with all the modeset locks held, so it must
+	 * not take any of them, nor &drm_mode_config.mutex. It is
+	 * also called before the software state is created, so it
+	 * can't rely on the state of the objects.
+	 */
+	void (*hw_reset)(struct drm_device *dev);
+
 	/**
 	 * @atomic_check:
 	 *
 	 * This is the only hook to validate an atomic modeset update. This
 	 * function must reject any modeset and state changes which the hardware

-- 
2.56.1

