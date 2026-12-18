Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A5E606A33D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bULobCy6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDAF71134C0;
	Fri, 18 Dec 2026 08:44:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B645113393
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2506240417;
 Fri, 18 Dec 2026 08:43:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA861F000D9;
 Fri, 18 Dec 2026 08:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583423;
 bh=Q/zkqa6mE186i6wqRWQ8CCh7X39VboXYHA0NZcFLMJ4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=bULobCy6Auii/WovLFv3o5yPrv7XN6Era2QmWK9CRQJUmseD15E1H7q5Ky7akIpmm
 BAmSKb8lu2Z7UV41Jaoh2Qv01gBCWruQwIpr3g33wZ0KlYnXsK8NL26eM3JzfxYKJo
 CLgO8qGxmsWawnLj9lZL5fNT/t+H6QbyI+XZ3SiTWiDwKgw3FJAQtjtU8TJnhowhYo
 9i51sIjv4/M4zJdMPzr8w3DWprETK49IibgPwzJTC9x8451GZ3hiulioFyVN/RBnxP
 P1XCPoAw/VcUlFH9dLePctWoBfNGddx3s0pB+hqrmX3037RlKw8vbe5MAxUx+TXPOP
 1rGQ65915lEuw==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 09:42:11 +0100
Subject: [PATCH DO NOT MERGE v12 28/29] fixup! drm/tidss: dispc: Add
 hardware state readout helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-drm-state-readout-v12-28-fa96143f4e5b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2240; i=mripard@kernel.org;
 h=from:subject:message-id; bh=kmkSngoOK97sN1eN1JPm6pkB5SQJACD7jXsX8VsNsRg=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkqHx/5WclwzNU04Z1W/b7khWSO9/1tHYnRHlcaA1NDS
 wLulp/umMrCIMzJICumyPJEJuz08vbFVQ72K3/AzGFlAhnCwMUpABOR4WOs4bDZ9UHxg8Hr6e5i
 23o63xzb+lXr+545k8+9su12PrDL7saDNQa6wf8KFWz/rw38qSr8jLFh1nLFHw7rpv9RVMlcFn5
 13UfJd9a/IxpWTuY08/Pd8HZRcyPzpfdWhTMn/3MQ1Is7wX4cAA==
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

The state readout of the OLDI transmitters needs to know how the
firmware configured them, but the dispc helpers only allow to program
the OLDI configuration register of a video port with
tidss_configure_oldi() and to clear it with tidss_disable_oldi().

Add tidss_get_oldi_config() to read that register back.

This is only needed by the OLDI state readout, which hasn't been tested
yet, and should be folded into the dispc readout helpers if that one
gets merged.

Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/tidss/tidss_dispc.c | 5 +++++
 drivers/gpu/drm/tidss/tidss_dispc.h | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/tidss_dispc.c
index da580537a3f5..17c742049353 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc.c
+++ b/drivers/gpu/drm/tidss/tidss_dispc.c
@@ -495,10 +495,15 @@ int tidss_configure_oldi(struct tidss_device *tidss, u32 hw_videoport,
 void tidss_disable_oldi(struct tidss_device *tidss, u32 hw_videoport)
 {
 	dispc_vp_write(tidss->dispc, hw_videoport, DISPC_VP_DSS_OLDI_CFG, 0);
 }
 
+u32 tidss_get_oldi_config(struct tidss_device *tidss, u32 hw_videoport)
+{
+	return dispc_vp_read(tidss->dispc, hw_videoport, DISPC_VP_DSS_OLDI_CFG);
+}
+
 /*
  * TRM gives bitfields as start:end, where start is the higher bit
  * number. For example 7:0
  */
 
diff --git a/drivers/gpu/drm/tidss/tidss_dispc.h b/drivers/gpu/drm/tidss/tidss_dispc.h
index a78e8109d300..4303d5b8dd15 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc.h
+++ b/drivers/gpu/drm/tidss/tidss_dispc.h
@@ -100,10 +100,11 @@ extern const struct dispc_features dispc_am65x_feats;
 extern const struct dispc_features dispc_j721e_feats;
 
 int tidss_configure_oldi(struct tidss_device *tidss, u32 hw_videoport,
 			 u32 oldi_cfg);
 void tidss_disable_oldi(struct tidss_device *tidss, u32 hw_videoport);
+u32 tidss_get_oldi_config(struct tidss_device *tidss, u32 hw_videoport);
 unsigned int dispc_pclk_diff(unsigned long rate, unsigned long real_rate);
 
 void dispc_set_irqenable(struct dispc_device *dispc, dispc_irq_t mask);
 dispc_irq_t dispc_read_and_clear_irqstatus(struct dispc_device *dispc);
 

-- 
2.56.1

