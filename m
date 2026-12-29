Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93763606A691
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFE8zzKc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4A2310F8DD;
	Tue, 29 Dec 2026 20:36:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E872710F8D3;
 Tue, 29 Dec 2026 20:36:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D170C41898;
 Tue, 29 Dec 2026 20:36:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798576591;
 b=ILS4TtxZ7PKEnyRX2XFWKPwAwDuUyyUV5+67987Ra/wJfHqrlNBSQnSPF8290weZR6D9
 Pvwb8SQDvjAUXQsAYgLgHogTuR3RP7VjJeQ4hEf967SnAuhcS1uOuVpbEo0ZxBlzXDm7W
 gnSy3WYB3wZQTUY6OrbuMNuGWCOwYKDrbLF5lZcitYJb5NCzH5k1COy3MLoHBh1rTeEGc
 puWv7JveO324y+z89QIY/bqC+9i+6d7pOPpQIx7PFZR1VhjBItEkA/4wAqLiIRoxggx8k
 R69qbjIYVTspZeC0XsxDQG0CdGxr3GPAUSKtzBPep1Vn0f+yWm3r64IVi6sS9KBO+qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798576591;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ANFE27/vli7Cd2BjVvJR8WIlcaBWLJ3tmhkN61mWD0I=;
 b=hjYD4OoivPj8E9AU0LsMUQcE8P0CadUIMNs8I1ryye7zZ/X4I8J/iTEfkWr8C/zW2Gw6
 wfaGzHPAkceq4S7AYQOKzs7G6rYxGB1W7WQ6Rf0v3D7Z1RK3poglNtiPm5lORQXDT6jx7
 CvdoLyh3N03J1ejS5HC47MjXj2jmgdI+XI4GsQiwe40AzWsv0olrwEM4UdwW9iEHt2WXM
 40aKe/GbkAd2HgIzSbVAeOwZQ7Ik7CCN2X5SHcsOM7Q6YqHI/oT4HsSJqujLjWFJ4a8St
 mHC4oS2dyAzwQp5pW/cG1oAHNKUq2EyRgSu33OzWty31i3/1xpyyvR7u5F7aEaoMJ1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CF4881F000DB;
 Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576591;
 bh=ANFE27/vli7Cd2BjVvJR8WIlcaBWLJ3tmhkN61mWD0I=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CFE8zzKcFUOPz4KgKLYsMASJicuva5/+tfZ9ObUDj9WcqGpm2nVVmK8W4I0e8vwTp
 G/n4Defkk0Lp+9jubdg7n7nM/rdAraNdoHgjIsrdhbLFFRLWcC2ErAAV680/9bCEHF
 lo7raCyj+GFkMpcp6/z4t2F/n2sx/dOFVVTHyQd2ymGpt+vPKuw9n0DQfzEXqykGxv
 tjTlEzz+xzdr5r8qYhXkk/GdMqJobPxOdkfhdu6zYRjqyd/RVPoV5Pyr63pB24sqeW
 K3uPfrLAUsV6FgiRfwAZEQVSSNQrI4x+6ge1JCmlKhJ4C4/JJF5777xS6alWJYl+bO
 xvp9MgtBEgKUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 537D1588C2;
 Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:36:30 -0600
Subject: [PATCH v2 5/6] drm/nouveau/kms: cache the DP encoder after it has
 been attached
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576588; l=3913;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=Iq0QtTaJ8WV4WB564t5ZGnt3w/D1PPjcY/wzmQiUw18=;
 b=tpRHsUusnnn2wuUM71u31E9jxEhuHpaNrot5nx53BDpwKMzMIaQimPJkQ3WzYEMZWifsC8/VA
 eQb1X3DoD5LDMTaNQd71sGi/QoULbw5n7wLs1BI5kxK4BZs/ZnYaUTW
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

nouveau_connector_create() caches the connector's DP encoder in
nv_connector->dp_encoder using find_encoder().  On nv50+ it's called
from nv50_display_create() before nv50_sor_create() has created the
encoder and attached it to the connector, so possible_encoders is
still empty, find_encoder() returns NULL, and dp_encoder is never set.
Two things depend on it:

 - nouveau_dp_link_check(), which the HPD worker calls on IRQ_HPD,
   reports the link as fine without looking at it when there's no DP
   encoder.  Until commit 633716501c94 ("drm/nouveau/disp: add dp
   train method") it looked the encoder up each time; since then, a
   sink that reports link loss with IRQ_HPD hasn't been retrained.

 - nouveau_connector_atomic_check() has never called
   drm_dp_mst_root_conn_atomic_check() for MST-capable root
   connectors.

Set dp_encoder in nv50_sor_create() and nv50_pior_create() right after
the encoder is attached to the connector, and drop the assignment that
can't succeed.  This also covers eDP, whose SOR is a DCB_OUTPUT_DP
encoder too, and DP through an external encoder on a PIOR, which
find_encoder() used to return as well.  nouveau gets no IRQ_HPD from
the only such encoder it supports, the ANX9805, so there the link check
still won't run, but the next patch's restart when the sink reasserts
HPD will.  On a GA102 with GSP-RM 570.144, an IRQ_HPD now leads to a
read of the sink's link status, where before it produced no AUX traffic
at all.

This depends on "drm/nouveau/kms/nv50-: reject DP modesets the link
can't carry" and "drm/nouveau/dp: restart lost links with a modeset on
GSP-RM".  Without them, enabling the link check would have nouveau
retrain active links in place on GSP-RM, or restart them with a mode
the link can no longer carry, either of which can hang the display
engine.  Neither the MST atomic check this enables nor DP on a PIOR
has been tested.

Fixes: 11d2738940eb ("drm/nouveau/kms: Cache DP encoders in nouveau_connector")
Fixes: 633716501c94 ("drm/nouveau/disp: add dp train method")
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c     | 3 +++
 drivers/gpu/drm/nouveau/nouveau_connector.c | 2 --
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index 1983cc922fb1..a957d8fdc5d2 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -1980,6 +1980,7 @@ nv50_sor_create(struct nouveau_encoder *nv_encoder)
 
 	if (dcbe->type == DCB_OUTPUT_DP) {
 		mutex_init(&nv_encoder->dp.hpd_irq_lock);
+		nv_connector->dp_encoder = nv_encoder;
 
 		if (disp->disp->object.oclass < GF110_DISP) {
 			/* HW has no support for address-only
@@ -2151,6 +2152,8 @@ nv50_pior_create(struct nouveau_encoder *nv_encoder)
 	drm_encoder_helper_add(encoder, &nv50_pior_help);
 
 	drm_connector_attach_encoder(connector, encoder);
+	if (dcbe->type == DCB_OUTPUT_DP)
+		nouveau_connector(connector)->dp_encoder = nv_encoder;
 
 	disp->core->func->pior->get_caps(disp, nv_encoder, ffs(dcbe->or) - 1);
 	nv50_outp_dump_caps(drm, nv_encoder);
diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index 86122d9c7930..cc036b604535 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1641,8 +1641,6 @@ nouveau_connector_create(struct drm_device *dev, int index)
 
 	switch (type) {
 	case DRM_MODE_CONNECTOR_DisplayPort:
-		nv_connector->dp_encoder = find_encoder(&nv_connector->base, DCB_OUTPUT_DP);
-		fallthrough;
 	case DRM_MODE_CONNECTOR_eDP:
 		drm_dp_cec_register_connector(&nv_connector->aux, connector);
 		break;

-- 
2.55.0


