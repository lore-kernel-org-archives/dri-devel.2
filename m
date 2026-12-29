Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6190606A69D
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIS7RVUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDD9C10F8FC;
	Tue, 29 Dec 2026 20:21:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8264710F8AF;
 Tue, 29 Dec 2026 20:21:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 011DE6189C;
 Tue, 29 Dec 2026 20:21:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798575666;
 b=cx6Dqfl1evn8cLAg4Tq/uciTLRktx2D3H/k40VYZEQrXR/oSohvzBSNSrvLiBXdxF5UK
 5ELyXyNC6ekz/e1HIp0GDOjH1JYlNGbXb5Fz7tKVYyMzHVCaymXZ9o8dCTM4f3uiHxuYC
 JsULrDOOy54awPD8WLwqmm3bXm4NpXhudEB/MBgT/+Cug8fC/NaHthFfwPLFvXx86+Fyp
 d+MW3ZOJ9gtBJmUuOf/CFeHN1R9hQfeeGan//p5pafXbhFwS/n1IJtvi8Soz11xCOtVi1
 s9O1RGPNbp7wcjpd//FxQ1V0g4QT4Tosn9xWBxXNJxmxL0L7n3qOq0dLDpfBMohCe1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798575666;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=JG2JcoPEV3ea+PLKRAqn3MIJ++SGvU/vqK8RO0hB4E4=;
 b=vmeMiD6/RfS1fHaqBXIeB+ejE1/1tiPxJpGMWO5F/3Pe6RqfBrI0evYolq7VmDW6Xpjn
 S1hK65rUw/RdP6rH3iPNcQNB70hikwcnwfV+58aY6KZZtoqyuTiecQzPLQUUfymDGsfL0
 4IKV2kpe+Avenfq42U0HLAN98CnfMyTlMRabJK7BtQ5MQiomue4yXG0WaJS23Uk878iq4
 FLBQsX9MOFUpg7AfC7XS7Faj2lJZ4r+7yPvR49/e2SCDSg2gKtkkpoguTrHoJObir1DeR
 CuRbdX00IR6FfpqdDRN5YK+MBFtcSTNV7S0ocg5jrK+2TyKYAydpFNSgSWkBp41vKQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F3D761F000DB;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798575666;
 bh=JG2JcoPEV3ea+PLKRAqn3MIJ++SGvU/vqK8RO0hB4E4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DIS7RVUYxunBF1hsf45Kr3TG8n3DdKozo6bb0K4/H6fngBzgrXvSZJTN7SO2Vn1U/
 /esU5huRbeYmKXgtzt9UZ58r68OR9UDT7f8RD00rUXH88AlabQq0pn/r/sZGCT3T9c
 gq72aQZ0EhfqYZvTyO9vFOFqQGe0B57aw1kVGqr+2dJC6FcLGXRnm9JFv6RlqIP6uF
 ULWjFE0a6pmUY+6g4U4S25qg9+5wSscrEPpdUg0ED9r8lnqm4iETlh2itSXFPZhtFd
 KCIQr/5NByfzEBzJ/XZkE1Qlmx7bPUg6hHCm+8PJ5NSUqnfUC0zP4OJGBZL19ZWzlF
 bL3p/CLVR0juQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7EE7D588A4;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:14 -0600
Subject: [PATCH v2 5/6] drm/nouveau: don't drop HPD events while the HPD
 worker is pending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, sashiko-bot <sashiko-bot@kernel.org>, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=1692;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=IbjwM1NEfaXr0l6ak5XMHy+GFWUsUZIpkLMHOILnvgw=;
 b=asV28tNAUHhOykqsjqaYjntyygg4zYI4EBLttnvu4PZoPTFYrXRDPc6F11Sb+4zBcItf87BHB
 7SteQdQtHCeCDzx0SMG5VI6KjFDdBuLXzx769JUpw9m/GlrtPQ2Ch8A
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

nouveau_connector_hpd() only records an event in the connector's
hpd_pending bits if the connector isn't already marked in
drm->hpd_pending:

	if (!(drm->hpd_pending & mask)) {
		nv_connector->hpd_pending |= bits;
		drm->hpd_pending |= mask;
		schedule_work(&drm->hpd_work);
	}

nouveau_display_hpd_work() clears drm->hpd_pending only once
pm_runtime_get_sync() has returned, so every further event for the
connector until then is dropped.  If an unplug follows an IRQ_HPD in
that window, the worker sees the IRQ bit alone, takes the link check
shortcut, and never detects the unplug.

The mask only decides whether the worker still has to be scheduled.
Record the event bits whatever its value.

Fixes: 016dacb60e6d ("drm/nouveau/kms: pass event mask to hpd handler")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-195933@kernel.org
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index cc3caf8de64b..78cbe7982bf9 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1269,8 +1269,8 @@ nouveau_connector_hpd(struct nouveau_connector *nv_connector, u64 bits)
 	unsigned long flags;
 
 	spin_lock_irqsave(&drm->hpd_lock, flags);
+	nv_connector->hpd_pending |= bits;
 	if (!(drm->hpd_pending & mask)) {
-		nv_connector->hpd_pending |= bits;
 		drm->hpd_pending |= mask;
 		schedule_work(&drm->hpd_work);
 	}

-- 
2.55.0


