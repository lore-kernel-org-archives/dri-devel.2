Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C82606A696
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wfz59CAI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E35AC10F8F7;
	Tue, 29 Dec 2026 20:21:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EF1910F8AD;
 Tue, 29 Dec 2026 20:21:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDC1D4468D;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798575666;
 b=1MendMlsZ6egF8mXQET3is7LQH0k3hONbwsf6V8rpxCy8GQzjVKYbpNNnjrShyZFliZV
 AATKC8RZyhGlJKYsWe2kkR3ecT7shE5JT/WrqRk9h6fqs3jMHHQNgy2nfDk5eckOrpWLz
 HICXxpRUOCQTYsmSNBl5ZutuieJqiNP6rMu2e6eopggfWTLxPP+/Jsjqnrbrw/udZ0FgW
 4duLb3GjTtoSeILeLZZeU8XFlPAZcaoCYBryEAnl6JhNB8N5souxTG9FKe57f+w5Vp8e6
 hzHnoeee0YBjp7hsTBy9/F1faOmESbnWRXnfvd6dQxcN2DYuwR5O6NkkSDu3WGLQz5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798575666;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=MWK294giFY79I1IwWceKXp5NUNRW1MrMSUXSdVDW6f8=;
 b=C/aFoLBn+Of2QBX2hEg/omh37iFRDlVjlutTifeTugEpsmA/ombQ8xDZyF0ZHsssxZWr
 x9Z/gcxgzSm8dZ7tLvsDAtDUgUD65a9STMTP6REZv526cNglMS4QSbFQ/IM+HpdbdtXdZ
 CpR4+8htUdNsEX95/kXZeeY53C10gfaVp8sHe+7ars/hAt4TRyz11RYYBZ+Q0MsLK32yv
 FT7dVQpPXLtVcLwUN5BNQVcz7JEtMV2ItD9gfY57scXvQTamUG9ITUysQhrTijPL4Lxzo
 879LpWKWrlznlTg8tFRoWX8cR3EhfJAp4v6rt3DkjUbGsGw6FM7fQPLFpJcXc0cac2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 45D961F000DA;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798575666;
 bh=MWK294giFY79I1IwWceKXp5NUNRW1MrMSUXSdVDW6f8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Wfz59CAIcvY4jHn9qnZ+z/fxhOUQxjuJjr9Lt84+Wg6pKYrtyNiHIu0Bhm4cy095I
 TzCUouoI8XfOHuIcgpqX9oG5W5z0p6lTzTQwhLlUPRNJkJQRmn3BIVTSpupjY4bJaP
 V5DzWI78xDLwxuAW2sS6MLXRSx6ZvrI/s+oB5fmei83R8Ync/8GlwKpV6o7hmwOKTn
 gW74snKr6bkIQR/E3DM1KNNyyX5P0K7DH7AybFiFFexuwSronWQQ96CnkaRH1FdoWj
 MA9dbcUQskiuHICDI78NYrTMwGZ2RZqmShWST9eidxrgY5KwcBNj6eaEPnxqJbBkZt
 INJpzALpQ+Hdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C308B588A7;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:15 -0600
Subject: [PATCH v2 6/6] drm/nouveau: don't let an IRQ_HPD hide a plug or
 unplug event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-6-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=1699;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=A8Jst0C8QSh7wXwIc5mFaKN1gOdl0zOqN3NnLypUuK0=;
 b=GX3Su1m6aImKoUTogGcI67CiX1x3D8dYnXU6cxXviU1Ty4xV/rj7YFLM6fYFMSzQeNYudLraH
 FOXHhptgHgwCTPkSCP28/rGrP4moeN8zPPb2dYEKDBOJyb6IPatdVvU
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Content-Transfer-Encoding: 7bit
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
Reply-To: linuxdev844@thelittleman.net
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David R. Hedges" <linuxdev844@thelittleman.net>

nouveau_dp_irq() passes an IRQ_HPD to the HPD worker as
NVIF_CONN_EVENT_V0_IRQ, adding NVIF_CONN_EVENT_V0_PLUG when the sink
count has changed, or NVIF_CONN_EVENT_V0_UNPLUG when servicing an MST
hub fails.  A real plug or unplug can also be pending in the same bits
by the time the worker runs.  nouveau_display_hpd_work() skips
connector detection for anything with the IRQ bit set, though, as long
as nouveau_dp_link_check() reports the link as fine, which it does
whenever there's no trained link to look at, so those plug and unplug
events are dropped.

Only take the link check shortcut for an IRQ_HPD on its own.

Fixes: 016dacb60e6d ("drm/nouveau/kms: pass event mask to hpd handler")
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index 07882624a7f6..47a732a75502 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -467,7 +467,12 @@ nouveau_display_hpd_work(struct work_struct *work)
 			    !!(bits & NVIF_CONN_EVENT_V0_UNPLUG),
 			    !!(bits & NVIF_CONN_EVENT_V0_IRQ));
 
-		if (bits & NVIF_CONN_EVENT_V0_IRQ) {
+		/* A plug or unplug event pending alongside the IRQ, such as a
+		 * sink count change reported by nouveau_dp_irq(), still needs
+		 * connector detection.
+		 */
+		if ((bits & NVIF_CONN_EVENT_V0_IRQ) &&
+		    !(bits & (NVIF_CONN_EVENT_V0_PLUG | NVIF_CONN_EVENT_V0_UNPLUG))) {
 			if (nouveau_dp_link_check(nv_connector))
 				continue;
 		}

-- 
2.55.0


