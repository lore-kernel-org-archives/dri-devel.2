Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3300C606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcMgd3mI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A9161133DD;
	Fri, 18 Dec 2026 08:43:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1457112C52
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8CF48611A4;
 Fri, 18 Dec 2026 08:43:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDB91F000D9;
 Fri, 18 Dec 2026 08:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583382;
 bh=U1rqvkQVtsgsMp934/FRW6e6o9aamSAl0Apu5t7pg2w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=NcMgd3mIQQ1hfMFlJuMzr5CxmX0rA0R5IiDgqOI8BFyc5ALVVDXeVClDbyDlLV1hL
 eefZn75VD19BJ90+Ik5F4XwEk28rdLgb9qlzjrEFz4c+B4resbXXaRlo5BuIzd7dsa
 NdtBKBzDZJF/v4mwsjm9KnCqGCjLy4gEqmTPYEe8c2jSFkmLbsvAthQ0w0wTztnqjf
 csgTLxl879ynzQl4awOUQrGEdopgLmSUsQdXkprqlvtHHYhnlevbRLOKTa82k9sFEj
 HGkkMav5E2lUO8P1Nn08I3hM6EDkZcm/3nwqoF1lCHErqOyUtXtJkNjVpjomjqvjpJ
 v5ap8RL9EWhyg==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 09:41:58 +0100
Subject: [PATCH v12 15/29] drm/encoder: Create atomic_sro_get_current_crtc hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-drm-state-readout-v12-15-fa96143f4e5b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2428; i=mripard@kernel.org;
 h=from:subject:message-id; bh=47rmrgGzzwrZ/eNdnqxWD9sHBkXjtWTxWxdoQ1YDNiE=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkqH+96uJyQ28UU0uDM+e3Fx43v15hPXbtb6hi7Ymupx
 v+n77U0O6ayMAhzMsiKKbI8kQk7vbx9cZWD/cofMHNYmUCGMHBxCsBEPuxjrE/VPW505lFZ0ZHF
 N4qC/k/mlGP9ecvndd+kgzJXFs/Rz915M7Z+euTU7kPciw/OXDP12AvG+nCdAP7XYQvFzZY8qdz
 Xt8uG6YfTrVXuBw9xcX0SmtMUwb5Z709DvP7TI3t3ys8zY9+YAgA=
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

In order for drivers to implement drm_connectors
atomic_sro_readout_state hooks, they need to query the hardware and
lookup the CRTC to set drm_connector_state.crtc.

It should be easy enough for drivers that are tightly integrated from
the CRTC to the connectors, but if the driver uses bridges, there's no
coupling between the CRTC and encoder, and the bridge driver.

The only thing the bridge has access to is the encoder, but the
relationship between a CRTC and an encoder isn't a fixed mapping at the
framework level, and thus the bridge can't deduce which CRTC is feeding
its encoder.

Create a new hook for encoders to implement to return the
CRTC they are currently connected to.

Reviewed-by: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 include/drm/drm_encoder.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/include/drm/drm_encoder.h b/include/drm/drm_encoder.h
index eded7c34481a..51361c727875 100644
--- a/include/drm/drm_encoder.h
+++ b/include/drm/drm_encoder.h
@@ -87,10 +87,35 @@ struct drm_encoder_funcs {
 	 * @debugfs_init:
 	 *
 	 * Allows encoders to create encoder-specific debugfs files.
 	 */
 	void (*debugfs_init)(struct drm_encoder *encoder, struct dentry *root);
+
+	/**
+	 * @atomic_sro_get_current_crtc:
+	 *
+	 * This optional hook is called during hardware state readout
+	 * to determine which CRTC is currently driving this encoder.
+	 *
+	 * It is needed by the bridge connector readout code to
+	 * establish the CRTC-encoder-connector association from the
+	 * hardware state, since the relationship between a CRTC and
+	 * an encoder is not a fixed mapping at the framework level.
+	 *
+	 * Like the other readout hooks, implementations are expected to
+	 * return an error pointer if the hardware can't be read, or was
+	 * programmed with a configuration they don't support. The
+	 * readout is then aborted, and the initialization falls back to
+	 * the regular path.
+	 *
+	 * RETURNS:
+	 *
+	 * The CRTC currently associated with the encoder if enabled,
+	 * NULL if the encoder is disabled, or an error pointer on
+	 * failure.
+	 */
+	struct drm_crtc *(*atomic_sro_get_current_crtc)(struct drm_encoder *encoder);
 };
 
 /**
  * struct drm_encoder - central DRM encoder structure
  * @dev: parent DRM device

-- 
2.56.1

