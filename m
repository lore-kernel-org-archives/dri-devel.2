Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EC2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8E1D10F4A2;
	Tue, 29 Dec 2026 10:20:28 +0000 (UTC)
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CC5210E5BE;
 Mon, 28 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=benjamin.gaillard.name; s=2017-08-15; t=1798464389;
 bh=lGizUCYtiSLI3sLWWgHg21wgAckIlohLV3yTmxKIoxA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=bBwPRp/IFZD4q3W1nOwuoceOtXVyJ7a6TiXCGMMuHol3NgvZyjjfdUaQ7QElrKBiY
 +M++5lGciZRBbZOEW2pnE4n/uyj523hIUu4HeSSYCmgd6NV+V095rVfuaz9d4IghDA
 998HOlZqxxSrGuBEuQ9i0bge8LV4A4ccTss4iBFNbBmxc0NH90JfcaQ3FYdiJpegCl
 trv7d0qmEiEpIhtQuTmZAIGbPKaHhAFD9bcjWmxPT+4zfh2c1klY4Ez2wzBvpNfvI/
 qvRqXGugO8qfQsWqgP8HcTP/q7N9Gp1al/A0Thy6dwflbpfVqPwOZfdf8XqADjTAQ+
 k0B+Hn9fw5V6g==
Received: by avoton.xop.fr (Postfix) id B97178D84A;
 Mon, 28 Dec 2026 14:26:29 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dparravicini@gmail.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 Benjamin Gaillard <git@benjamin.gaillard.name>
Subject: [PATCH v2 1/2] drm/nouveau/nvkm: pick an AUX-capable output for DP
 IRQ events
Date: Mon, 28 Dec 2026 14:25:41 +0100
Message-ID: <20261228132542.13871-2-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228132542.13871-1-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniele Parravicini <dparravicini@gmail.com>

nvkm_uconn_uevent() decides how to service an event request from the first
output whose connector index matches.

Dual-mode DisplayPort connectors have both a TMDS and a DP output with the
same connector index. The VBIOS can list the TMDS one first, eg. on the
Apple MacBook5,1 (GeForce 9400M, NVAC):

  disp: outp 01:0002:0242: type 02 loc 0 or 2 link 1 con 1 ...
  disp: outp 02:0006:0242: type 06 loc 0 or 2 link 1 con 1 ...

The TMDS output has no AUX channel, so a request for NVIF_CONN_EVENT_V0_IRQ
ends up in the GPIO path, where it is refused with -EINVAL.
nouveau_connector_create() treats that as fatal and destroys the connector,
so the external output silently disappears, and only LVDS-1 is left in
/sys/class/drm.

Before commit 2b5d1c29f6c4 ("drm/nouveau/disp: PIOR DP uses GPIO for HPD,
not PMGR AUX interrupts"), outputs without an AUX channel were skipped by
the lookup. Do that again when IRQ events are requested, and fall back to
the first matching output when there is no AUX channel at all. Other events
keep using the first matching output.

DP-capable DMS-59 connectors also get their IRQ events from AUX with this,
if they have a DP output with an AUX channel. That is untested.

Fixes: 2b5d1c29f6c4 ("drm/nouveau/disp: PIOR DP uses GPIO for HPD, not PMGR AUX interrupts")
Cc: stable@vger.kernel.org
Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/
Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
[Benjamin Gaillard: rework the lookup, reword comment and commit message]
Signed-off-by: Benjamin Gaillard <git@benjamin.gaillard.name>
---
 .../gpu/drm/nouveau/nvkm/engine/disp/uconn.c  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
index 23d1e5c..84a6c75 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
@@ -97,7 +97,7 @@ nvkm_uconn_uevent(struct nvkm_object *object, void *argv, u32 argc, struct nvkm_
 	struct nvkm_conn *conn = nvkm_uconn(object);
 	struct nvkm_disp *disp = conn->disp;
 	struct nvkm_device *device = disp->engine.subdev.device;
-	struct nvkm_outp *outp;
+	struct nvkm_outp *outp = NULL, *outt;
 	union nvif_conn_event_args *args = argv;
 	u64 bits = 0;
 
@@ -110,12 +110,27 @@ nvkm_uconn_uevent(struct nvkm_object *object, void *argv, u32 argc, struct nvkm_
 	if (argc != sizeof(args->v0) || args->v0.version != 0)
 		return -ENOSYS;
 
-	list_for_each_entry(outp, &conn->disp->outps, head) {
-		if (outp->info.connector == conn->index)
+	/* Dual-mode DP connectors have both a TMDS and a DP output path, in
+	 * whichever order the VBIOS lists them.  DP IRQs need the one with an
+	 * AUX channel, anything else can use the first match.
+	 */
+	list_for_each_entry(outt, &conn->disp->outps, head) {
+		if (outt->info.connector != conn->index)
+			continue;
+
+		if (!outp)
+			outp = outt;
+
+		if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ))
 			break;
+
+		if (outt->info.type == DCB_OUTPUT_DP && outt->dp.aux) {
+			outp = outt;
+			break;
+		}
 	}
 
-	if (&outp->head == &conn->disp->outps)
+	if (!outp)
 		return -EINVAL;
 
 	if (disp->rm.client.gsp) {
-- 
2.47.3

